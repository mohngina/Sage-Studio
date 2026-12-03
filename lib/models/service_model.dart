class StudioService {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String description;
  final List<String> deliverables;
  final String image;
  final bool active;
  final int sortOrder;

  const StudioService({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.description,
    required this.deliverables,
    required this.image,
    this.active = true,
    this.sortOrder = 0,
  });

  factory StudioService.fromMap(Map<String, dynamic> m) => StudioService(
        id: (m['id'] ?? '').toString(),
        title: (m['title'] ?? '').toString(),
        subtitle: (m['subtitle'] ?? '').toString(),
        category: (m['category'] ?? '').toString(),
        description: (m['description'] ?? '').toString(),
        deliverables: (m['deliverables'] is List)
            ? (m['deliverables'] as List).map((e) => e.toString()).toList()
            : const [],
        image: (m['image'] ?? '').toString(),
        active: m['active'] != false,
        sortOrder: (m['sort_order'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toDbMap() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category,
        'description': description,
        'deliverables': deliverables,
        'image': image,
        'active': active,
        'sort_order': sortOrder,
      };
}
