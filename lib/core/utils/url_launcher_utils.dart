import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Reusable utility helper to handle web page loads, emails, dialers, and custom external links.
class URLLauncherUtils {
  URLLauncherUtils._();

  /// Launch standard browser link.
  static Future<bool> launchBrowser(String urlString) async {
    try {
      final uri = Uri.parse(urlString);
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      AppLogger.warning('Cannot launch browser link: $urlString');
      return false;
    } catch (e) {
      AppLogger.error('Error launching browser link: $urlString', error: e);
      return false;
    }
  }

  /// Launch system phone dialer.
  static Future<bool> makePhoneCall(String phoneNumber) async {
    try {
      final uri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      }
      AppLogger.warning('Cannot place phone call to: $phoneNumber');
      return false;
    } catch (e) {
      AppLogger.error('Error launching phone dialer: $phoneNumber', error: e);
      return false;
    }
  }

  /// Launch native email client with pre-filled fields.
  static Future<bool> sendEmail({
    required String recipient,
    String subject = '',
    String body = '',
  }) async {
    try {
      final uri = Uri(
        scheme: 'mailto',
        path: recipient,
        queryParameters: {
          if (subject.isNotEmpty) 'subject': subject,
          if (body.isNotEmpty) 'body': body,
        },
      );
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      }
      AppLogger.warning('Cannot draft email to: $recipient');
      return false;
    } catch (e) {
      AppLogger.error('Error drafting email to: $recipient', error: e);
      return false;
    }
  }

  /// Open address coordinates on system maps app.
  static Future<bool> openMap(double latitude, double longitude) async {
    final googleUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    final appleUrl = 'https://maps.apple.com/?q=$latitude,$longitude';

    if (await canLaunchUrl(Uri.parse(googleUrl))) {
      return await launchUrl(
        Uri.parse(googleUrl),
        mode: LaunchMode.externalApplication,
      );
    } else if (await canLaunchUrl(Uri.parse(appleUrl))) {
      return await launchUrl(
        Uri.parse(appleUrl),
        mode: LaunchMode.externalApplication,
      );
    }
    AppLogger.warning('Cannot open map coordinates: $latitude, $longitude');
    return false;
  }
}
