import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/display/app_network_image.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_shadows.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

import 'package:flutter_provider_architecture/modules/dashboard/provider/dashboard_provider.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Central dashboard home screen presenting list stats and classical masterpieces.
class DashboardScreen extends StatefulWidget {
  /// Constructor.
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchDashboard();
    });
  }

  void _showBookDetailsBottomSheet({required BookModel book}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return _BookDetailsSheet(book: book);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, Routes.profile),
            tooltip: 'Profile & Settings',
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboard, _) {
          if (dashboard.isError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  AppSpacing.vMd,
                  Text(dashboard.errorMessage ?? 'Error loading dashboard'),
                  AppSpacing.vMd,
                  ElevatedButton(
                    onPressed: () => dashboard.fetchDashboard(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Skeletonizer(
            enabled: dashboard.isLoading,
            containersColor: isDark ? AppColors.darkSurface : AppColors.surface,
            child: RefreshIndicator(
              onRefresh: dashboard.refreshDashboard,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: AppSpacing.pagePaddingAll,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1024.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Welcome ──
                        Text(
                          'Hello, User! 👋',
                          style: context.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const CustomSizedBox.vXxs(),
                        Text(
                          'Here\'s your overview for today',
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const CustomSizedBox.vLg(),

                        // ── Statistics Grid ──
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: context.responsive<int>(
                              2,
                              tablet: 3,
                              desktop: 4,
                            ),
                            crossAxisSpacing: AppSpacing.sm,
                            mainAxisSpacing: AppSpacing.sm,
                            childAspectRatio: context.responsive<double>(
                              1.25,
                              tablet: 1.4,
                              desktop: 1.6,
                            ),
                          ),
                          itemCount: dashboard.statistics.length,
                          itemBuilder: (context, index) {
                            final stat = dashboard.statistics[index];
                            return _StatCard(
                              title: stat['title'] as String,
                              value: stat['value'] as String,
                              growth: stat['growth'] as String,
                              icon: stat['icon'] as IconData,
                              color: stat['color'] as Color,
                            );
                          },
                        ),
                        const CustomSizedBox.vSectionGap(),

                        // ── Recent Activity ──
                        Text(
                          'Featured Books (Live API)',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const CustomSizedBox.vSm(),
                        if (context.isMobile)
                          Column(
                            children: dashboard.recentActivities
                                .map(
                                  (book) => _ActivityTile(
                                    title: book.title,
                                    subtitle: book.author,
                                    time: book.genre.isNotEmpty ? book.genre.split(',').first.trim() : '',
                                    icon: book.icon,
                                    avatar: book.simpleThumb,
                                    onTap: () => _showBookDetailsBottomSheet(book: book),
                                    isGrid: false,
                                  ),
                                )
                                .toList(),
                          )
                        else
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: context.responsive<int>(
                                2,
                                tablet: 3,
                                desktop: 4,
                              ),
                              crossAxisSpacing: AppSpacing.md,
                              mainAxisSpacing: AppSpacing.md,
                              childAspectRatio: context.responsive<double>(
                                0.7,
                                tablet: 0.7,
                                desktop: 0.75,
                              ),
                            ),
                            itemCount: dashboard.recentActivities.length,
                            itemBuilder: (context, index) {
                              final book = dashboard.recentActivities[index];
                              return _ActivityTile(
                                title: book.title,
                                subtitle: book.author,
                                time: book.genre.isNotEmpty ? book.genre.split(',').first.trim() : '',
                                icon: book.icon,
                                avatar: book.simpleThumb,
                                onTap: () => _showBookDetailsBottomSheet(book: book),
                                isGrid: true,
                              );
                            },
                          ),

                        const CustomSizedBox.vXl(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.growth,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String growth;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: AppSpacing.allMd,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCardBackground : Colors.white,
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: AppSpacing.allXs,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: AppRadius.borderRadiusSm,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.successLight,
                  borderRadius: AppRadius.borderRadiusCircular,
                ),
                child: Text(
                  growth,
                  style: const TextStyle(
                    color: AppColors.success,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    this.avatar,
    this.onTap,
    this.isGrid = false,
  });

  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final String? avatar;
  final VoidCallback? onTap;
  final bool isGrid;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isGrid) {
      return Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardBackground : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.darkBorder.withValues(alpha: 0.5) : AppColors.borderLight,
            width: 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: AppSpacing.allMd,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Book Cover Image (Large Height in Grid) ──
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.border,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: avatar != null && avatar!.isNotEmpty
                            ? AppNetworkImage(
                                imageUrl: avatar!,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                color: isDark ? AppColors.darkSurface : AppColors.primaryContainer,
                                child: Icon(
                                  icon,
                                  color: isDark ? AppColors.darkTextSecondary : AppColors.primary,
                                  size: 32.sp(context),
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // ── Metadata & Details below the cover ──
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium?.copyWith(
                      color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (time.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkPrimaryContainer.withValues(alpha: 0.3) : AppColors.primaryContainer.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          time,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: isDark ? AppColors.darkPrimary : AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCardBackground : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder.withValues(alpha: 0.5) : AppColors.borderLight,
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: AppSpacing.allMd,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Book Cover Image ──
                if (avatar != null && avatar!.isNotEmpty)
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.shadow,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.border,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AppNetworkImage(
                        imageUrl: avatar!,
                        width: 52.w(context),
                        height: 76.h(context),
                        fit: BoxFit.cover,
                        placeholder: Container(
                          width: 52.w(context),
                          height: 76.h(context),
                          color: isDark ? AppColors.darkSurface : AppColors.primaryContainer,
                          child: const Center(
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        errorWidget: Container(
                          width: 52.w(context),
                          height: 76.h(context),
                          color: isDark ? AppColors.darkSurface : AppColors.primaryContainer,
                          child: Icon(
                            Icons.book,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.primary,
                            size: 24.sp(context),
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    width: 52,
                    height: 76,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.border,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.primary,
                      size: 24.sp(context),
                    ),
                  ),
                AppSpacing.hMd,

                // ── Book Title & Metadata Column ──
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      AppSpacing.vXxs,
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (time.isNotEmpty) ...[
                        AppSpacing.vXs,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkPrimaryContainer.withValues(alpha: 0.3) : AppColors.primaryContainer.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            time,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isDark ? AppColors.darkPrimary : AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BookDetailsSheet extends StatefulWidget {
  const _BookDetailsSheet({required this.book});

  final BookModel book;

  @override
  State<_BookDetailsSheet> createState() => _BookDetailsSheetState();
}

class _BookDetailsSheetState extends State<_BookDetailsSheet> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.9, curve: Curves.fastOutSlowIn),
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.8, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final baseBgColor = isDark ? AppColors.darkCardBackground : Colors.white;
    final coverColor = widget.book.parsedColor;

    return Container(
      decoration: BoxDecoration(
        color: baseBgColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppRadius.lg),
          topRight: Radius.circular(AppRadius.lg),
        ),
        boxShadow: AppShadows.lg,
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 240,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.lg),
                  topRight: Radius.circular(AppRadius.lg),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    coverColor.withOpacity(isDark ? 0.35 : 0.22),
                    coverColor.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: AppSpacing.md,
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: MediaQuery.of(context).padding.bottom + AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBorder : AppColors.border,
                      borderRadius: BorderRadius.circular(2.5),
                    ),
                  ),
                ),
                AppSpacing.vLg,
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      width: 130,
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: AppRadius.borderRadiusMd,
                        boxShadow: AppShadows.md,
                      ),
                      child: ClipRRect(
                        borderRadius: AppRadius.borderRadiusMd,
                        child: widget.book.simpleThumb != null && widget.book.simpleThumb!.isNotEmpty
                            ? AppNetworkImage(
                                imageUrl: widget.book.simpleThumb!,
                                fit: BoxFit.cover,
                                placeholder: Container(
                                  color: AppColors.primaryContainer,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ),
                                errorWidget: Container(
                                  color: AppColors.primaryContainer,
                                  child: const Icon(
                                    Icons.book,
                                    color: AppColors.primary,
                                    size: 40,
                                  ),
                                ),
                              )
                            : Container(
                                color: AppColors.primaryContainer,
                                child: const Icon(
                                  Icons.book,
                                  color: AppColors.primary,
                                  size: 40,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                AppSpacing.vLg,
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Text(
                          widget.book.title,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        AppSpacing.vXs,
                        Text(
                          widget.book.author,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        AppSpacing.vMd,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: coverColor.withOpacity(0.15),
                            borderRadius: AppRadius.borderRadiusCircular,
                            border: Border.all(color: coverColor.withOpacity(0.3)),
                          ),
                          child: Text(
                            widget.book.genre,
                            style: TextStyle(
                              color: isDark ? Colors.white70 : coverColor.withOpacity(0.9),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        AppSpacing.vLg,
                        Text(
                          'This classic masterpiece takes you on an unforgettable journey. Experience the rich narratives, cultural themes, and timeless style of one of literature\'s most celebrated authors, brought to you live through our Clean Architecture framework.',
                          textAlign: TextAlign.center,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        AppSpacing.vXl,
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.pushNamed(
                                context,
                                Routes.bookReader,
                                arguments: {
                                  'slug': widget.book.slug,
                                  'title': widget.book.title,
                                  'coverColor': coverColor,
                                },
                              );
                            },
                            icon: const Icon(
                              Icons.menu_book,
                              color: Colors.white,
                            ),
                            label: const Text(
                              'Read Masterpiece',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: coverColor == Colors.blueGrey ? AppColors.primary : coverColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.borderRadiusMd,
                              ),
                              elevation: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
