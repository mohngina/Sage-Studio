import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/content_data.dart';
import '../../data/gallery_data.dart';
import '../../data/product_data.dart';
import '../../models/gallery_model.dart';
import '../../models/portal_models.dart';
import '../../models/product_model.dart';
import '../../models/service_model.dart';
import 'auth_service.dart';

/// Editable site-wide content (Home hero, announcements, story, contact, info centre).
class SiteContentState {
  final String studioTagline;
  final String studioSubheading;
  final String heroImage;
  final bool announcementBannerEnabled;
  final String announcementBannerText;
  final String announcementBannerCtaLabel;
  final String announcementBannerCtaRoute;
  final List<String> newsTickerItems;
  final String founderTitle;
  final String founderSubtitle;
  final String founderBioShort;
  final String founderBioFull;
  final String founderEssay;
  final String founderImage;
  final String founderFilmUrl;
  final String email;
  final String phone;
  final String location;
  final String studioHours;
  final List<String> infoCentreItems;
  final List<String> featuredProductIds;

  const SiteContentState({
    this.studioTagline = ContentData.studioTagline,
    this.studioSubheading = ContentData.studioSubheading,
    this.heroImage = 'assets/images/products/hero_sofa.jpg',
    this.announcementBannerEnabled = false,
    this.announcementBannerText = '',
    this.announcementBannerCtaLabel = 'EXPLORE COLLECTION',
    this.announcementBannerCtaRoute = '/shop',
    this.newsTickerItems = ContentData.newsTickerItems,
    this.founderTitle = ContentData.founderTitle,
    this.founderSubtitle = ContentData.founderSubtitle,
    this.founderBioShort = ContentData.founderBioShort,
    this.founderBioFull = ContentData.founderBioFull,
    this.founderEssay = ContentData.founderEssay,
    this.founderImage = ContentData.founderImage,
    this.founderFilmUrl = ContentData.founderFilmUrl,
    this.email = ContentData.email,
    this.phone = ContentData.phone,
    this.location = ContentData.location,
    this.studioHours = ContentData.studioHours,
    this.infoCentreItems = ContentData.infoCentreItems,
    this.featuredProductIds = const ['ss-pillow-003', 'ss-zol-001'],
  });

  SiteContentState copyWith({
    String? studioTagline,
    String? studioSubheading,
    String? heroImage,
    bool? announcementBannerEnabled,
    String? announcementBannerText,
    String? announcementBannerCtaLabel,
    String? announcementBannerCtaRoute,
    List<String>? newsTickerItems,
    String? founderTitle,
    String? founderSubtitle,
    String? founderBioShort,
    String? founderBioFull,
    String? founderEssay,
    String? founderImage,
    String? founderFilmUrl,
    String? email,
    String? phone,
    String? location,
    String? studioHours,
    List<String>? infoCentreItems,
    List<String>? featuredProductIds,
  }) =>
      SiteContentState(
        studioTagline: studioTagline ?? this.studioTagline,
        studioSubheading: studioSubheading ?? this.studioSubheading,
        heroImage: heroImage ?? this.heroImage,
        announcementBannerEnabled: announcementBannerEnabled ?? this.announcementBannerEnabled,
        announcementBannerText: announcementBannerText ?? this.announcementBannerText,
        announcementBannerCtaLabel: announcementBannerCtaLabel ?? this.announcementBannerCtaLabel,
        announcementBannerCtaRoute: announcementBannerCtaRoute ?? this.announcementBannerCtaRoute,
        newsTickerItems: newsTickerItems ?? this.newsTickerItems,
        founderTitle: founderTitle ?? this.founderTitle,
        founderSubtitle: founderSubtitle ?? this.founderSubtitle,
        founderBioShort: founderBioShort ?? this.founderBioShort,
        founderBioFull: founderBioFull ?? this.founderBioFull,
        founderEssay: founderEssay ?? this.founderEssay,
        founderImage: founderImage ?? this.founderImage,
        founderFilmUrl: founderFilmUrl ?? this.founderFilmUrl,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        location: location ?? this.location,
        studioHours: studioHours ?? this.studioHours,
        infoCentreItems: infoCentreItems ?? this.infoCentreItems,
        featuredProductIds: featuredProductIds ?? this.featuredProductIds,
      );

  static List<String> _listOr(dynamic v, List<String> fallback) {
    if (v is List) {
      final parsed = v.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
      if (parsed.isNotEmpty) return parsed;
    }
    return fallback;
  }

  static String _strOr(dynamic v, String fallback) {
    final s = v?.toString().trim() ?? '';
    return s.isNotEmpty ? s : fallback;
  }

  SiteContentState mergeFromRows(List<Map<String, dynamic>> rows) {
    var next = this;
    for (final row in rows) {
      final key = row['key']?.toString() ?? '';
      final val = row['value'] is Map ? Map<String, dynamic>.from(row['value'] as Map) : const <String, dynamic>{};
      switch (key) {
        case 'home_hero':
          next = next.copyWith(
            studioTagline: _strOr(val['studio_tagline'], next.studioTagline),
            studioSubheading: _strOr(val['studio_subheading'], next.studioSubheading),
            heroImage: _strOr(val['hero_image'], next.heroImage),
            featuredProductIds: _listOr(val['featured_product_ids'], next.featuredProductIds),
          );
          break;
        case 'announcements':
          next = next.copyWith(
            announcementBannerEnabled: val['banner_enabled'] == true,
            announcementBannerText: (val['banner_text'] ?? '').toString(),
            announcementBannerCtaLabel: _strOr(val['banner_cta_label'], next.announcementBannerCtaLabel),
            announcementBannerCtaRoute: _strOr(val['banner_cta_route'], next.announcementBannerCtaRoute),
            newsTickerItems: _listOr(val['ticker_items'], next.newsTickerItems),
          );
          break;
        case 'founder_story':
          next = next.copyWith(
            founderTitle: _strOr(val['founder_title'], next.founderTitle),
            founderSubtitle: _strOr(val['founder_subtitle'], next.founderSubtitle),
            founderBioShort: _strOr(val['founder_bio_short'], next.founderBioShort),
            founderBioFull: _strOr(val['founder_bio_full'], next.founderBioFull),
            founderEssay: _strOr(val['founder_essay'], next.founderEssay),
            founderImage: _strOr(val['founder_image'], next.founderImage),
            founderFilmUrl: _strOr(val['founder_film_url'], next.founderFilmUrl),
          );
          break;
        case 'contact_info':
          next = next.copyWith(
            email: _strOr(val['email'], next.email),
            phone: _strOr(val['phone'], next.phone),
            location: _strOr(val['location'], next.location),
            studioHours: _strOr(val['studio_hours'], next.studioHours),
          );
          break;
        case 'info_centre':
          next = next.copyWith(
            infoCentreItems: _listOr(val['items'], next.infoCentreItems),
          );
          break;
      }
    }
    return next;
  }
}

/// Live storefront catalogue, CMS content, and admin CRUD service backed by Supabase.
class SiteCmsService extends ChangeNotifier {
  SiteCmsService._();
  static final SiteCmsService instance = SiteCmsService._();

  static const String mediaBucket = 'site-media';

  List<Product> _products = List<Product>.of(ProductData.sampleProducts);
  List<GalleryItem> _galleryItems = List<GalleryItem>.of(GalleryData.items);
  List<StudioService> _services = List<StudioService>.of(ContentData.services);
  SiteContentState _content = const SiteContentState();
  StoreSettings _storeSettings = const StoreSettings();
  bool _loaded = false;

  bool get isLoaded => _loaded;
  List<Product> get allProducts => List.unmodifiable(_products);
  List<Product> get activeProducts => _products.where((p) => p.active).toList(growable: false);
  List<GalleryItem> get allGalleryItems => List.unmodifiable(_galleryItems);
  List<GalleryItem> get activeGalleryItems => _galleryItems.where((g) => g.active).toList(growable: false);
  List<StudioService> get allServices => List.unmodifiable(_services);
  List<StudioService> get activeServices => _services.where((s) => s.active).toList(growable: false);
  SiteContentState get content => _content;
  StoreSettings get storeSettings => _storeSettings;

  SupabaseClient get _db => Supabase.instance.client;
  bool get _canQuery => AuthService.instance.isClientReady;

  /// Builds dynamic clans from [activeProducts], preserving the curated clan order
  /// and metadata from [ProductData.sampleClans].
  List<ClanCategory> get activeClans {
    final byClan = <String, List<Product>>{};
    for (final p in activeProducts) {
      final key = p.clan.trim().toLowerCase();
      byClan.putIfAbsent(key, () => []).add(p);
    }

    final result = <ClanCategory>[];
    final seenKeys = <String>{};

    for (final base in ProductData.sampleClans) {
      final key = base.name.trim().toLowerCase();
      seenKeys.add(key);
      final prods = byClan[key] ?? const <Product>[];
      if (prods.isEmpty) continue;
      result.add(ClanCategory(
        id: base.id,
        name: base.name,
        code: base.code,
        department: base.department,
        subtitle: base.subtitle,
        description: base.description,
        heroImage: prods.first.mainImage.isNotEmpty ? prods.first.mainImage : base.heroImage,
        products: prods,
      ));
    }

    // Any new clan created via Admin Portal.
    for (final entry in byClan.entries) {
      if (seenKeys.contains(entry.key) || entry.value.isEmpty) continue;
      final first = entry.value.first;
      final slug = first.clan.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
      result.add(ClanCategory(
        id: 'clan-$slug',
        name: first.clan,
        code: 'CLAN-${slug.toUpperCase()}',
        department: first.category,
        subtitle: '${entry.value.length} Piece${entry.value.length == 1 ? '' : 's'}',
        description: '${first.clan} — handcrafted by Sage Studio.',
        heroImage: first.mainImage,
        products: entry.value,
      ));
    }

    return result;
  }

  List<Product> featuredProducts({int count = 2}) {
    final active = activeProducts;
    final selected = <Product>[];
    for (final id in _content.featuredProductIds) {
      final match = active.where((p) => p.id == id).firstOrNull;
      if (match != null && !selected.any((s) => s.id == match.id)) {
        selected.add(match);
      }
    }
    for (final p in active) {
      if (selected.length >= count) break;
      if (!selected.any((s) => s.id == p.id)) selected.add(p);
    }
    return selected.take(count).toList();
  }

  Product? findProduct(String? raw) {
    final target = raw?.trim().toLowerCase();
    if (target == null || target.isEmpty) return null;
    for (final p in _products) {
      if (p.id.toLowerCase() == target || p.code.toLowerCase() == target) return p;
    }
    return null;
  }

  Future<void> initialise() async {
    if (!_canQuery) return;
    await refreshAll();
  }

  Future<void> refreshAll() async {
    if (!_canQuery) return;
    await Future.wait([
      _loadCatalogue(),
      _loadSiteContent(),
      _loadGallery(),
      _loadServices(),
      _loadStoreSettings(),
    ]);
    _loaded = true;
    notifyListeners();
  }

  Future<void> _loadCatalogue() async {
    try {
      final rows = await _db
          .from('catalogue_products')
          .select('*')
          .order('sort_order', ascending: true)
          .order('created_at', ascending: true);
      if (rows.isEmpty) return;

      final fallbackById = {for (final p in ProductData.sampleProducts) p.id: p};
      final remoteById = <String, Product>{};
      for (final r in rows) {
        final pid = r['product_id']?.toString() ?? '';
        if (pid.isEmpty) continue;
        remoteById[pid] = Product.fromMap(r, fallback: fallbackById[pid]);
      }

      // Preserve seed order for existing products, then append newly created admin products.
      final merged = <Product>[];
      for (final seed in ProductData.sampleProducts) {
        merged.add(remoteById.remove(seed.id) ?? seed);
      }
      merged.addAll(remoteById.values);
      _products = merged;
    } catch (e) {
      debugPrint('[SiteCmsService._loadCatalogue] $e');
    }
  }

  Future<void> _loadSiteContent() async {
    try {
      final rows = await _db.from('site_content').select('key, value');
      if (rows.isNotEmpty) {
        _content = const SiteContentState().mergeFromRows(rows.cast<Map<String, dynamic>>());
      }
    } catch (e) {
      debugPrint('[SiteCmsService._loadSiteContent] $e');
    }
  }

  Future<void> _loadGallery() async {
    try {
      final rows = await _db
          .from('gallery_items')
          .select('*')
          .order('sort_order', ascending: true)
          .order('created_at', ascending: true);
      if (rows.isEmpty) return;
      _galleryItems = rows.map((r) => GalleryItem.fromMap(r)).toList();
    } catch (e) {
      debugPrint('[SiteCmsService._loadGallery] $e');
    }
  }

  Future<void> _loadServices() async {
    try {
      final rows = await _db
          .from('studio_services')
          .select('*')
          .order('sort_order', ascending: true)
          .order('created_at', ascending: true);
      if (rows.isEmpty) return;
      _services = rows.map((r) => StudioService.fromMap(r)).toList();
    } catch (e) {
      debugPrint('[SiteCmsService._loadServices] $e');
    }
  }

  Future<void> _loadStoreSettings() async {
    try {
      final row = await _db.from('store_settings').select('delivery_fee_ksh, payments_enabled').eq('id', 1).maybeSingle();
      if (row != null) {
        _storeSettings = StoreSettings.fromMap(row);
      }
    } catch (e) {
      debugPrint('[SiteCmsService._loadStoreSettings] $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Admin: Media Upload
  // ---------------------------------------------------------------------------
  Future<String> uploadMedia(XFile file, {String folder = 'products'}) async {
    final bytes = await file.readAsBytes();
    return uploadMediaBytes(bytes, file.name, folder: folder);
  }

  Future<String> uploadMediaBytes(Uint8List bytes, String fileName, {String folder = 'products'}) async {
    final safeName = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final ext = safeName.contains('.') ? safeName.split('.').last.toLowerCase() : 'jpg';
    final path = '$folder/${DateTime.now().millisecondsSinceEpoch}_$safeName';
    final contentType = switch (ext) {
      'png' => 'image/png',
      'webp' => 'image/webp',
      'gif' => 'image/gif',
      _ => 'image/jpeg',
    };
    await _db.storage.from(mediaBucket).uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(upsert: true, contentType: contentType),
        );
    return _db.storage.from(mediaBucket).getPublicUrl(path);
  }

  // ---------------------------------------------------------------------------
  // Admin: Products CRUD
  // ---------------------------------------------------------------------------
  Future<void> upsertProduct(Product product) async {
    await _db.from('catalogue_products').upsert(product.toDbMap(), onConflict: 'product_id');
    await _loadCatalogue();
    notifyListeners();
  }

  Future<void> setProductActive(String productId, bool active) async {
    final existing = findProduct(productId);
    if (existing != null) {
      await upsertProduct(existing.copyWith(active: active));
      return;
    }
    await _db.from('catalogue_products').update({'active': active}).eq('product_id', productId);
    await _loadCatalogue();
    notifyListeners();
  }

  Future<void> deleteProduct(String productId) async {
    await _db.from('catalogue_products').delete().eq('product_id', productId);
    _products = _products.where((p) => p.id != productId).toList();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Admin: Site Content & Store Settings
  // ---------------------------------------------------------------------------
  Future<void> saveSiteContent(String key, Map<String, dynamic> value) async {
    await _db.from('site_content').upsert({'key': key, 'value': value}, onConflict: 'key');
    await _loadSiteContent();
    notifyListeners();
  }

  Future<void> updateStoreSettings({double? deliveryFeeKsh, required bool paymentsEnabled}) async {
    await _db.from('store_settings').update({
      'delivery_fee_ksh': deliveryFeeKsh,
      'payments_enabled': paymentsEnabled,
    }).eq('id', 1);
    await _loadStoreSettings();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Admin: Gallery & Services
  // ---------------------------------------------------------------------------
  Future<void> seedDefaultGalleryIfEmpty() async {
    final existing = await _db.from('gallery_items').select('id').limit(1);
    if (existing.isEmpty) {
      for (var i = 0; i < GalleryData.items.length; i++) {
        final item = GalleryData.items[i];
        await _db.from('gallery_items').upsert(
          GalleryItem(
            id: item.id,
            title: item.title,
            category: item.category,
            image: item.image,
            description: item.description,
            year: item.year,
            accentColour: item.accentColour,
            surfaceColorHex: item.surfaceColorHex,
            featured: item.featured,
            storyDetails: item.storyDetails,
            active: true,
            sortOrder: i,
          ).toDbMap(),
          onConflict: 'id',
        );
      }
      await _loadGallery();
      notifyListeners();
    }
  }

  Future<void> upsertGalleryItem(GalleryItem item) async {
    await seedDefaultGalleryIfEmpty();
    await _db.from('gallery_items').upsert(item.toDbMap(), onConflict: 'id');
    await _loadGallery();
    notifyListeners();
  }

  Future<void> deleteGalleryItem(String id) async {
    await seedDefaultGalleryIfEmpty();
    await _db.from('gallery_items').delete().eq('id', id);
    await _loadGallery();
    notifyListeners();
  }

  Future<void> seedDefaultServicesIfEmpty() async {
    final existing = await _db.from('studio_services').select('id').limit(1);
    if (existing.isEmpty) {
      for (var i = 0; i < ContentData.services.length; i++) {
        final svc = ContentData.services[i];
        await _db.from('studio_services').upsert(
          StudioService(
            id: svc.id,
            title: svc.title,
            subtitle: svc.subtitle,
            category: svc.category,
            description: svc.description,
            deliverables: svc.deliverables,
            image: svc.image,
            active: true,
            sortOrder: i,
          ).toDbMap(),
          onConflict: 'id',
        );
      }
      await _loadServices();
      notifyListeners();
    }
  }

  Future<void> upsertService(StudioService service) async {
    await seedDefaultServicesIfEmpty();
    await _db.from('studio_services').upsert(service.toDbMap(), onConflict: 'id');
    await _loadServices();
    notifyListeners();
  }

  Future<void> deleteService(String id) async {
    await seedDefaultServicesIfEmpty();
    await _db.from('studio_services').delete().eq('id', id);
    await _loadServices();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Admin: Orders & Reviews Moderation
  // ---------------------------------------------------------------------------
  Future<List<CustomerOrder>> adminFetchOrders() async {
    final rows = await _db
        .from('orders')
        .select('*, order_items(*)')
        .order('created_at', ascending: false)
        .limit(100);
    return rows.map(CustomerOrder.fromMap).toList();
  }

  Future<void> adminUpdateOrderStatus(String orderId, OrderStatus status) async {
    final dbStatus = switch (status) {
      OrderStatus.pendingPayment => 'pending_payment',
      OrderStatus.paid => 'paid',
      OrderStatus.failed => 'failed',
      OrderStatus.cancelled => 'cancelled',
      OrderStatus.fulfilled => 'fulfilled',
    };
    await _db.rpc('admin_update_order_status', params: {
      'p_order_id': orderId,
      'p_status': dbStatus,
    });
  }

  Future<List<ProductReview>> adminFetchReviews() async {
    final rows = await _db
        .from('reviews')
        .select('id, product_id, rating, title, body, reviewer_name, verified_purchase, created_at, moderation_status')
        .order('created_at', ascending: false)
        .limit(150);
    return rows.map(ProductReview.fromMap).toList();
  }

  Future<void> adminModerateReview(String reviewId, ModerationStatus status) async {
    await _db
        .from('reviews')
        .update({'moderation_status': status.name})
        .eq('id', reviewId);
  }
}
