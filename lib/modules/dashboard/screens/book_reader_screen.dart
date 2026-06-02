import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/display/app_network_image.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/theme/app_text_styles.dart';
import 'package:flutter_provider_architecture/core/utils/url_launcher_utils.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/audio_player_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/book_detail_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/widgets/audio_tracks_sheet.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Full-screen premium reading view for a selected masterpiece book.
class BookReaderScreen extends StatefulWidget {
  const BookReaderScreen({
    super.key,
    required this.slug,
    required this.title,
    this.coverColor,
  });

  /// Key slug to identify the book.
  final String slug;

  /// Book title.
  final String title;

  /// Theme cover color of the book.
  final Color? coverColor;

  @override
  State<BookReaderScreen> createState() => _BookReaderScreenState();
}

class _BookReaderScreenState extends State<BookReaderScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _readProgress = ValueNotifier<double>(0.0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BookDetailProvider>().fetchBookDetails(widget.slug);
      }
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _readProgress.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients || _scrollController.position.maxScrollExtent == 0) {
      return;
    }
    _readProgress.value = _scrollController.position.pixels / _scrollController.position.maxScrollExtent;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final rawAccentColor = widget.coverColor ?? AppColors.primary;
    final accentColor = rawAccentColor.ensureReadable(isDark: isDark);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.warmSurface,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface.withValues(alpha: 0.9) : AppColors.warmSurface.withValues(alpha: 0.9),
        elevation: 0,
        scrolledUnderElevation: 1,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            size: 20.sp(context),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: ValueListenableBuilder<double>(
            valueListenable: _readProgress,
            builder: (context, progress, _) => Container(
              alignment: Alignment.centerLeft,
              height: 3,
              color: isDark ? AppColors.darkBorder : AppColors.border,
              child: FractionallySizedBox(
                widthFactor: progress.clamp(0.0, 1.0),
                child: Container(color: accentColor),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Consumer<BookDetailProvider>(
          builder: (context, provider, _) => _buildBody(provider, isDark, accentColor),
        ),
      ),
    );
  }

  Widget _buildBody(BookDetailProvider provider, bool isDark, Color accentColor) {
    if (provider.isError) {
      return Center(
        child: CustomPadding.allLg(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.menu_book_outlined, size: 64.sp(context), color: accentColor.withValues(alpha: 0.5)),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Reading Interrupted',
                style: AppTextStyles.headlineSmall.copyWith(color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                provider.errorMessage ?? 'An error occurred.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton.icon(
                onPressed: () => context.read<BookDetailProvider>().fetchBookDetails(widget.slug),
                icon: const Icon(Icons.refresh, color: AppColors.textOnPrimary),
                label: Text('Try Again', style: AppTextStyles.buttonMedium.copyWith(color: AppColors.textOnPrimary)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.borderRadiusMd),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final isLoading = provider.isLoading;
    final book = provider.bookDetails;
    final paragraphs = isLoading
        ? List.generate(
            6,
            (_) => 'Placeholder shimmer paragraph content for skeletonizer loading effect. '
                'This mirrors a premium reading experience with elegant typography.',
          )
        : (book?.parsedParagraphs ?? []);

    return Skeletonizer(
      enabled: isLoading,
      child: ListView(
        controller: _scrollController,
        padding: EdgeInsets.zero,
        children: [
          // ── Cover hero ──────────────────────────────────────────────
          _CoverHero(
            coverUrl: /*book?.coverUrl ?? */ book?.simpleCoverUrl,
            accentColor: accentColor,
            isDark: isDark,
            isLoading: isLoading,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.lg),

                // ── Genre badge ─────────────────────────────────────
                _Badge(
                  label: isLoading ? 'GENRE' : (book?.genre.toUpperCase() ?? 'CLASSIC'),
                  color: accentColor,
                ),
                const SizedBox(height: AppSpacing.md),

                // ── Title ───────────────────────────────────────────
                Text(
                  isLoading ? 'Loading Masterpiece Title...' : (book?.title ?? widget.title),
                  style: AppTextStyles.headlineMedium.copyWith(
                    fontWeight: FontWeight.w800,
                    color: isDark ? AppColors.darkTextPrimary : AppColors.warmTextDark,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),

                // ── Author & translator ─────────────────────────────
                Text(
                  isLoading ? 'by Loading Author Name' : 'by ${book?.author ?? "Unknown Author"}',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                  ),
                ),
                if (!isLoading && book?.translator != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    'Translated by ${book!.translator}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontStyle: FontStyle.italic,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                    ),
                  ),
                ],

                const SizedBox(height: AppSpacing.md),

                // ── Metadata row ────────────────────────────────────
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: isLoading
                      ? [
                          _MetaChip(icon: Icons.history_edu, label: 'Epoch', isDark: isDark),
                          _MetaChip(icon: Icons.translate, label: 'Language', isDark: isDark),
                          _MetaChip(icon: Icons.menu_book, label: 'Kind', isDark: isDark),
                        ]
                      : [
                          if (book?.epoch != null) _MetaChip(icon: Icons.history_edu, label: book!.epoch, isDark: isDark),
                          _MetaChip(
                            icon: Icons.translate,
                            label: book?.language.toUpperCase() ?? 'PL',
                            isDark: isDark,
                          ),
                          if (book?.kind != null) _MetaChip(icon: Icons.menu_book, label: book!.kind, isDark: isDark),
                          if (book?.hasAudio == true)
                            _MetaChip(
                              icon: Icons.headphones,
                              label: '${book!.mp3Tracks.length} chapters · ${book.audioLength}',
                              isDark: isDark,
                              color: accentColor,
                              onTap: () => _showAudioSheet(context, book, accentColor, isDark),
                            ),
                        ],
                ),

                const SizedBox(height: AppSpacing.md),

                // ── Download chips ──────────────────────────────────
                if (!isLoading) ...[
                  _SectionLabel(label: 'Download', isDark: isDark),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      if (book?.epubUrl != null)
                        _DownloadChip(key: const ValueKey('chip_epub'), label: 'EPUB', icon: Icons.book, color: accentColor, url: book!.epubUrl!),
                      if (book?.pdfUrl != null)
                        _DownloadChip(key: const ValueKey('chip_pdf'), label: 'PDF', icon: Icons.picture_as_pdf, color: accentColor, url: book!.pdfUrl!),
                      if (book?.mobiUrl != null)
                        _DownloadChip(key: const ValueKey('chip_mobi'), label: 'MOBI', icon: Icons.devices, color: accentColor, url: book!.mobiUrl!),
                      if (book?.txtUrl != null)
                        _DownloadChip(key: const ValueKey('chip_txt'), label: 'TXT', icon: Icons.text_snippet, color: accentColor, url: book!.txtUrl!),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                Divider(color: accentColor.withValues(alpha: 0.2), thickness: 1),
                const SizedBox(height: AppSpacing.lg),

                // ── Fragment title ──────────────────────────────────
                _SectionLabel(
                  label: isLoading ? 'Excerpt' : (book?.fragmentTitle ?? 'Excerpt'),
                  isDark: isDark,
                ),
                const SizedBox(height: AppSpacing.md),

                // ── Paragraphs ──────────────────────────────────────
                ...paragraphs.map(
                  (text) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: Text(
                      text,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w300,
                        height: 1.7,
                        color: isDark ? AppColors.darkWarmTextPrimary : AppColors.warmTextPrimary,
                      ),
                    ),
                  ),
                ),

                // ── ISBN footer ─────────────────────────────────────
                if (!isLoading && (book?.isbnEpub != null || book?.isbnPdf != null)) ...[
                  Divider(color: accentColor.withValues(alpha: 0.2), thickness: 1),
                  const SizedBox(height: AppSpacing.md),
                  if (book?.isbnEpub != null) _IsbnRow(label: 'ISBN EPUB', value: book!.isbnEpub!, isDark: isDark),
                  if (book?.isbnPdf != null) _IsbnRow(label: 'ISBN PDF', value: book!.isbnPdf!, isDark: isDark),
                  if (book?.isbnMobi != null) _IsbnRow(label: 'ISBN MOBI', value: book!.isbnMobi!, isDark: isDark),
                  const SizedBox(height: AppSpacing.md),
                ],

                // ── End sheet ───────────────────────────────────────
                if (!isLoading) ...[
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.check_circle_outline, color: accentColor, size: 36),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'End of Preview',
                          style: AppTextStyles.titleMedium
                              .copyWith(fontWeight: FontWeight.w700, color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAudioSheet(
    BuildContext context,
    BookDetailModel book,
    Color accentColor,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Consumer<AudioPlayerProvider>(
        builder: (context, audioProvider, _) {
          return DraggableScrollableSheet(
            initialChildSize: 0.80,
            minChildSize: 0.60,
            maxChildSize: 1.0,
            expand: true,
            builder: (context, scrollController) {
              return AudioTracksSheet(
                book: book,
                accentColor: accentColor,
                isDark: isDark,
                scrollController: scrollController,
                isPlaying: audioProvider.isPlaying,
                isLoading: audioProvider.isLoading,
                currentPlayingUrl: audioProvider.currentUrl,
                onPlayTap: (track) => _playTrack(context, audioProvider, track),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _playTrack(
    BuildContext context,
    AudioPlayerProvider audioProvider,
    AudioTrack track,
  ) async {
    try {
      await audioProvider.toggle(track.url);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to play audio')),
      );
    }
  }
}

// ── Small reusable widgets ──────────────────────────────────────────────────

class _CoverHero extends StatelessWidget {
  const _CoverHero({
    required this.coverUrl,
    required this.accentColor,
    required this.isDark,
    required this.isLoading,
  });

  final String? coverUrl;
  final Color accentColor;
  final bool isDark;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260.h(context),
      width: double.infinity,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.15),
      ),
      child: coverUrl != null && !isLoading
          ? AppNetworkImage(
              imageUrl: coverUrl!,
              fit: BoxFit.contain,
              placeholder: _placeholder(context),
              errorWidget: _placeholder(context),
            )
          : _placeholder(context),
    );
  }

  Widget _placeholder(BuildContext context) => Center(
        child: Icon(
          Icons.menu_book_rounded,
          size: 80.sp(context),
          color: accentColor.withValues(alpha: 0.4),
        ),
      );
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1.2, color: color)),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label, required this.isDark, this.color, this.onTap});

  final IconData icon;
  final String label;
  final bool isDark;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = color ?? (isDark ? AppColors.darkTextSecondary : AppColors.textSecondary);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: onTap != null ? Border.all(color: c.withValues(alpha: 0.3), width: 1) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: c),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(fontSize: 12, color: c, fontWeight: FontWeight.w600)),
            if (onTap != null) ...[
              const SizedBox(width: 3),
              Icon(Icons.chevron_right_rounded, size: 13, color: c),
            ],
          ],
        ),
      ),
    );
  }
}

class _DownloadChip extends StatelessWidget {
  const _DownloadChip({super.key, required this.label, required this.icon, required this.color, required this.url});

  final String label;
  final IconData icon;
  final Color color;
  final String url;

  Future<void> _launch(BuildContext context) async {
    final success = await URLLauncherUtils.launchBrowser(url);
    if (!success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open $label')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _launch(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.4), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.5,
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
    );
  }
}

class _IsbnRow extends StatelessWidget {
  const _IsbnRow({required this.label, required this.value, required this.isDark});

  final String label;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
