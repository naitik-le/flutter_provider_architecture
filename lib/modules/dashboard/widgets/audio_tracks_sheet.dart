import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/utils/url_launcher_utils.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';
import 'package:flutter_provider_architecture/widgets/bottom_sheets/custom_bottom_sheet.dart';

class AudioTracksSheet extends StatefulWidget {
  const AudioTracksSheet({
    super.key,
    required this.book,
    required this.accentColor,
    required this.isDark,
    required this.isPlaying,
    required this.isLoading,
    required this.scrollController,
    required this.currentPlayingUrl,
    required this.onPlayTap,
  });

  final BookDetailModel book;
  final Color accentColor;
  final bool isDark;
  final bool isPlaying;
  final bool isLoading;
  final String? currentPlayingUrl;
  final ScrollController scrollController;
  final Future<void> Function(AudioTrack track) onPlayTap;

  @override
  State<AudioTracksSheet> createState() => _AudioTracksSheetState();
}

class _AudioTracksSheetState extends State<AudioTracksSheet> {
  Color get _textPrimary =>
      widget.isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;

  Color get _textSecondary =>
      widget.isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;

  Color get _cardBg =>
      widget.isDark ? AppColors.darkCardBackground : Colors.white;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title:
          '${widget.book.mp3Tracks.length} Chapters · ${widget.book.audioLength ?? ''}',
      child: Column(
        children: [
          // ── Book info row ───────────────────────────────────────
          Row(
            children: [
              Icon(Icons.headphones_rounded,
                  color: widget.accentColor, size: 15,),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  widget.book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: _textSecondary),
                ),
              ),
              // Total duration badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.timer_outlined,
                        size: 11, color: widget.accentColor,),
                    const SizedBox(width: 4),
                    Text(
                      widget.book.audioLength ?? '',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: widget.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),
          Divider(color: _textSecondary.withValues(alpha: 0.12), height: 1),
          const SizedBox(height: AppSpacing.xs),

          // ── Track list ──────────────────────────────────────────
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              controller: widget.scrollController,
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              itemCount: widget.book.mp3Tracks.length,
              separatorBuilder: (context, spIndex) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final track = widget.book.mp3Tracks[index];
                final parts = track.name.split(', ');
                final chapterName = parts.length > 1 ? parts.last : track.name;

                return _AudioTrackTile(
                  index: index,
                  chapterName: chapterName,
                  track: track,
                  accentColor: widget.accentColor,
                  isDark: widget.isDark,
                  cardBg: _cardBg,
                  textPrimary: _textPrimary,
                  textSecondary: _textSecondary,
                  isPlaying:
                      widget.currentPlayingUrl == track.url && widget.isPlaying,
                  isLoading:
                      widget.currentPlayingUrl == track.url && widget.isLoading,
                  onPlayTap: () => widget.onPlayTap(track),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Single audio track tile with play and download actions.
class _AudioTrackTile extends StatefulWidget {
  const _AudioTrackTile({
    required this.index,
    required this.chapterName,
    required this.track,
    required this.accentColor,
    required this.isDark,
    required this.cardBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.isPlaying,
    required this.isLoading,
    required this.onPlayTap,
  });

  final int index;
  final String chapterName;
  final AudioTrack track;
  final Color accentColor;
  final bool isDark;
  final Color cardBg;
  final Color textPrimary;
  final Color textSecondary;
  final bool isPlaying;
  final bool isLoading;
  final VoidCallback onPlayTap;

  @override
  State<_AudioTrackTile> createState() => _AudioTrackTileState();
}

class _AudioTrackTileState extends State<_AudioTrackTile> {
  bool _isDownloading = false;

  Future<void> _onDownload() async {
    if (_isDownloading) return;

    // Build direct download URL — append ?download=1 for direct save prompt
    final downloadUrl = '${widget.track.url}?download=1';

    setState(() => _isDownloading = true);

    final success = await URLLauncherUtils.launchBrowser(downloadUrl);

    if (mounted) {
      setState(() => _isDownloading = false);
      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Could not download chapter ${widget.index + 1}'),),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.download_done_rounded,
                    color: AppColors.textOnPrimary, size: 16,),
                const SizedBox(width: 8),
                Text('Opening download for chapter ${widget.index + 1}'),
              ],
            ),
            backgroundColor: widget.accentColor,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: widget.accentColor.withValues(alpha: 0.08),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: widget.isDark ? 0.2 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // ── Chapter number badge ──
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: widget.accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  '${widget.index + 1}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: widget.accentColor,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // ── Chapter info ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chapterName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: widget.textPrimary,
                      height: 1.3,
                    ),
                  ),
                  if (widget.track.artist.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(Icons.mic_none_rounded,
                            size: 11, color: widget.textSecondary,),
                        const SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            widget.track.artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: widget.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (widget.track.director.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.movie_creation_outlined,
                            size: 11, color: widget.textSecondary,),
                        const SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            widget.track.director,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: widget.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(width: 8),

            // ── Action buttons ──
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Play button
                GestureDetector(
                  onTap: widget.isLoading ? null : widget.onPlayTap,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: widget.isLoading ? 0.6 : 1.0,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: widget.isLoading
                            ? widget.accentColor.withValues(alpha: 0.4)
                            : widget.accentColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        widget.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // Download button
                GestureDetector(
                  onTap: _onDownload,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: widget.accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: _isDownloading
                        ? Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: widget.accentColor,
                            ),
                          )
                        : Icon(
                            Icons.download_rounded,
                            color: widget.accentColor,
                            size: 18,
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
