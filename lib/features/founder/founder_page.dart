import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/widgets/signature_watermark.dart';
import '../../core/widgets/thin_rule.dart';
import '../../core/widgets/sage_button.dart';
import '../../core/widgets/youtube_player_widget.dart';
import '../../core/services/site_cms_service.dart';
import '../home/widgets/footer_section.dart';

class FounderPage extends StatefulWidget {
  final Function(String) onNavigate;
  const FounderPage({super.key, required this.onNavigate});

  @override
  State<FounderPage> createState() => _FounderPageState();
}

class _FounderPageState extends State<FounderPage> {
  int _activeTab = 0;

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return ListenableBuilder(
      listenable: SiteCmsService.instance,
      builder: (context, _) => SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? DesignTokens.mobilePadding : DesignTokens.desktopPadding,
              vertical: isMobile ? DesignTokens.xl : DesignTokens.xxl,
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: DesignTokens.maxContentWidth),
                child: Stack(
                  children: [
                const Positioned(
                  right: 0,
                  bottom: 40,
                  child: SignatureWatermark(fontSize: 140),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Founder's Page", style: AppTypography.heroTitle().copyWith(fontSize: isMobile ? 40 : 64)),
                    const SizedBox(height: DesignTokens.sm),
                    Text("MEET THE CREATIVE DIRECTOR & CERAMIC ARTISAN", style: AppTypography.labelUppercase()),
                    const SizedBox(height: DesignTokens.xl),
                    const ThinRule(),
                    const SizedBox(height: DesignTokens.xxxl),
                    ResponsiveLayout(
                      mobile: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FounderPortraitFrame(),
                          const SizedBox(height: DesignTokens.xxl),
                          _FounderContentColumn(
                            activeTab: _activeTab,
                            onTabChange: (index) => setState(() => _activeTab = index),
                            onNavigate: widget.onNavigate,
                          ),
                        ],
                      ),
                      desktop: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            flex: 5,
                            child: _FounderPortraitFrame(),
                          ),
                          const SizedBox(width: DesignTokens.xxxl),
                          Expanded(
                            flex: 6,
                            child: _FounderContentColumn(
                              activeTab: _activeTab,
                              onTabChange: (index) => setState(() => _activeTab = index),
                              onNavigate: widget.onNavigate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
          const SizedBox(height: DesignTokens.xxl),
          FooterSection(onNavigate: widget.onNavigate),
        ],
      ),
    ),
    );
  }
}

class _FounderPortraitFrame extends StatelessWidget {
  const _FounderPortraitFrame();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 580,
      decoration: BoxDecoration(
        color: DesignTokens.softBackground,
        border: Border.all(color: DesignTokens.borderLight),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          SiteCmsService.instance.content.founderImage.startsWith('http')
              ? Image.network(
                  SiteCmsService.instance.content.founderImage,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  SiteCmsService.instance.content.founderImage,
                  fit: BoxFit.cover,
                ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.65),
                ],
              ),
            ),
          ),
          Positioned(
            left: DesignTokens.xl,
            bottom: DesignTokens.xxl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  SiteCmsService.instance.content.founderTitle,
                  style: AppTypography.heroTitle(color: Colors.white).copyWith(fontSize: 44),
                ),
                const SizedBox(height: 4),
                Text(
                  SiteCmsService.instance.content.founderSubtitle,
                  style: AppTypography.labelUppercase(color: Colors.white.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FounderContentColumn extends StatelessWidget {
  final int activeTab;
  final Function(int) onTabChange;
  final Function(String) onNavigate;

  const _FounderContentColumn({
    required this.activeTab,
    required this.onTabChange,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => onTabChange(0),
              child: Column(
                children: [
                  Text('ESSAY & PHILOSOPHY',
                      style: AppTypography.labelUppercase(
                          color: activeTab == 0 ? DesignTokens.burntOrange : DesignTokens.textMuted)),
                  const SizedBox(height: 4),
                  Container(
                    height: 2,
                    width: 120,
                    color: activeTab == 0 ? DesignTokens.burntOrange : Colors.transparent,
                  ),
                ],
              ),
            ),
            const SizedBox(width: DesignTokens.xl),
            GestureDetector(
              onTap: () => onTabChange(1),
              child: Column(
                children: [
                  Text('STUDIO PROCESS FILM',
                      style: AppTypography.labelUppercase(
                          color: activeTab == 1 ? DesignTokens.burntOrange : DesignTokens.textMuted)),
                  const SizedBox(height: 4),
                  Container(
                    height: 2,
                    width: 120,
                    color: activeTab == 1 ? DesignTokens.burntOrange : Colors.transparent,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.xxl),
        if (activeTab == 0) ...[
          Text(
            SiteCmsService.instance.content.founderEssay,
            style: AppTypography.bodyLarge(color: DesignTokens.textPrimary),
          ),
          const SizedBox(height: DesignTokens.xxl),
          SageButton(
            text: 'INITIATE A COMMISSION WITH BOSIBORI',
            style: SageButtonStyle.burntOrange,
            onTap: () => onNavigate('/contact'),
          ),
        ] else ...[
          YouTubeEmbedPlayer(
            videoUrl: SiteCmsService.instance.content.founderFilmUrl,
          ),
        ],
      ],
    );
  }
}
