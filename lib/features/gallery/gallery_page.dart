import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/widgets/signature_watermark.dart';
import '../../core/widgets/thin_rule.dart';
import '../../core/widgets/image_frame.dart';
import '../../core/widgets/hover_image.dart';
import '../../core/services/site_cms_service.dart';
import '../../models/gallery_model.dart';
import '../home/widgets/footer_section.dart';

class GalleryPage extends StatelessWidget {
  final Function(String) onNavigate;

  const GalleryPage({super.key, required this.onNavigate});

  void _showItemModal(BuildContext context, GalleryItem item) {
    showDialog(
      context: context,
      builder: (context) => _ProjectDetailDialog(item: item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final items = SiteCmsService.instance.activeGalleryItems;

    return SingleChildScrollView(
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
                      bottom: 0,
                      child: SignatureWatermark(fontSize: 140),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Projects', style: AppTypography.heroTitle().copyWith(fontSize: isMobile ? 40 : 64)),
                        const SizedBox(height: DesignTokens.sm),
                        Text(
                          'RESIDENTIAL INTERIORS, APARTMENT FURNISHING & BESPOKE STYLING',
                          style: AppTypography.labelUppercase(),
                        ),
                        const SizedBox(height: DesignTokens.xl),
                        const ThinRule(),
                        const SizedBox(height: DesignTokens.xxxl),
                        for (var i = 0; i < items.length; i++) ...[
                          if (!isMobile)
                            Align(
                              alignment: i.isEven ? Alignment.centerRight : Alignment.centerLeft,
                              child: _GallerySurfaceBlock(
                                item: items[i],
                                accentColor: items[i].accentColour,
                                backgroundColor: GalleryItem.parseHexColor(
                                  items[i].surfaceColorHex,
                                  i.isEven ? DesignTokens.softBackground : DesignTokens.sageAccent,
                                ),
                                onTap: () => _showItemModal(context, items[i]),
                              ),
                            )
                          else
                            _GallerySurfaceBlock(
                              item: items[i],
                              accentColor: items[i].accentColour,
                              backgroundColor: GalleryItem.parseHexColor(
                                items[i].surfaceColorHex,
                                i.isEven ? DesignTokens.softBackground : DesignTokens.sageAccent,
                              ),
                              onTap: () => _showItemModal(context, items[i]),
                            ),
                          if (i < items.length - 1)
                            SizedBox(height: isMobile ? DesignTokens.xxl : DesignTokens.xxxl),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: DesignTokens.xxl),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}

class _ProjectDetailDialog extends StatefulWidget {
  final GalleryItem item;

  const _ProjectDetailDialog({required this.item});

  @override
  State<_ProjectDetailDialog> createState() => _ProjectDetailDialogState();
}

class _ProjectDetailDialogState extends State<_ProjectDetailDialog> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final images = item.allImages;
    final activeImage = images.isNotEmpty ? images[_selectedIndex.clamp(0, images.length - 1)] : item.image;
    final isMobile = Breakpoints.isMobile(context);

    return Dialog(
      backgroundColor: DesignTokens.primaryBackground,
      insetPadding: EdgeInsets.all(isMobile ? DesignTokens.md : DesignTokens.xl),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Container(
          padding: EdgeInsets.all(isMobile ? DesignTokens.lg : DesignTokens.xxl),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.category,
                        style: AppTypography.labelUppercase(color: DesignTokens.burntOrange),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: DesignTokens.textPrimary),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: DesignTokens.xs),
                Text(
                  item.title,
                  style: AppTypography.sectionTitle(color: DesignTokens.textPrimary)
                      .copyWith(fontSize: isMobile ? 28 : 40),
                ),
                if (item.location.isNotEmpty || item.projectType.isNotEmpty || item.scale.isNotEmpty) ...[
                  const SizedBox(height: DesignTokens.md),
                  Wrap(
                    spacing: DesignTokens.lg,
                    runSpacing: DesignTokens.xs,
                    children: [
                      if (item.location.isNotEmpty)
                        _MetaLabel(label: 'LOCATION', value: item.location),
                      if (item.projectType.isNotEmpty)
                        _MetaLabel(label: 'PROJECT TYPE', value: item.projectType),
                      if (item.scale.isNotEmpty)
                        _MetaLabel(label: 'SCOPE', value: item.scale),
                    ],
                  ),
                ],
                const SizedBox(height: DesignTokens.md),
                const ThinRule(),
                const SizedBox(height: DesignTokens.lg),
                SizedBox(
                  height: isMobile ? 260 : 440,
                  width: double.infinity,
                  child: HoverImage(
                    imageUrl: activeImage,
                    aspectRatio: 16 / 10,
                    fit: BoxFit.cover,
                  ),
                ),
                if (images.length > 1) ...[
                  const SizedBox(height: DesignTokens.md),
                  SizedBox(
                    height: 76,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      separatorBuilder: (_, __) => const SizedBox(width: DesignTokens.sm),
                      itemBuilder: (context, idx) {
                        final selected = idx == _selectedIndex;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedIndex = idx),
                          child: Container(
                            width: 96,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selected ? item.accentColour : DesignTokens.borderLight,
                                width: selected ? 2.5 : 1,
                              ),
                            ),
                            child: HoverImage(
                              imageUrl: images[idx],
                              aspectRatio: 96 / 76,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: DesignTokens.lg),
                Text(item.storyDetails, style: AppTypography.bodyLarge()),
                if (item.highlights.isNotEmpty) ...[
                  const SizedBox(height: DesignTokens.lg),
                  Text('KEY ITEM HIGHLIGHTS', style: AppTypography.labelUppercase(color: DesignTokens.textPrimary)),
                  const SizedBox(height: DesignTokens.sm),
                  Wrap(
                    spacing: DesignTokens.sm,
                    runSpacing: DesignTokens.sm,
                    children: [
                      for (final h in item.highlights)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: DesignTokens.softBackground,
                            border: Border.all(color: DesignTokens.borderLight),
                          ),
                          child: Text(h, style: AppTypography.bodySmall(color: DesignTokens.textPrimary)),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: DesignTokens.lg),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text('YEAR: ${item.year} • ${images.length} PHOTOS', style: AppTypography.bodySmall()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaLabel extends StatelessWidget {
  final String label;
  final String value;

  const _MetaLabel({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: AppTypography.labelUppercase(color: DesignTokens.textMuted).copyWith(fontSize: 11),
          ),
          TextSpan(
            text: value,
            style: AppTypography.bodySmall(color: DesignTokens.textPrimary).copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _GallerySurfaceBlock extends StatelessWidget {
  final GalleryItem item;
  final Color accentColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _GallerySurfaceBlock({
    required this.item,
    required this.accentColor,
    required this.backgroundColor,
    required this.onTap,
  });

  Widget _buildDetailsColumn(BuildContext context, {required CrossAxisAlignment crossAxisAlignment, required TextAlign textAlign}) {
    final images = item.allImages;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          item.category,
          textAlign: textAlign,
          style: AppTypography.labelUppercase(color: accentColor).copyWith(fontSize: 11),
        ),
        const SizedBox(height: DesignTokens.sm),
        Text(
          item.title,
          textAlign: textAlign,
          style: AppTypography.cardTitle(color: DesignTokens.textPrimary),
        ),
        if (item.location.isNotEmpty) ...[
          const SizedBox(height: DesignTokens.xs),
          Text(
            item.location.toUpperCase(),
            textAlign: textAlign,
            style: AppTypography.bodySmall(color: DesignTokens.textMuted).copyWith(letterSpacing: 1.0),
          ),
        ],
        const SizedBox(height: DesignTokens.md),
        Text(
          item.description,
          textAlign: textAlign,
          style: AppTypography.bodyMedium(color: DesignTokens.textPrimary),
        ),
        if (item.highlights.isNotEmpty) ...[
          const SizedBox(height: DesignTokens.md),
          Text(
            item.highlights.take(4).join(' • '),
            textAlign: textAlign,
            style: AppTypography.bodySmall(color: DesignTokens.textMuted),
          ),
        ],
        if (images.length > 1) ...[
          const SizedBox(height: DesignTokens.md),
          Row(
            mainAxisAlignment: crossAxisAlignment == CrossAxisAlignment.center
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              for (var idx = 0; idx < images.length && idx < 4; idx++) ...[
                SizedBox(
                  width: 48,
                  height: 48,
                  child: HoverImage(imageUrl: images[idx], aspectRatio: 1, fit: BoxFit.cover),
                ),
                const SizedBox(width: 6),
              ],
              if (images.length > 4)
                Container(
                  width: 48,
                  height: 48,
                  color: DesignTokens.primaryBackground.withValues(alpha: 0.7),
                  alignment: Alignment.center,
                  child: Text(
                    '+${images.length - 4}',
                    style: AppTypography.bodySmall(color: DesignTokens.textPrimary)
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: DesignTokens.md),
        Text(
          'VIEW PROJECT (${images.length} PHOTOS) →',
          textAlign: textAlign,
          style: AppTypography.labelUppercase(color: accentColor).copyWith(fontSize: 11),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: isMobile ? double.infinity : 920,
          padding: EdgeInsets.all(isMobile ? DesignTokens.lg : DesignTokens.xxl),
          color: backgroundColor,
          child: Stack(
            children: [
              if (!isMobile)
                Positioned(
                  left: 300,
                  top: 0,
                  bottom: 0,
                  child: Container(width: 1, color: DesignTokens.borderLight),
                ),
              ResponsiveLayout(
                mobile: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ImageFrameWithAccent(
                        imageUrl: item.image,
                        accentColor: accentColor,
                        width: 240,
                        height: 300,
                      ),
                    ),
                    const SizedBox(height: DesignTokens.xl),
                    _buildDetailsColumn(
                      context,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                desktop: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Padding(
                        padding: const EdgeInsets.only(right: DesignTokens.lg),
                        child: _buildDetailsColumn(
                          context,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(width: DesignTokens.xl),
                    ImageFrameWithAccent(
                      imageUrl: item.image,
                      accentColor: accentColor,
                      width: 320,
                      height: 400,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
