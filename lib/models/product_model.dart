class Product {
  final String id;
  final String code;
  final String title;
  final String subtitle;
  final double priceKsh;
  final double? originalPriceKsh;
  final double? customPriceUsd;
  final double? coverOnlyPriceKsh;
  final double? originalCoverOnlyPriceKsh;
  final double? coverOnlyPriceUsd;
  final double? discountPercent;
  final String? priceKshLabel;
  final String? priceUsdLabel;
  final String mainImage;
  final String hoverImage;
  final String category;
  final String clan;
  final String description;
  final String size;
  final String length;
  final String cushionType;
  final String craftedIn;
  final List<String> makers;
  final List<String> materials;
  final String woodType;
  final String dimensions;
  final String availability;
  final List<String> details;
  final bool isNew;
  final bool active;
  final int sortOrder;

  const Product({
    required this.id,
    required this.code,
    required this.title,
    required this.subtitle,
    required this.priceKsh,
    this.originalPriceKsh,
    this.customPriceUsd,
    this.coverOnlyPriceKsh,
    this.originalCoverOnlyPriceKsh,
    this.coverOnlyPriceUsd,
    this.discountPercent,
    this.priceKshLabel,
    this.priceUsdLabel,
    required this.mainImage,
    required this.hoverImage,
    required this.category,
    this.clan = 'The Bosibori Clan',
    this.description = '',
    this.size = 'Standard',
    this.length = 'Custom',
    this.cushionType = 'Pocket springs & density foam',
    this.craftedIn = '',
    this.makers = const [],
    this.materials = const [],
    this.woodType = '',
    this.dimensions = '',
    this.availability = 'Made to order. Custom finishes available.',
    this.details = const [],
    this.isNew = false,
    this.active = true,
    this.sortOrder = 0,
  });

  double get price => priceKsh;
  double get priceUsd => customPriceUsd ?? (priceKsh / 130.0);
  bool get hasDiscount =>
      discountPercent != null &&
      discountPercent! > 0 &&
      originalPriceKsh != null &&
      originalPriceKsh! > priceKsh;
  double get savingsKsh => hasDiscount ? (originalPriceKsh! - priceKsh) : 0.0;
  double get coverOnlySavingsKsh =>
      (hasDiscount && originalCoverOnlyPriceKsh != null && coverOnlyPriceKsh != null)
          ? (originalCoverOnlyPriceKsh! - coverOnlyPriceKsh!)
          : 0.0;

  Product withPillowOption(String option) {
    if (coverOnlyPriceKsh == null) return this;
    final isCoverOnly = option == 'Cover only';
    final selectedKsh = isCoverOnly ? coverOnlyPriceKsh! : priceKsh;
    final selectedOriginalKsh = isCoverOnly ? originalCoverOnlyPriceKsh : originalPriceKsh;
    final selectedUsd = isCoverOnly ? (coverOnlyPriceUsd ?? (coverOnlyPriceKsh! / 130.0).roundToDouble()) : priceUsd;
    return Product(
      id: '$id-${isCoverOnly ? "cover-only" : "cover-insert"}',
      code: code,
      title: title,
      subtitle: '$subtitle ($option)',
      priceKsh: selectedKsh,
      originalPriceKsh: selectedOriginalKsh,
      customPriceUsd: selectedUsd,
      coverOnlyPriceKsh: coverOnlyPriceKsh,
      originalCoverOnlyPriceKsh: originalCoverOnlyPriceKsh,
      coverOnlyPriceUsd: coverOnlyPriceUsd,
      discountPercent: discountPercent,
      mainImage: mainImage,
      hoverImage: hoverImage,
      category: category,
      clan: clan,
      description: description,
      size: size,
      length: length,
      cushionType: cushionType,
      craftedIn: craftedIn,
      makers: makers,
      materials: materials,
      woodType: woodType,
      dimensions: dimensions,
      availability: availability,
      details: details,
      isNew: isNew,
      active: active,
      sortOrder: sortOrder,
    );
  }

  Product copyWith({
    String? id,
    String? code,
    String? title,
    String? subtitle,
    double? priceKsh,
    double? originalPriceKsh,
    double? customPriceUsd,
    double? coverOnlyPriceKsh,
    double? originalCoverOnlyPriceKsh,
    double? coverOnlyPriceUsd,
    double? discountPercent,
    String? priceKshLabel,
    String? priceUsdLabel,
    String? mainImage,
    String? hoverImage,
    String? category,
    String? clan,
    String? description,
    String? size,
    String? length,
    String? cushionType,
    String? craftedIn,
    List<String>? makers,
    List<String>? materials,
    String? woodType,
    String? dimensions,
    String? availability,
    List<String>? details,
    bool? isNew,
    bool? active,
    int? sortOrder,
  }) =>
      Product(
        id: id ?? this.id,
        code: code ?? this.code,
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
        priceKsh: priceKsh ?? this.priceKsh,
        originalPriceKsh: originalPriceKsh ?? this.originalPriceKsh,
        customPriceUsd: customPriceUsd ?? this.customPriceUsd,
        coverOnlyPriceKsh: coverOnlyPriceKsh ?? this.coverOnlyPriceKsh,
        originalCoverOnlyPriceKsh: originalCoverOnlyPriceKsh ?? this.originalCoverOnlyPriceKsh,
        coverOnlyPriceUsd: coverOnlyPriceUsd ?? this.coverOnlyPriceUsd,
        discountPercent: discountPercent ?? this.discountPercent,
        priceKshLabel: priceKshLabel ?? this.priceKshLabel,
        priceUsdLabel: priceUsdLabel ?? this.priceUsdLabel,
        mainImage: mainImage ?? this.mainImage,
        hoverImage: hoverImage ?? this.hoverImage,
        category: category ?? this.category,
        clan: clan ?? this.clan,
        description: description ?? this.description,
        size: size ?? this.size,
        length: length ?? this.length,
        cushionType: cushionType ?? this.cushionType,
        craftedIn: craftedIn ?? this.craftedIn,
        makers: makers ?? this.makers,
        materials: materials ?? this.materials,
        woodType: woodType ?? this.woodType,
        dimensions: dimensions ?? this.dimensions,
        availability: availability ?? this.availability,
        details: details ?? this.details,
        isNew: isNew ?? this.isNew,
        active: active ?? this.active,
        sortOrder: sortOrder ?? this.sortOrder,
      );

  static double? _toDoubleOrNull(dynamic v) =>
      v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));

  static List<String> _toStringList(dynamic v) {
    if (v is List) return v.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
    return const [];
  }

  factory Product.fromMap(Map<String, dynamic> m, {Product? fallback}) {
    final mainImg = (m['image_path'] ?? '').toString().trim();
    final hoverImg = (m['hover_image'] ?? '').toString().trim();
    final fallbackMain = fallback?.mainImage ?? '';
    final resolvedMain = mainImg.isNotEmpty ? mainImg : fallbackMain;
    final resolvedHover = hoverImg.isNotEmpty
        ? hoverImg
        : ((fallback?.hoverImage ?? '').isNotEmpty ? fallback!.hoverImage : resolvedMain);
    final makersList = _toStringList(m['makers']);
    final materialsList = _toStringList(m['materials']);
    final detailsList = _toStringList(m['details']);

    final remotePrice = _toDoubleOrNull(m['price_ksh']);
    final remoteCoverOnly = _toDoubleOrNull(m['cover_only_price_ksh']);
    final remoteDiscount = _toDoubleOrNull(m['discount_percent']);
    final isStalePreOfferRemote = fallback != null &&
        fallback.hasDiscount &&
        remoteDiscount == null &&
        remotePrice != null &&
        (remotePrice - fallback.originalPriceKsh!).abs() < 1.0;

    return Product(
      id: (m['product_id'] ?? fallback?.id ?? '').toString(),
      code: (m['code'] ?? fallback?.code ?? '').toString(),
      title: (m['title'] ?? fallback?.title ?? '').toString(),
      subtitle: (m['subtitle'] ?? fallback?.subtitle ?? '').toString(),
      priceKsh: isStalePreOfferRemote ? fallback.priceKsh : (remotePrice ?? fallback?.priceKsh ?? 0),
      originalPriceKsh: _toDoubleOrNull(m['original_price_ksh']) ?? fallback?.originalPriceKsh,
      customPriceUsd: isStalePreOfferRemote
          ? fallback.customPriceUsd
          : (_toDoubleOrNull(m['custom_price_usd']) ?? fallback?.customPriceUsd),
      coverOnlyPriceKsh: isStalePreOfferRemote
          ? fallback.coverOnlyPriceKsh
          : (remoteCoverOnly ?? fallback?.coverOnlyPriceKsh),
      originalCoverOnlyPriceKsh:
          _toDoubleOrNull(m['original_cover_only_price_ksh']) ?? fallback?.originalCoverOnlyPriceKsh,
      coverOnlyPriceUsd: isStalePreOfferRemote
          ? fallback.coverOnlyPriceUsd
          : (_toDoubleOrNull(m['cover_only_price_usd']) ?? fallback?.coverOnlyPriceUsd),
      discountPercent: remoteDiscount ?? fallback?.discountPercent,
      priceKshLabel: isStalePreOfferRemote
          ? fallback.priceKshLabel
          : ((m['price_label'] as String?) ?? fallback?.priceKshLabel),
      priceUsdLabel: isStalePreOfferRemote
          ? fallback.priceUsdLabel
          : ((m['price_usd_label'] as String?) ?? fallback?.priceUsdLabel),
      mainImage: resolvedMain,
      hoverImage: resolvedHover,
      category: (m['category']?.toString().trim().isNotEmpty ?? false)
          ? m['category'].toString()
          : (fallback?.category ?? 'SOFAS'),
      clan: (m['clan']?.toString().trim().isNotEmpty ?? false)
          ? m['clan'].toString()
          : (fallback?.clan ?? 'The Bosibori Clan'),
      description: (m['description']?.toString().trim().isNotEmpty ?? false)
          ? m['description'].toString()
          : (fallback?.description ?? ''),
      size: (m['size']?.toString().trim().isNotEmpty ?? false)
          ? m['size'].toString()
          : (fallback?.size ?? 'Standard'),
      length: (m['length']?.toString().trim().isNotEmpty ?? false)
          ? m['length'].toString()
          : (fallback?.length ?? 'Custom'),
      cushionType: (m['cushion_type']?.toString().trim().isNotEmpty ?? false)
          ? m['cushion_type'].toString()
          : (fallback?.cushionType ?? 'Pocket springs & density foam'),
      craftedIn: (m['crafted_in']?.toString().trim().isNotEmpty ?? false)
          ? m['crafted_in'].toString()
          : (fallback?.craftedIn ?? ''),
      makers: makersList.isNotEmpty ? makersList : (fallback?.makers ?? const []),
      materials: materialsList.isNotEmpty ? materialsList : (fallback?.materials ?? const []),
      woodType: (m['wood_type']?.toString().trim().isNotEmpty ?? false)
          ? m['wood_type'].toString()
          : (fallback?.woodType ?? ''),
      dimensions: (m['dimensions']?.toString().trim().isNotEmpty ?? false)
          ? m['dimensions'].toString()
          : (fallback?.dimensions ?? ''),
      availability: (m['availability']?.toString().trim().isNotEmpty ?? false)
          ? m['availability'].toString()
          : (fallback?.availability ?? 'Made to order. Custom finishes available.'),
      details: detailsList.isNotEmpty ? detailsList : (fallback?.details ?? const []),
      isNew: m.containsKey('is_new') ? (m['is_new'] == true) : (fallback?.isNew ?? false),
      active: m.containsKey('active') ? (m['active'] != false) : (fallback?.active ?? true),
      sortOrder: (m['sort_order'] as num?)?.toInt() ?? (fallback?.sortOrder ?? 0),
    );
  }

  Map<String, dynamic> toDbMap() => {
        'product_id': id,
        'code': code,
        'title': title,
        'subtitle': subtitle,
        'clan': clan,
        'image_path': mainImage,
        'hover_image': hoverImage.isNotEmpty ? hoverImage : mainImage,
        'price_ksh': priceKsh,
        'custom_price_usd': customPriceUsd,
        'cover_only_price_ksh': coverOnlyPriceKsh,
        'cover_only_price_usd': coverOnlyPriceUsd,
        'price_label': priceKshLabel,
        'price_usd_label': priceUsdLabel,
        'category': category,
        'description': description,
        'size': size,
        'length': length,
        'cushion_type': cushionType,
        'crafted_in': craftedIn,
        'makers': makers,
        'materials': materials,
        'wood_type': woodType,
        'dimensions': dimensions,
        'availability': availability,
        'details': details,
        'is_new': isNew,
        'active': active,
        'sort_order': sortOrder,
      };
}

class ClanCategory {
  final String id;
  final String name;
  final String code;
  final String department;
  final String subtitle;
  final String description;
  final String heroImage;
  final List<Product> products;

  const ClanCategory({
    required this.id,
    required this.name,
    required this.code,
    required this.department,
    required this.subtitle,
    required this.description,
    required this.heroImage,
    required this.products,
  });
}
