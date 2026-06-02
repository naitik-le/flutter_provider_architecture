import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/dependency_injection/injection.dart';
import 'package:flutter_provider_architecture/core/providers/app_providers.dart';
import 'package:flutter_provider_architecture/core/providers/connectivity_provider.dart';
import 'package:flutter_provider_architecture/core/providers/theme_provider.dart';
import 'package:flutter_provider_architecture/core/services/navigation_service.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/theme/app_text_styles.dart';
import 'package:flutter_provider_architecture/core/theme/app_theme.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/routes/route_generator.dart';
import 'package:flutter_provider_architecture/widgets/state/no_internet_widget.dart';
import 'package:provider/provider.dart';

/// Root application widget.
///
/// Configures:
/// - MultiProvider with all core and feature providers.
/// - MaterialApp with theme, routes, and localizations.
/// - Network connectivity monitoring overlay with animated transitions.
class App extends StatelessWidget {
  /// Constructor.
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.providers,
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            navigatorKey: getIt<NavigationService>().navigatorKey,
            title: 'Flutter Provider Architecture',
            debugShowCheckedModeBanner: false,

            // ── Theme Config ──
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,

            // ── Localization Config ──
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,

            // ── Routes Config ──
            initialRoute: Routes.splash,
            onGenerateRoute: RouteGenerator.generateRoute,

            // ── Builder: Network Monitor Overlay ──
            builder: (context, child) {
              return _ConnectivityOverlay(child: child);
            },
          );
        },
      ),
    );
  }
}

/// Manages the animated no-internet overlay banner.
///
/// Shows a floating offline banner when connectivity is lost, and briefly
/// shows a "Back Online" confirmation when connectivity is restored.
class _ConnectivityOverlay extends StatefulWidget {
  const _ConnectivityOverlay({this.child});

  final Widget? child;

  @override
  State<_ConnectivityOverlay> createState() => _ConnectivityOverlayState();
}

class _ConnectivityOverlayState extends State<_ConnectivityOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<Offset> _slideAnimation;

  bool _wasDisconnected = false;
  bool _showBackOnline = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onConnectivityChanged(bool isConnected) {
    if (!isConnected) {
      // ── Went offline ──
      _wasDisconnected = true;
      _showBackOnline = false;
      _animController.forward();
    } else if (_wasDisconnected) {
      // ── Came back online ──
      _wasDisconnected = false;
      setState(() {
        _showBackOnline = true;
      });

      // Briefly show "Back Online", then dismiss.
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          _animController.reverse().then((_) {
            if (mounted) {
              setState(() {
                _showBackOnline = false;
              });
            }
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityProvider>(
      builder: (context, connectivity, _) {
        // Drive the animation from provider state changes.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _onConnectivityChanged(connectivity.isConnected);
        });

        return Stack(
          children: [
            widget.child ?? const SizedBox.shrink(),

            // ── Full-screen Offline Overlay ──
            if (!connectivity.isConnected)
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  builder: (context, opacity, child) {
                    return Opacity(
                      opacity: opacity,
                      child: child,
                    );
                  },
                  child: NoInternetWidget(
                    compact: false,
                    onRetry: () async {
                      await connectivity.checkConnectivity();
                      connectivity.setConnected(true);
                    },
                  ),
                ),
              ),

            // ── Animated "Back Online" banner ──
            if (_showBackOnline)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: const _BackOnlineBanner(),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Brief "Back Online" success banner shown after reconnecting.
class _BackOnlineBanner extends StatelessWidget {
  const _BackOnlineBanner();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xxs,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.success,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: CustomPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 10.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.wifi_rounded,
                  color: AppColors.textOnPrimary,
                  size: 16,
                ),
                const CustomSizedBox.hXs(),
                Text(
                  'Back online',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.textOnPrimary,
                    fontWeight: FontWeight.w600,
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
