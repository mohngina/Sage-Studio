import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../theme/design_tokens.dart';
import '../theme/typography.dart';
import 'youtube_player_widget_stub.dart'
    if (dart.library.js_interop) 'youtube_player_widget_web.dart' as platform;

/// Extracts a 11-character YouTube video ID from standard YouTube URLs.
String? extractYouTubeVideoId(String rawUrl) {
  final trimmed = rawUrl.trim();
  if (trimmed.isEmpty) return null;

  final uri = Uri.tryParse(trimmed);
  if (uri == null) return null;

  final host = uri.host.toLowerCase();
  if (host == 'youtu.be' || host == 'www.youtu.be') {
    final seg = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
    return seg.isNotEmpty ? seg : null;
  }

  if (host.contains('youtube.com')) {
    final v = uri.queryParameters['v'];
    if (v != null && v.isNotEmpty) return v;

    if (uri.pathSegments.length >= 2) {
      final prefix = uri.pathSegments[0];
      if (prefix == 'embed' || prefix == 'shorts' || prefix == 'live') {
        return uri.pathSegments[1];
      }
    }
  }

  return null;
}

/// Embedded YouTube player that plays inline and fetches the video's title
/// from YouTube oEmbed for its caption.
class YouTubeEmbedPlayer extends StatefulWidget {
  final String videoUrl;

  const YouTubeEmbedPlayer({super.key, required this.videoUrl});

  @override
  State<YouTubeEmbedPlayer> createState() => _YouTubeEmbedPlayerState();
}

class _YouTubeEmbedPlayerState extends State<YouTubeEmbedPlayer> {
  String? _videoTitle;
  bool _loadingTitle = false;

  @override
  void initState() {
    super.initState();
    _fetchVideoTitle();
  }

  @override
  void didUpdateWidget(covariant YouTubeEmbedPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoUrl.trim() != widget.videoUrl.trim()) {
      _fetchVideoTitle();
    }
  }

  Future<void> _fetchVideoTitle() async {
    final videoId = extractYouTubeVideoId(widget.videoUrl);
    if (videoId == null) {
      if (mounted) {
        setState(() {
          _videoTitle = null;
          _loadingTitle = false;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _videoTitle = null;
        _loadingTitle = true;
      });
    }

    try {
      final canonicalUrl = 'https://www.youtube.com/watch?v=$videoId';
      final oembedUri = Uri.https('www.youtube.com', '/oembed', {
        'url': canonicalUrl,
        'format': 'json',
      });
      final response = await http.get(oembedUri).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map && decoded['title'] is String) {
          final title = (decoded['title'] as String).trim();
          if (mounted && title.isNotEmpty) {
            setState(() {
              _videoTitle = title;
              _loadingTitle = false;
            });
            return;
          }
        }
      }
    } catch (_) {
      // Fall back to default caption if oEmbed cannot be reached.
    }

    if (mounted) {
      setState(() => _loadingTitle = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final videoId = extractYouTubeVideoId(widget.videoUrl);

    if (videoId == null) {
      return Container(
        height: 320,
        width: double.infinity,
        color: DesignTokens.softBackground,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(DesignTokens.lg),
        child: Text(
          'No valid YouTube video URL configured.',
          style: AppTypography.bodyMedium(color: DesignTokens.textMuted),
          textAlign: TextAlign.center,
        ),
      );
    }

    final caption = _videoTitle ?? (_loadingTitle ? 'Loading video...' : 'Studio Process Film');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: DesignTokens.borderLight),
          ),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: platform.buildYouTubeIframe(
              videoId: videoId,
              videoUrl: 'https://www.youtube.com/watch?v=$videoId',
            ),
          ),
        ),
        const SizedBox(height: DesignTokens.md),
        Row(
          children: [
            const Icon(Icons.play_circle_outline, size: 18, color: DesignTokens.burntOrange),
            const SizedBox(width: DesignTokens.xs),
            Expanded(
              child: Text(
                caption,
                style: AppTypography.bodyMedium(color: DesignTokens.textPrimary)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
