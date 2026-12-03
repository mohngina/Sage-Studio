import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sage_studio/core/routing/app_router.dart';
import 'package:sage_studio/core/services/auth_service.dart';
import 'package:sage_studio/core/services/site_cms_service.dart';
import 'package:sage_studio/models/gallery_model.dart';
import 'package:sage_studio/models/product_model.dart';
import 'package:sage_studio/models/service_model.dart';

void main() {
  test('SiteContentState.mergeFromRows merges announcements and hero overrides', () {
    final merged = const SiteContentState().mergeFromRows([
      {
        'key': 'announcements',
        'value': {
          'banner_enabled': true,
          'banner_text': '20% OFF BOSIBORI COLLECTION',
          'banner_cta_label': 'SHOP NOW',
          'banner_cta_route': '/shop',
          'ticker_items': ['OFFER 1', 'OFFER 2'],
        },
      },
      {
        'key': 'home_hero',
        'value': {
          'studio_tagline': 'CRAFTED FOR LIVING.',
          'featured_product_ids': ['ss-bos-002'],
        },
      },
    ]);

    expect(merged.announcementBannerEnabled, isTrue);
    expect(merged.announcementBannerText, '20% OFF BOSIBORI COLLECTION');
    expect(merged.announcementBannerCtaLabel, 'SHOP NOW');
    expect(merged.newsTickerItems, ['OFFER 1', 'OFFER 2']);
    expect(merged.studioTagline, 'CRAFTED FOR LIVING.');
    expect(merged.featuredProductIds, ['ss-bos-002']);
  });

  test('Product, GalleryItem, and StudioService round-trip via toDbMap/fromMap', () {
    const product = Product(
      id: 'ss-test-001',
      code: 'SS-TEST-001',
      title: 'Test Chair',
      subtitle: '1 seater',
      priceKsh: 45000,
      mainImage: 'https://example.com/chair.jpg',
      hoverImage: 'https://example.com/chair2.jpg',
      category: 'DINING & SEATING',
      clan: 'The Zola Clan',
      makers: ['Moses'],
      materials: ['Oak'],
      isNew: true,
      active: false,
    );
    final decodedProduct = Product.fromMap(product.toDbMap());
    expect(decodedProduct.id, 'ss-test-001');
    expect(decodedProduct.priceKsh, 45000);
    expect(decodedProduct.active, isFalse);
    expect(decodedProduct.isNew, isTrue);
    expect(decodedProduct.makers, ['Moses']);

    const gallery = GalleryItem(
      id: 'g-test',
      title: 'Test Study',
      category: 'STUDY',
      image: 'https://example.com/g.jpg',
      description: 'Desc',
      year: '2026',
      accentColour: Color(0xFF690400),
      featured: true,
      storyDetails: 'Details',
      active: true,
    );
    final decodedGallery = GalleryItem.fromMap(gallery.toDbMap());
    expect(decodedGallery.id, 'g-test');
    expect(decodedGallery.featured, isTrue);

    const service = StudioService(
      id: 's-test',
      title: 'Bespoke',
      subtitle: 'Custom',
      category: 'DESIGN',
      description: 'Desc',
      deliverables: ['3D Render'],
      image: 'https://example.com/s.jpg',
    );
    final decodedService = StudioService.fromMap(service.toDbMap());
    expect(decodedService.id, 's-test');
    expect(decodedService.deliverables, ['3D Render']);
  });

  testWidgets('/admin route renders Admin Portal Sign In gate with default admin email', (tester) async {
    String? navigatedTo;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppRouter.buildPage('/admin', (route) => navigatedTo = route),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Admin Portal Sign In'), findsOneWidget);
    expect(find.textContaining(AuthService.defaultAdminEmail), findsOneWidget);

    await tester.tap(find.text('SIGN IN AS ADMIN'));
    await tester.pump();
    expect(navigatedTo, contains('/sign-in'));
    expect(navigatedTo, contains('sagestudio.ke%40gmail.com'));
  });
}
