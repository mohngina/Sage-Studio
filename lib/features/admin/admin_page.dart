import 'package:flutter/material.dart';

import '../../core/responsive/breakpoints.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/site_cms_service.dart';
import '../../core/services/web_image_picker.dart';
import '../../core/theme/design_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/sage_button.dart';
import '../../core/widgets/thin_rule.dart';
import '../../models/gallery_model.dart';
import '../../models/portal_models.dart';
import '../../models/product_model.dart';
import '../../models/service_model.dart';

class AdminPage extends StatefulWidget {
  final Function(String) onNavigate;
  const AdminPage({super.key, required this.onNavigate});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  int _tabIndex = 0;

  static const _tabs = [
    'PRODUCTS',
    'HOME & OFFERS',
    'GALLERY',
    'SERVICES',
    'ORDERS & REVIEWS',
    'SETTINGS',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    return ListenableBuilder(
      listenable: Listenable.merge([AuthService.instance, SiteCmsService.instance]),
      builder: (context, _) {
        final auth = AuthService.instance;
        if (!auth.isSignedIn) {
          return _AdminAccessGate(
            title: 'Admin Portal Sign In',
            message:
                'Sign in with your administrator account (${AuthService.defaultAdminEmail}) to manage products, pricing, home page announcements, gallery, services, orders, and reviews.',
            actionLabel: 'SIGN IN AS ADMIN',
            onAction: () => widget.onNavigate(
              '/sign-in?return=${Uri.encodeQueryComponent('/admin')}&email=${Uri.encodeQueryComponent(AuthService.defaultAdminEmail)}',
            ),
          );
        }
        if (!auth.isAdmin) {
          return _AdminAccessGate(
            title: 'Administrator Access Required',
            message:
                'Signed in as ${auth.user?.email ?? 'customer'}. Only administrator accounts (default: ${AuthService.defaultAdminEmail}) can access the Admin Portal.',
            actionLabel: 'RETURN TO ACCOUNT',
            onAction: () => widget.onNavigate('/account'),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? DesignTokens.mobilePadding : DesignTokens.desktopPadding,
              vertical: isMobile ? DesignTokens.xl : DesignTokens.xxl,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: DesignTokens.maxContentWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SAGE STUDIO • ADMIN PORTAL',
                              style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent),
                            ),
                            const SizedBox(height: DesignTokens.xs),
                            Text(
                              'Website & Catalogue Manager',
                              style: AppTypography.heroTitle().copyWith(fontSize: isMobile ? 32 : 46),
                            ),
                          ],
                        ),
                        SageButton(
                          text: 'REFRESH LIVE DATA',
                          style: SageButtonStyle.secondary,
                          onTap: () async {
                            await SiteCmsService.instance.refreshAll();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Synced latest data from Supabase.')),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: DesignTokens.lg),
                    const ThinRule(),
                    const SizedBox(height: DesignTokens.lg),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (var i = 0; i < _tabs.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(right: DesignTokens.sm),
                              child: InkWell(
                                onTap: () => setState(() => _tabIndex = i),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: _tabIndex == i ? DesignTokens.textPrimary : DesignTokens.softBackground,
                                    border: Border.all(
                                      color: _tabIndex == i ? DesignTokens.textPrimary : DesignTokens.borderLight,
                                    ),
                                  ),
                                  child: Text(
                                    _tabs[i],
                                    style: AppTypography.labelUppercase(
                                      color: _tabIndex == i ? Colors.white : DesignTokens.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DesignTokens.xxl),
                    switch (_tabIndex) {
                      0 => const _ProductsTab(),
                      1 => const _HomeAndOffersTab(),
                      2 => const _GalleryTab(),
                      3 => const _ServicesTab(),
                      4 => const _OrdersAndReviewsTab(),
                      _ => const _SettingsTab(),
                    },
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AdminAccessGate extends StatelessWidget {
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  const _AdminAccessGate({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignTokens.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            padding: const EdgeInsets.all(DesignTokens.xxl),
            decoration: BoxDecoration(
              color: DesignTokens.softBackground,
              border: Border.all(color: DesignTokens.borderLight),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ADMIN PORTAL', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
                const SizedBox(height: DesignTokens.sm),
                Text(title, style: AppTypography.subTitle()),
                const SizedBox(height: DesignTokens.md),
                Text(message, style: AppTypography.bodyMedium()),
                const SizedBox(height: DesignTokens.xl),
                SageButton(
                  text: actionLabel,
                  style: SageButtonStyle.primary,
                  onTap: onAction,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 1. PRODUCTS TAB
// =============================================================================
class _ProductsTab extends StatefulWidget {
  const _ProductsTab();

  @override
  State<_ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<_ProductsTab> {
  String _query = '';
  String _filter = 'ALL'; // ALL, ACTIVE, HIDDEN

  Future<void> _openProductEditor([Product? existing]) async {
    final saved = await showDialog<Product>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _ProductEditorDialog(existing: existing),
    );
    if (saved != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${saved.title} saved.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cms = SiteCmsService.instance;
    final filtered = cms.allProducts.where((p) {
      if (_filter == 'ACTIVE' && !p.active) return false;
      if (_filter == 'HIDDEN' && p.active) return false;
      if (_query.trim().isNotEmpty) {
        final q = _query.trim().toLowerCase();
        return p.title.toLowerCase().contains(q) ||
            p.code.toLowerCase().contains(q) ||
            p.clan.toLowerCase().contains(q) ||
            p.id.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: DesignTokens.md,
          runSpacing: DesignTokens.md,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 300,
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search products (title, code, clan)',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            DropdownButton<String>(
              value: _filter,
              items: const [
                DropdownMenuItem(value: 'ALL', child: Text('All Products')),
                DropdownMenuItem(value: 'ACTIVE', child: Text('In Stock / Active')),
                DropdownMenuItem(value: 'HIDDEN', child: Text('Taken Down / Out of Stock')),
              ],
              onChanged: (v) => setState(() => _filter = v ?? 'ALL'),
            ),
            SageButton(
              text: '+ UPLOAD NEW PRODUCT',
              style: SageButtonStyle.burntOrange,
              onTap: () => _openProductEditor(),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.lg),
        Text(
          'Showing ${filtered.length} of ${cms.allProducts.length} products',
          style: AppTypography.bodySmall(),
        ),
        const SizedBox(height: DesignTokens.md),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filtered.length,
          separatorBuilder: (_, __) => const SizedBox(height: DesignTokens.sm),
          itemBuilder: (context, index) {
            final p = filtered[index];
            return Container(
              padding: const EdgeInsets.all(DesignTokens.md),
              decoration: BoxDecoration(
                color: p.active ? Colors.white : DesignTokens.softBackground,
                border: Border.all(color: DesignTokens.borderLight),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: _AdminThumb(imagePath: p.mainImage),
                  ),
                  const SizedBox(width: DesignTokens.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(p.code, style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
                            const SizedBox(width: 8),
                            if (p.isNew)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                color: DesignTokens.burntOrange,
                                child: Text('NEW',
                                    style: AppTypography.labelUppercase(color: Colors.white).copyWith(fontSize: 9)),
                              ),
                            if (!p.active) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                color: Colors.black54,
                                child: Text('TAKEN DOWN',
                                    style: AppTypography.labelUppercase(color: Colors.white).copyWith(fontSize: 9)),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text('${p.title} — ${p.subtitle}', style: AppTypography.bodyLarge()),
                        Text(
                          '${p.clan} • ${formatKsh(p.priceKsh)}${p.coverOnlyPriceKsh != null ? ' (Cover only: ${formatKsh(p.coverOnlyPriceKsh!)})' : ''}',
                          style: AppTypography.bodySmall(),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Switch(
                        value: p.active,
                        activeColor: DesignTokens.oliveAccent,
                        onChanged: (val) async {
                          try {
                            await cms.setProductActive(p.id, val);
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Failed to update status: $e')),
                              );
                            }
                          }
                        },
                      ),
                      Text(p.active ? 'In Stock' : 'Hidden', style: AppTypography.bodySmall()),
                    ],
                  ),
                  const SizedBox(width: DesignTokens.sm),
                  IconButton(
                    tooltip: 'Edit product & price',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _openProductEditor(p),
                  ),
                  IconButton(
                    tooltip: 'Delete product',
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Delete Product?'),
                          content: Text(
                            'Delete "${p.title}" (${p.code})? If this product has past orders, toggle "In Stock" off instead.',
                          ),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
                          ],
                        ),
                      );
                      if (ok == true) {
                        try {
                          await cms.deleteProduct(p.id);
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Cannot delete (may have orders). Hide it instead. ($e)')),
                            );
                          }
                        }
                      }
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ProductEditorDialog extends StatefulWidget {
  final Product? existing;
  const _ProductEditorDialog({this.existing});

  @override
  State<_ProductEditorDialog> createState() => _ProductEditorDialogState();
}

class _ProductEditorDialogState extends State<_ProductEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _id;
  late final TextEditingController _code;
  late final TextEditingController _title;
  late final TextEditingController _subtitle;
  late final TextEditingController _clan;
  late final TextEditingController _category;
  late final TextEditingController _priceKsh;
  late final TextEditingController _coverOnlyKsh;
  late final TextEditingController _mainImage;
  late final TextEditingController _hoverImage;
  late final TextEditingController _size;
  late final TextEditingController _length;
  late final TextEditingController _materials;
  late final TextEditingController _makers;
  late final TextEditingController _availability;
  late final TextEditingController _description;
  late bool _isNew;
  late bool _active;
  bool _uploading = false;
  bool _saving = false;
  String? _uploadError;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _id = TextEditingController(text: p?.id ?? 'ss-new-${DateTime.now().millisecondsSinceEpoch % 100000}');
    _code = TextEditingController(text: p?.code ?? 'SS-NEW-01');
    _title = TextEditingController(text: p?.title ?? '');
    _subtitle = TextEditingController(text: p?.subtitle ?? '');
    _clan = TextEditingController(text: p?.clan ?? 'The Bosibori Clan');
    _category = TextEditingController(text: p?.category ?? 'SOFAS');
    _priceKsh = TextEditingController(text: p != null ? p.priceKsh.toStringAsFixed(0) : '');
    _coverOnlyKsh = TextEditingController(
      text: p?.coverOnlyPriceKsh != null ? p!.coverOnlyPriceKsh!.toStringAsFixed(0) : '',
    );
    _mainImage = TextEditingController(text: p?.mainImage ?? '');
    _hoverImage = TextEditingController(text: p?.hoverImage ?? '');
    _size = TextEditingController(text: p?.size ?? 'Standard');
    _length = TextEditingController(text: p?.length ?? 'Custom');
    _materials = TextEditingController(text: (p?.materials ?? const []).join(', '));
    _makers = TextEditingController(text: (p?.makers ?? const []).join(', '));
    _availability = TextEditingController(text: p?.availability ?? 'Made to order. Custom finishes available.');
    _description = TextEditingController(text: p?.description ?? '');
    _isNew = p?.isNew ?? true;
    _active = p?.active ?? true;
  }

  @override
  void dispose() {
    for (final c in [
      _id,
      _code,
      _title,
      _subtitle,
      _clan,
      _category,
      _priceKsh,
      _coverOnlyKsh,
      _mainImage,
      _hoverImage,
      _size,
      _length,
      _materials,
      _makers,
      _availability,
      _description,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickAndUpload(TextEditingController target) async {
    setState(() => _uploadError = null);
    try {
      final picked = await pickImageBytes();
      if (picked == null) return;
      if (!mounted) return;
      setState(() => _uploading = true);
      final url = await SiteCmsService.instance.uploadMediaBytes(
        picked.bytes,
        picked.name,
        folder: 'products',
      );
      if (!mounted) return;
      setState(() => target.text = url);
    } catch (e) {
      if (mounted) {
        setState(() => _uploadError = 'Upload failed: $e');
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Product' : 'Upload New Product'),
      content: SizedBox(
        width: 560,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _id,
                        enabled: !isEdit,
                        decoration: const InputDecoration(labelText: 'Product ID (slug, e.g. ss-bos-003)'),
                        validator: (v) {
                          final s = (v ?? '').trim();
                          if (!RegExp(r'^[a-z0-9-]{3,64}$').hasMatch(s)) {
                            return 'Lowercase letters, numbers, hyphens (3-64)';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _code,
                        decoration: const InputDecoration(labelText: 'Product Code (e.g. SS-BOS-003)'),
                        validator: (v) => (v ?? '').trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                  ],
                ),
                TextFormField(
                  controller: _title,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) => (v ?? '').trim().isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _subtitle,
                  decoration: const InputDecoration(labelText: 'Subtitle (e.g. 3 seater)'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _clan,
                        decoration: const InputDecoration(labelText: 'Clan (e.g. The Bosibori Clan)'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _category,
                        decoration: const InputDecoration(labelText: 'Category (SOFAS, DINING & SEATING, OBJECTS & MIRRORS)'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _priceKsh,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Price (KSH)'),
                        validator: (v) {
                          final n = double.tryParse((v ?? '').trim());
                          if (n == null || n < 0) return 'Valid number required';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _coverOnlyKsh,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Cover-Only Price KSH (optional)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _mainImage,
                        decoration: const InputDecoration(labelText: 'Main Image URL / Asset Path'),
                        validator: (v) => (v ?? '').trim().isEmpty ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: _uploading ? null : () => _pickAndUpload(_mainImage),
                      icon: _uploading
                          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.upload_file),
                      label: Text(_uploading ? 'Uploading...' : 'Upload'),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _hoverImage,
                        decoration: const InputDecoration(labelText: 'Hover Image URL (optional)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: _uploading ? null : () => _pickAndUpload(_hoverImage),
                      icon: _uploading
                          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.upload_file),
                      label: Text(_uploading ? 'Uploading...' : 'Upload'),
                    ),
                  ],
                ),
                if (_uploadError != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    color: Colors.red.shade50,
                    child: Text(
                      _uploadError!,
                      style: TextStyle(color: Colors.red.shade800, fontSize: 12),
                    ),
                  ),
                ],
                Row(
                  children: [
                    Expanded(child: TextFormField(controller: _size, decoration: const InputDecoration(labelText: 'Size'))),
                    const SizedBox(width: 12),
                    Expanded(child: TextFormField(controller: _length, decoration: const InputDecoration(labelText: 'Dimensions / Length'))),
                  ],
                ),
                TextFormField(
                  controller: _materials,
                  decoration: const InputDecoration(labelText: 'Materials (comma-separated)'),
                ),
                TextFormField(
                  controller: _makers,
                  decoration: const InputDecoration(labelText: 'Makers (comma-separated)'),
                ),
                TextFormField(
                  controller: _availability,
                  decoration: const InputDecoration(labelText: 'Availability Note'),
                ),
                TextFormField(
                  controller: _description,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: const Text('Mark as NEW release'),
                  value: _isNew,
                  onChanged: (v) => setState(() => _isNew = v),
                ),
                SwitchListTile(
                  title: const Text('In Stock / Visible on Website'),
                  value: _active,
                  onChanged: (v) => setState(() => _active = v),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: (_uploading || _saving) ? null : () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: (_uploading || _saving)
              ? null
              : () async {
                  if (!(_formKey.currentState?.validate() ?? false)) return;
                  setState(() {
                    _saving = true;
                    _uploadError = null;
                  });
                  final price = double.parse(_priceKsh.text.trim());
                  final coverOnly = double.tryParse(_coverOnlyKsh.text.trim());
                  final base = widget.existing;
                  final product = (base ??
                          Product(
                            id: _id.text.trim(),
                            code: _code.text.trim(),
                            title: _title.text.trim(),
                            subtitle: _subtitle.text.trim(),
                            priceKsh: price,
                            mainImage: _mainImage.text.trim(),
                            hoverImage: _hoverImage.text.trim().isNotEmpty
                                ? _hoverImage.text.trim()
                                : _mainImage.text.trim(),
                            category: _category.text.trim(),
                          ))
                      .copyWith(
                    code: _code.text.trim(),
                    title: _title.text.trim(),
                    subtitle: _subtitle.text.trim(),
                    clan: _clan.text.trim(),
                    category: _category.text.trim(),
                    priceKsh: price,
                    coverOnlyPriceKsh: coverOnly,
                    mainImage: _mainImage.text.trim(),
                    hoverImage:
                        _hoverImage.text.trim().isNotEmpty ? _hoverImage.text.trim() : _mainImage.text.trim(),
                    size: _size.text.trim(),
                    length: _length.text.trim(),
                    materials: _materials.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                    makers: _makers.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                    availability: _availability.text.trim(),
                    description: _description.text.trim(),
                    isNew: _isNew,
                    active: _active,
                  );
                  try {
                    await SiteCmsService.instance.upsertProduct(product);
                    if (context.mounted) Navigator.pop(context, product);
                  } catch (e) {
                    if (mounted) {
                      setState(() {
                        _saving = false;
                        _uploadError = 'Save failed: $e';
                      });
                    }
                  }
                },
          child: Text(_saving ? 'Saving...' : 'Save Product'),
        ),
      ],
    );
  }
}

// =============================================================================
// 2. HOME & OFFERS TAB
// =============================================================================
class _HomeAndOffersTab extends StatefulWidget {
  const _HomeAndOffersTab();

  @override
  State<_HomeAndOffersTab> createState() => _HomeAndOffersTabState();
}

class _HomeAndOffersTabState extends State<_HomeAndOffersTab> {
  late bool _bannerEnabled;
  late final TextEditingController _bannerText;
  late final TextEditingController _bannerCtaLabel;
  late final TextEditingController _bannerCtaRoute;
  late final TextEditingController _tickerItems;
  late final TextEditingController _tagline;
  late final TextEditingController _subheading;
  late final TextEditingController _heroImage;
  late final TextEditingController _featuredIds;
  late final TextEditingController _founderTitle;
  late final TextEditingController _founderSubtitle;
  late final TextEditingController _founderBioFull;
  late final TextEditingController _founderEssay;
  late final TextEditingController _founderImage;
  late final TextEditingController _founderFilmUrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final c = SiteCmsService.instance.content;
    _bannerEnabled = c.announcementBannerEnabled;
    _bannerText = TextEditingController(text: c.announcementBannerText);
    _bannerCtaLabel = TextEditingController(text: c.announcementBannerCtaLabel);
    _bannerCtaRoute = TextEditingController(text: c.announcementBannerCtaRoute);
    _tickerItems = TextEditingController(text: c.newsTickerItems.join('\n'));
    _tagline = TextEditingController(text: c.studioTagline);
    _subheading = TextEditingController(text: c.studioSubheading);
    _heroImage = TextEditingController(text: c.heroImage);
    _featuredIds = TextEditingController(text: c.featuredProductIds.join(', '));
    _founderTitle = TextEditingController(text: c.founderTitle);
    _founderSubtitle = TextEditingController(text: c.founderSubtitle);
    _founderBioFull = TextEditingController(text: c.founderBioFull);
    _founderEssay = TextEditingController(text: c.founderEssay);
    _founderImage = TextEditingController(text: c.founderImage);
    _founderFilmUrl = TextEditingController(text: c.founderFilmUrl);
  }

  @override
  void dispose() {
    for (final c in [
      _bannerText,
      _bannerCtaLabel,
      _bannerCtaRoute,
      _tickerItems,
      _tagline,
      _subheading,
      _heroImage,
      _featuredIds,
      _founderTitle,
      _founderSubtitle,
      _founderBioFull,
      _founderEssay,
      _founderImage,
      _founderFilmUrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _uploadInto(TextEditingController target, String folder) async {
    try {
      final picked = await pickImageBytes();
      if (picked == null) return;
      if (!mounted) return;
      setState(() => _saving = true);
      final url = await SiteCmsService.instance.uploadMediaBytes(picked.bytes, picked.name, folder: folder);
      if (!mounted) return;
      setState(() => target.text = url);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _saveAll() async {
    setState(() => _saving = true);
    try {
      final cms = SiteCmsService.instance;
      await cms.saveSiteContent('announcements', {
        'banner_enabled': _bannerEnabled,
        'banner_text': _bannerText.text.trim(),
        'banner_cta_label': _bannerCtaLabel.text.trim(),
        'banner_cta_route': _bannerCtaRoute.text.trim().isEmpty ? '/shop' : _bannerCtaRoute.text.trim(),
        'ticker_items': _tickerItems.text.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
      });
      await cms.saveSiteContent('home_hero', {
        'studio_tagline': _tagline.text.trim(),
        'studio_subheading': _subheading.text.trim(),
        'hero_image': _heroImage.text.trim(),
        'featured_product_ids':
            _featuredIds.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
      });
      await cms.saveSiteContent('founder_story', {
        'founder_title': _founderTitle.text.trim(),
        'founder_subtitle': _founderSubtitle.text.trim(),
        'founder_bio_full': _founderBioFull.text.trim(),
        'founder_essay': _founderEssay.text.trim(),
        'founder_image': _founderImage.text.trim(),
        'founder_film_url': _founderFilmUrl.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Home page & offers updated.')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Save failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ANNOUNCEMENTS & NEW PRODUCT OFFERS', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Show Top Announcement Banner on Home Page'),
          value: _bannerEnabled,
          onChanged: (v) => setState(() => _bannerEnabled = v),
        ),
        TextField(
          controller: _bannerText,
          decoration: const InputDecoration(
            labelText: 'Announcement / Offer Text (e.g. "20% OFF THE BOSIBORI COLLECTION THIS WEEK")',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _bannerCtaLabel,
                decoration: const InputDecoration(labelText: 'Button Label', border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: DesignTokens.md),
            Expanded(
              child: TextField(
                controller: _bannerCtaRoute,
                decoration: const InputDecoration(labelText: 'Button Route (e.g. /shop)', border: OutlineInputBorder()),
              ),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.md),
        TextField(
          controller: _tickerItems,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Scrolling Marquee Ticker Items (one per line)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: DesignTokens.xxl),
        Text('HERO SECTION & FEATURED PRODUCTS', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _tagline,
          decoration: const InputDecoration(labelText: 'Hero Tagline', border: OutlineInputBorder()),
        ),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _heroImage,
                decoration: const InputDecoration(labelText: 'Hero Image URL / Asset', border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: 8),
            SageButton(
              text: 'UPLOAD IMAGE',
              style: SageButtonStyle.secondary,
              onTap: () => _uploadInto(_heroImage, 'hero'),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _featuredIds,
          decoration: const InputDecoration(
            labelText: 'Featured Product IDs on Home Page (comma-separated, e.g. ss-pillow-003, ss-zol-001)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: DesignTokens.xxl),
        Text('OUR STORY / FOUNDER SECTION', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _founderTitle,
                decoration: const InputDecoration(labelText: 'Story Title', border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: DesignTokens.md),
            Expanded(
              child: TextField(
                controller: _founderSubtitle,
                decoration: const InputDecoration(labelText: 'Story Subtitle', border: OutlineInputBorder()),
              ),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _founderImage,
                decoration: const InputDecoration(labelText: 'Founder Image URL / Asset', border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: 8),
            SageButton(
              text: 'UPLOAD IMAGE',
              style: SageButtonStyle.secondary,
              onTap: () => _uploadInto(_founderImage, 'founder'),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _founderBioFull,
          maxLines: 5,
          decoration: const InputDecoration(labelText: 'Home Page Story Text', border: OutlineInputBorder()),
        ),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _founderEssay,
          maxLines: 6,
          decoration: const InputDecoration(labelText: 'Founder Page Full Essay', border: OutlineInputBorder()),
        ),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _founderFilmUrl,
          decoration: const InputDecoration(
            labelText: 'Studio Process Film YouTube URL',
            hintText: 'https://www.youtube.com/watch?v=...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: DesignTokens.xl),
        SageButton(
          text: _saving ? 'SAVING...' : 'SAVE HOME PAGE CHANGES',
          style: SageButtonStyle.primary,
          onTap: _saving ? () {} : _saveAll,
        ),
      ],
    );
  }
}

// =============================================================================
// 3. GALLERY TAB
// =============================================================================
class _GalleryTab extends StatefulWidget {
  const _GalleryTab();

  @override
  State<_GalleryTab> createState() => _GalleryTabState();
}

class _GalleryTabState extends State<_GalleryTab> {
  Future<void> _editGallery([GalleryItem? existing]) async {
    final idCtrl = TextEditingController(text: existing?.id ?? 'g-${DateTime.now().millisecondsSinceEpoch % 10000}');
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final catCtrl = TextEditingController(text: existing?.category ?? 'STUDIO STUDY');
    final yearCtrl = TextEditingController(text: existing?.year ?? '2026');
    final imgCtrl = TextEditingController(text: existing?.image ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final storyCtrl = TextEditingController(text: existing?.storyDetails ?? '');
    final accentCtrl = TextEditingController(
      text: existing != null ? GalleryItem.colorToHex(existing.accentColour) : '#690400',
    );
    var featured = existing?.featured ?? false;
    var active = existing?.active ?? true;
    var uploading = false;
    var saving = false;
    String? dialogError;

    final saved = await showDialog<GalleryItem>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'Add Gallery Item' : 'Edit Gallery Item'),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: idCtrl, enabled: existing == null, decoration: const InputDecoration(labelText: 'ID')),
                  TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
                  TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
                  TextField(controller: yearCtrl, decoration: const InputDecoration(labelText: 'Year')),
                  Row(
                    children: [
                      Expanded(child: TextField(controller: imgCtrl, decoration: const InputDecoration(labelText: 'Image URL'))),
                      TextButton.icon(
                        onPressed: uploading
                            ? null
                            : () async {
                                setLocal(() => dialogError = null);
                                try {
                                  final picked = await pickImageBytes();
                                  if (picked == null) return;
                                  setLocal(() => uploading = true);
                                  final url = await SiteCmsService.instance
                                      .uploadMediaBytes(picked.bytes, picked.name, folder: 'gallery');
                                  setLocal(() => imgCtrl.text = url);
                                } catch (e) {
                                  setLocal(() => dialogError = 'Upload failed: $e');
                                } finally {
                                  setLocal(() => uploading = false);
                                }
                              },
                        icon: uploading
                            ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.upload_file),
                        label: Text(uploading ? 'Uploading...' : 'Upload'),
                      ),
                    ],
                  ),
                  if (dialogError != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      color: Colors.red.shade50,
                      child: Text(dialogError!, style: TextStyle(color: Colors.red.shade800, fontSize: 12)),
                    ),
                  ],
                  TextField(controller: accentCtrl, decoration: const InputDecoration(labelText: 'Accent Hex (e.g. #690400)')),
                  TextField(controller: descCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Short Description')),
                  TextField(controller: storyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Story Details')),
                  SwitchListTile(
                    title: const Text('Featured'),
                    value: featured,
                    onChanged: (v) => setLocal(() => featured = v),
                  ),
                  SwitchListTile(
                    title: const Text('Visible on Gallery Page'),
                    value: active,
                    onChanged: (v) => setLocal(() => active = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: (uploading || saving) ? null : () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: (uploading || saving)
                  ? null
                  : () async {
                      if (idCtrl.text.trim().isEmpty || titleCtrl.text.trim().isEmpty) {
                        setLocal(() => dialogError = 'ID and Title are required.');
                        return;
                      }
                      setLocal(() {
                        saving = true;
                        dialogError = null;
                      });
                      final item = GalleryItem(
                        id: idCtrl.text.trim(),
                        title: titleCtrl.text.trim(),
                        category: catCtrl.text.trim(),
                        image: imgCtrl.text.trim(),
                        description: descCtrl.text.trim(),
                        year: yearCtrl.text.trim(),
                        accentColour: GalleryItem.parseHexColor(accentCtrl.text, const Color(0xFF690400)),
                        featured: featured,
                        storyDetails: storyCtrl.text.trim(),
                        active: active,
                      );
                      try {
                        await SiteCmsService.instance.upsertGalleryItem(item);
                        if (ctx.mounted) Navigator.pop(ctx, item);
                      } catch (e) {
                        setLocal(() {
                          saving = false;
                          dialogError = 'Save failed: $e';
                        });
                      }
                    },
              child: Text(saving ? 'Saving...' : 'Save'),
            ),
          ],
        ),
      ),
    );
    if (saved != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${saved.title} saved.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = SiteCmsService.instance.allGalleryItems;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: SageButton(
            text: '+ ADD GALLERY ITEM',
            style: SageButtonStyle.burntOrange,
            onTap: () => _editGallery(),
          ),
        ),
        const SizedBox(height: DesignTokens.md),
        for (final item in items)
          Container(
            margin: const EdgeInsets.only(bottom: DesignTokens.sm),
            padding: const EdgeInsets.all(DesignTokens.md),
            decoration: BoxDecoration(
              color: item.active ? Colors.white : DesignTokens.softBackground,
              border: Border.all(color: DesignTokens.borderLight),
            ),
            child: Row(
              children: [
                SizedBox(width: 64, height: 64, child: _AdminThumb(imagePath: item.image)),
                const SizedBox(width: DesignTokens.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${item.category} • ${item.year}', style: AppTypography.labelUppercase()),
                      Text(item.title, style: AppTypography.bodyLarge()),
                      Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTypography.bodySmall()),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => _editGallery(item)),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => SiteCmsService.instance.deleteGalleryItem(item.id),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// 4. SERVICES TAB
// =============================================================================
class _ServicesTab extends StatefulWidget {
  const _ServicesTab();

  @override
  State<_ServicesTab> createState() => _ServicesTabState();
}

class _ServicesTabState extends State<_ServicesTab> {
  Future<void> _editService([StudioService? existing]) async {
    final idCtrl = TextEditingController(text: existing?.id ?? 's-${DateTime.now().millisecondsSinceEpoch % 10000}');
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final subCtrl = TextEditingController(text: existing?.subtitle ?? '');
    final catCtrl = TextEditingController(text: existing?.category ?? 'BESPOKE FURNITURE');
    final imgCtrl = TextEditingController(text: existing?.image ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final delivCtrl = TextEditingController(text: (existing?.deliverables ?? const []).join('\n'));
    var active = existing?.active ?? true;
    var uploading = false;
    var saving = false;
    String? dialogError;

    final saved = await showDialog<StudioService>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'Add Service' : 'Edit Service'),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: idCtrl, enabled: existing == null, decoration: const InputDecoration(labelText: 'ID')),
                  TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
                  TextField(controller: subCtrl, decoration: const InputDecoration(labelText: 'Subtitle')),
                  TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Category')),
                  Row(
                    children: [
                      Expanded(child: TextField(controller: imgCtrl, decoration: const InputDecoration(labelText: 'Image URL / Asset'))),
                      TextButton.icon(
                        onPressed: uploading
                            ? null
                            : () async {
                                setLocal(() => dialogError = null);
                                try {
                                  final picked = await pickImageBytes();
                                  if (picked == null) return;
                                  setLocal(() => uploading = true);
                                  final url = await SiteCmsService.instance
                                      .uploadMediaBytes(picked.bytes, picked.name, folder: 'services');
                                  setLocal(() => imgCtrl.text = url);
                                } catch (e) {
                                  setLocal(() => dialogError = 'Upload failed: $e');
                                } finally {
                                  setLocal(() => uploading = false);
                                }
                              },
                        icon: uploading
                            ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.upload_file),
                        label: Text(uploading ? 'Uploading...' : 'Upload'),
                      ),
                    ],
                  ),
                  if (dialogError != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      color: Colors.red.shade50,
                      child: Text(dialogError!, style: TextStyle(color: Colors.red.shade800, fontSize: 12)),
                    ),
                  ],
                  TextField(controller: descCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Description')),
                  TextField(
                    controller: delivCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration(labelText: 'Deliverables (one per line)'),
                  ),
                  SwitchListTile(
                    title: const Text('Active on Services Page'),
                    value: active,
                    onChanged: (v) => setLocal(() => active = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: (uploading || saving) ? null : () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: (uploading || saving)
                  ? null
                  : () async {
                      if (idCtrl.text.trim().isEmpty || titleCtrl.text.trim().isEmpty) {
                        setLocal(() => dialogError = 'ID and Title are required.');
                        return;
                      }
                      setLocal(() {
                        saving = true;
                        dialogError = null;
                      });
                      final svc = StudioService(
                        id: idCtrl.text.trim(),
                        title: titleCtrl.text.trim(),
                        subtitle: subCtrl.text.trim(),
                        category: catCtrl.text.trim(),
                        description: descCtrl.text.trim(),
                        deliverables:
                            delivCtrl.text.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                        image: imgCtrl.text.trim(),
                        active: active,
                      );
                      try {
                        await SiteCmsService.instance.upsertService(svc);
                        if (ctx.mounted) Navigator.pop(ctx, svc);
                      } catch (e) {
                        setLocal(() {
                          saving = false;
                          dialogError = 'Save failed: $e';
                        });
                      }
                    },
              child: Text(saving ? 'Saving...' : 'Save'),
            ),
          ],
        ),
      ),
    );
    if (saved != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${saved.title} saved.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final services = SiteCmsService.instance.allServices;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: SageButton(
            text: '+ ADD SERVICE',
            style: SageButtonStyle.burntOrange,
            onTap: () => _editService(),
          ),
        ),
        const SizedBox(height: DesignTokens.md),
        for (final s in services)
          Container(
            margin: const EdgeInsets.only(bottom: DesignTokens.sm),
            padding: const EdgeInsets.all(DesignTokens.md),
            decoration: BoxDecoration(
              color: s.active ? Colors.white : DesignTokens.softBackground,
              border: Border.all(color: DesignTokens.borderLight),
            ),
            child: Row(
              children: [
                SizedBox(width: 64, height: 64, child: _AdminThumb(imagePath: s.image)),
                const SizedBox(width: DesignTokens.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.category, style: AppTypography.labelUppercase()),
                      Text('${s.title} — ${s.subtitle}', style: AppTypography.bodyLarge()),
                      Text('${s.deliverables.length} deliverables', style: AppTypography.bodySmall()),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => _editService(s)),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => SiteCmsService.instance.deleteService(s.id),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// 5. ORDERS & REVIEWS TAB
// =============================================================================
class _OrdersAndReviewsTab extends StatefulWidget {
  const _OrdersAndReviewsTab();

  @override
  State<_OrdersAndReviewsTab> createState() => _OrdersAndReviewsTabState();
}

class _OrdersAndReviewsTabState extends State<_OrdersAndReviewsTab> {
  List<CustomerOrder> _orders = const [];
  List<ProductReview> _reviews = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        SiteCmsService.instance.adminFetchOrders(),
        SiteCmsService.instance.adminFetchReviews(),
      ]);
      if (!mounted) return;
      setState(() {
        _orders = results[0] as List<CustomerOrder>;
        _reviews = results[1] as List<ProductReview>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load orders/reviews: $e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()));
    if (_error != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_error!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: DesignTokens.md),
          SageButton(text: 'RETRY', style: SageButtonStyle.secondary, onTap: _load),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('CUSTOMER ORDERS (${_orders.length})', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.md),
        if (_orders.isEmpty)
          Text('No orders yet.', style: AppTypography.bodyMedium())
        else
          for (final o in _orders)
            Container(
              margin: const EdgeInsets.only(bottom: DesignTokens.sm),
              padding: const EdgeInsets.all(DesignTokens.md),
              decoration: BoxDecoration(color: Colors.white, border: Border.all(color: DesignTokens.borderLight)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${o.orderRef} • ${formatKsh(o.totalKsh)}', style: AppTypography.bodyLarge()),
                        Text('${o.contactName} (${o.contactEmail} • ${o.contactPhone})', style: AppTypography.bodySmall()),
                        Text(
                          '${formatDate(o.createdAt)} • ${o.lines.map((l) => '${l.quantity}x ${l.title}').join(', ')}',
                          style: AppTypography.bodySmall(),
                        ),
                      ],
                    ),
                  ),
                  DropdownButton<OrderStatus>(
                    value: o.status,
                    items: OrderStatus.values
                        .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
                        .toList(),
                    onChanged: (next) async {
                      if (next == null || next == o.status) return;
                      try {
                        await SiteCmsService.instance.adminUpdateOrderStatus(o.id, next);
                        await _load();
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Update failed: $e')));
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
        const SizedBox(height: DesignTokens.xxl),
        Text('PRODUCT REVIEWS MODERATION (${_reviews.length})',
            style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.md),
        if (_reviews.isEmpty)
          Text('No reviews submitted yet.', style: AppTypography.bodyMedium())
        else
          for (final r in _reviews)
            Container(
              margin: const EdgeInsets.only(bottom: DesignTokens.sm),
              padding: const EdgeInsets.all(DesignTokens.md),
              decoration: BoxDecoration(color: Colors.white, border: Border.all(color: DesignTokens.borderLight)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${r.reviewerName} • ${r.rating}/5 ★ • ${r.productId} [${r.status.name.toUpperCase()}]',
                          style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent),
                        ),
                        if ((r.title ?? '').isNotEmpty) Text(r.title!, style: AppTypography.bodyLarge()),
                        Text(r.body, style: AppTypography.bodySmall()),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: r.status == ModerationStatus.approved
                        ? null
                        : () async {
                            await SiteCmsService.instance.adminModerateReview(r.id, ModerationStatus.approved);
                            await _load();
                          },
                    child: const Text('Approve'),
                  ),
                  TextButton(
                    onPressed: r.status == ModerationStatus.rejected
                        ? null
                        : () async {
                            await SiteCmsService.instance.adminModerateReview(r.id, ModerationStatus.rejected);
                            await _load();
                          },
                    child: const Text('Reject', style: TextStyle(color: Colors.redAccent)),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

// =============================================================================
// 6. SETTINGS & INFO CENTRE TAB
// =============================================================================
class _SettingsTab extends StatefulWidget {
  const _SettingsTab();

  @override
  State<_SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<_SettingsTab> {
  late final TextEditingController _deliveryFee;
  late bool _paymentsEnabled;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _location;
  late final TextEditingController _hours;
  late final TextEditingController _infoCentre;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final cms = SiteCmsService.instance;
    _deliveryFee = TextEditingController(
      text: cms.storeSettings.deliveryFeeKsh?.toStringAsFixed(0) ?? '',
    );
    _paymentsEnabled = cms.storeSettings.paymentsEnabled;
    _email = TextEditingController(text: cms.content.email);
    _phone = TextEditingController(text: cms.content.phone);
    _location = TextEditingController(text: cms.content.location);
    _hours = TextEditingController(text: cms.content.studioHours);
    _infoCentre = TextEditingController(text: cms.content.infoCentreItems.join('\n'));
  }

  @override
  void dispose() {
    for (final c in [_deliveryFee, _email, _phone, _location, _hours, _infoCentre]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final cms = SiteCmsService.instance;
      final fee = _deliveryFee.text.trim().isEmpty ? null : double.tryParse(_deliveryFee.text.trim());
      await cms.updateStoreSettings(deliveryFeeKsh: fee, paymentsEnabled: _paymentsEnabled);
      await cms.saveSiteContent('contact_info', {
        'email': _email.text.trim(),
        'phone': _phone.text.trim(),
        'location': _location.text.trim(),
        'studio_hours': _hours.text.trim(),
      });
      await cms.saveSiteContent('info_centre', {
        'items': _infoCentre.text.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Store settings & terms saved.')));
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Save failed: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('STORE & CHECKOUT SETTINGS', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _deliveryFee,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Delivery Fee KSH (leave blank for "confirmed by studio")',
            border: OutlineInputBorder(),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Enable Online M-Pesa Payments at Checkout'),
          value: _paymentsEnabled,
          onChanged: (v) => setState(() => _paymentsEnabled = v),
        ),
        const SizedBox(height: DesignTokens.xl),
        Text('STUDIO CONTACT & HOURS', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(child: TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()))),
            const SizedBox(width: DesignTokens.md),
            Expanded(child: TextField(controller: _phone, decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()))),
          ],
        ),
        const SizedBox(height: DesignTokens.sm),
        Row(
          children: [
            Expanded(child: TextField(controller: _location, decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder()))),
            const SizedBox(width: DesignTokens.md),
            Expanded(child: TextField(controller: _hours, decoration: const InputDecoration(labelText: 'Studio Hours', border: OutlineInputBorder()))),
          ],
        ),
        const SizedBox(height: DesignTokens.xl),
        Text('INFO CENTRE TERMS (ONE PER LINE)', style: AppTypography.labelUppercase(color: DesignTokens.oliveAccent)),
        const SizedBox(height: DesignTokens.sm),
        TextField(
          controller: _infoCentre,
          maxLines: 8,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        const SizedBox(height: DesignTokens.xl),
        SageButton(
          text: _saving ? 'SAVING...' : 'SAVE SETTINGS',
          style: SageButtonStyle.primary,
          onTap: _saving ? () {} : _save,
        ),
      ],
    );
  }
}

class _AdminThumb extends StatelessWidget {
  final String imagePath;
  const _AdminThumb({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    if (imagePath.isEmpty) {
      return Container(color: DesignTokens.softBackground, child: const Icon(Icons.image_not_supported_outlined));
    }
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined),
      );
    }
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined),
    );
  }
}
