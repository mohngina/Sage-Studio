import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/design_tokens.dart';
import '../theme/typography.dart';

/// Non-web fallback that opens the YouTube video externally.
Widget buildYouTubeIframe({
  required String videoId,
  required String videoUrl,
}) {
  return GestureDetector(
    onTap: () => launchUrl(Uri.parse(videoUrl), mode: LaunchMode.externalApplication),
    child: Container(
      color: Colors.black,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.network(
            'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
          Container(color: Colors.black.withValues(alpha: 0.35)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(DesignTokens.md),
                decoration: const BoxDecoration(
                  color: DesignTokens.burntOrange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.play_arrow, color: Colors.white, size: 32),
              ),
              const SizedBox(height: DesignTokens.sm),
              Text(
                'PLAY ON YOUTUBE',
                style: AppTypography.labelUppercase(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
