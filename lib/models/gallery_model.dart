import 'package:flutter/material.dart';

class GalleryItem {
  final String id;
  final String title;
  final String category;
  final String image;
  final String description;
  final String year;
  final Color accentColour;
  final String surfaceColorHex;
  final bool featured;
  final String storyDetails;
  final String location;
  final String projectType;
  final String scale;
  final List<String> highlights;
  final List<String> galleryImages;
  final bool active;
  final int sortOrder;

  const GalleryItem({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.description,
    required this.year,
    required this.accentColour,
    this.surfaceColorHex = '#E6E3E2',
    this.featured = false,
    required this.storyDetails,
    this.location = '',
    this.projectType = '',
    this.scale = '',
    this.highlights = const [],
    this.galleryImages = const [],
    this.active = true,
    this.sortOrder = 0,
  });

  List<String> get allImages {
    final list = <String>[];
    if (image.isNotEmpty) list.add(image);
    for (final img in galleryImages) {
      if (img.isNotEmpty && !list.contains(img)) list.add(img);
    }
    return list;
  }

  static Color parseHexColor(String? raw, Color fallback) {
    final s = (raw ?? '').trim().replaceFirst('#', '');
    if (s.length == 6) {
      final v = int.tryParse('FF$s', radix: 16);
      if (v != null) return Color(v);
    } else if (s.length == 8) {
      final v = int.tryParse(s, radix: 16);
      if (v != null) return Color(v);
    }
    return fallback;
  }

  static String colorToHex(Color c) {
    final hex = c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();
    return '#$hex';
  }

  factory GalleryItem.fromMap(Map<String, dynamic> m) => GalleryItem(
        id: (m['id'] ?? '').toString(),
        title: (m['title'] ?? '').toString(),
        category: (m['category'] ?? '').toString(),
        image: (m['image'] ?? '').toString(),
        description: (m['description'] ?? '').toString(),
        year: (m['year'] ?? '2025').toString(),
        accentColour: parseHexColor(m['accent_color_hex']?.toString(), const Color(0xFF690400)),
        surfaceColorHex: (m['surface_color_hex'] ?? '#E6E3E2').toString(),
        featured: m['featured'] == true,
        storyDetails: (m['story_details'] ?? '').toString(),
        location: (m['location'] ?? '').toString(),
        projectType: (m['project_type'] ?? '').toString(),
        scale: (m['scale'] ?? '').toString(),
        highlights: (m['highlights'] is List)
            ? (m['highlights'] as List).map((e) => e.toString()).toList()
            : const [],
        galleryImages: (m['gallery_images'] is List)
            ? (m['gallery_images'] as List).map((e) => e.toString()).toList()
            : const [],
        active: m['active'] != false,
        sortOrder: (m['sort_order'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toDbMap() => {
        'id': id,
        'title': title,
        'category': category,
        'image': image,
        'description': description,
        'year': year,
        'accent_color_hex': colorToHex(accentColour),
        'surface_color_hex': surfaceColorHex,
        'featured': featured,
        'story_details': storyDetails,
        'active': active,
        'sort_order': sortOrder,
      };
}
