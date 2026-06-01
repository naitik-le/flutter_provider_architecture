import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/shared/enums/auth_status.dart';
import 'package:flutter_provider_architecture/widgets/state/loading_widget.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _listenerAttached = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _listenAndRedirect();
    });
  }

  void _listenAndRedirect() {
    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();

    AppLogger.info('splash route: ${authProvider.authStatus}');

    if (authProvider.authStatus != AuthStatus.unknown) {
      _redirect(authProvider.authStatus);
    } else {
      _listenerAttached = true;
      authProvider.addListener(_onAuthChanged);
    }
  }

  void _onAuthChanged() {
    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();
    AppLogger.info('splash auth changed: ${authProvider.authStatus}');

    if (authProvider.authStatus != AuthStatus.unknown) {
      _removeListener();
      _redirect(authProvider.authStatus);
    }
  }

  void _removeListener() {
    if (_listenerAttached) {
      _listenerAttached = false;
      context.read<AuthProvider>().removeListener(_onAuthChanged);
    }
  }

  void _redirect(AuthStatus status) {
    if (!mounted) return;
    final route = status == AuthStatus.authenticated ? Routes.dashboard : Routes.login;
    AppLogger.info('splash redirecting to: $route');
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  void dispose() {
    _removeListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: LoadingWidget()),
    );
  }
}
