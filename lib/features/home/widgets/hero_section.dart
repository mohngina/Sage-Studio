import 'package:flutter/material.dart';
import '../../../core/services/site_cms_service.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/typography.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/widgets/hover_image.dart';
import '../../../core/widgets/marquee_ticker.dart';

class HeroSection extends StatelessWidget {
  final Function(String)? onNavigate;
  const HeroSection({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final content = SiteCmsService.instance.content;

    return Column(
      children: [
        if (content.announcementBannerEnabled && content.announcementBannerText.trim().isNotEmpty)
          Container(
            width: double.infinity,
            color: DesignTokens.burntOrange,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? DesignTokens.mobilePadding : DesignTokens.desktopPadding,
              vertical: 10,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: DesignTokens.maxContentWidth),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: DesignTokens.md,
                  runSpacing: 6,
                  children: [
                    Text(
                      content.announcementBannerText,
                      textAlign: TextAlign.center,
                      style: AppTypography.labelUppercase(color: Colors.white).copyWith(letterSpacing: 1.4),
                    ),
                    if (content.announcementBannerCtaLabel.trim().isNotEmpty)
                      InkWell(
                        onTap: () => onNavigate?.call(content.announcementBannerCtaRoute),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white70),
                          ),
                          child: Text(
                            content.announcementBannerCtaLabel,
                            style: AppTypography.labelUppercase(color: Colors.white).copyWith(fontSize: 10),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? DesignTokens.mobilePadding : DesignTokens.desktopPadding,
            vertical: isMobile ? DesignTokens.xl : DesignTokens.xxl,
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: DesignTokens.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'FURNITURE DESIGN STUDIO',
                        style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent),
                      ),
                      const SizedBox(width: DesignTokens.sm),
                      Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(color: DesignTokens.burntOrange, shape: BoxShape.circle)),
                      const SizedBox(width: DesignTokens.sm),
                      Text(
                        'NAIROBI, KENYA',
                        style: AppTypography.labelUppercase(color: DesignTokens.textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: DesignTokens.md),
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        content.studioTagline,
                        maxLines: 1,
                        softWrap: false,
                        style: AppTypography.heroTitle(),
                      ),
                    ),
                  ),
                  const SizedBox(height: DesignTokens.xl),
                  HoverImage(
                    imageUrl: content.heroImage,
                    aspectRatio: isMobile ? 16 / 10 : 21 / 9,
                  ),
                ],
              ),
            ),
          ),
        ),
        MarqueeTicker(items: content.newsTickerItems),
      ],
    );
  }
}
