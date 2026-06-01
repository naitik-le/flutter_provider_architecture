/// Centralized asset path constants.
class AssetPaths {
  AssetPaths._();

  // ── Base Directories ──
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static const String _lottie = 'assets/lottie';

  // ── Images ──
  static const String logo = '$_images/logo.png';
  static const String logoDark = '$_images/logo_dark.png';
  static const String placeholder = '$_images/placeholder.png';
  static const String onboarding1 = '$_images/onboarding_1.png';
  static const String onboarding2 = '$_images/onboarding_2.png';
  static const String onboarding3 = '$_images/onboarding_3.png';
  static const String emptyState = '$_images/empty_state.png';
  static const String errorState = '$_images/error_state.png';
  static const String noInternet = '$_images/no_internet.png';
  static const String profilePlaceholder = '$_images/profile_placeholder.png';

  // ── Icons ──
  static const String google = '$_icons/google.png';
  static const String apple = '$_icons/apple.png';
  static const String facebook = '$_icons/facebook.png';

  // ── Lottie Animations ──
  static const String loadingAnimation = '$_lottie/loading.json';
  static const String successAnimation = '$_lottie/success.json';
  static const String errorAnimation = '$_lottie/error.json';
  static const String emptyAnimation = '$_lottie/empty.json';
  static const String noInternetAnimation = '$_lottie/no_internet.json';
}
