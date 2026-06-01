import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/modules/auth/screens/login_screen.dart';
import 'package:flutter_provider_architecture/modules/auth/screens/register_screen.dart';
import 'package:flutter_provider_architecture/modules/auth/screens/forgot_password_screen.dart';
import 'package:flutter_provider_architecture/modules/auth/screens/otp_verification_screen.dart';
import 'package:flutter_provider_architecture/modules/dashboard/screens/dashboard_screen.dart';
import 'package:flutter_provider_architecture/modules/dashboard/screens/book_reader_screen.dart';
import 'package:flutter_provider_architecture/modules/profile/screens/profile_screen.dart';
import 'package:flutter_provider_architecture/modules/profile/screens/edit_profile_screen.dart';
import 'package:flutter_provider_architecture/modules/settings/screens/settings_screen.dart';
import 'package:flutter_provider_architecture/modules/splash/splash_screen.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';

/// Centralized route generator that hooks named routes to pages with animations.
class RouteGenerator {
  RouteGenerator._();

  /// Router entry point mapping a [RouteSettings] to a specific [Route].
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return _buildRoute(const SplashScreen(), settings);
      case Routes.login:
        return _buildRoute(const LoginScreen(), settings);
      case Routes.register:
        return _buildRoute(const RegisterScreen(), settings);
      case Routes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);
      case Routes.otpVerification:
        return _buildRoute(
          OtpVerificationScreen(
            args: settings.arguments as Map<String, dynamic>?,
          ),
          settings,
        );
      case Routes.dashboard:
        return _buildRoute(const DashboardScreen(), settings);
      case Routes.profile:
        return _buildRoute(const ProfileScreen(), settings);
      case Routes.editProfile:
        return _buildRoute(const EditProfileScreen(), settings);
      case Routes.settings:
        return _buildRoute(const SettingsScreen(), settings);
      case Routes.bookReader:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
          BookReaderScreen(
            slug: args['slug'] as String,
            title: args['title'] as String,
            coverColor: args['coverColor'] as Color?,
          ),
          settings,
        );
      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
          settings,
        );
    }
  }

  /// Builds custom slide transitioning routes.
  static PageRouteBuilder<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: Curves.fastOutSlowIn),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
