import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';

/// Reusable premium circular user avatar with fallbacks.
class UserAvatar extends StatelessWidget {
  /// Constructor.
  const UserAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.radius = 24.0,
  });

  /// Remote URL for user profile picture.
  final String? imageUrl;

  /// User name, to render fall-back initials.
  final String? name;

  /// Radius (defaults to 24.0).
  final double radius;

  @override
  Widget build(BuildContext context) {
    final initials = name != null && name!.trim().isNotEmpty
        ? name!.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : '?';

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primaryContainer,
      child: imageUrl != null && imageUrl!.trim().isNotEmpty
          ? ClipOval(
              child: CachedNetworkImage(
                imageUrl: imageUrl!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                placeholder: (context, url) => const CircularProgressIndicator(
                  strokeWidth: 2.0,
                ),
                errorWidget: (context, url, err) => _buildInitials(initials),
              ),
            )
          : _buildInitials(initials),
    );
  }

  Widget _buildInitials(String initials) {
    return Text(
      initials,
      style: TextStyle(
        color: AppColors.primary,
        fontSize: radius * 0.8,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
