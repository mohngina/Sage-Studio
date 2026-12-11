import 'package:flutter/material.dart';
import '../models/gallery_model.dart';

class GalleryData {
  static const List<GalleryItem> items = [
    GalleryItem(
      id: 'bronze-effect',
      title: 'BRONZE EFFECT PROJECT',
      category: 'RESIDENTIAL INTERIOR DESIGN',
      image: 'assets/images/projects/bronze_effect_cover.jpg',
      description:
          'A warm, character-rich residential apartment transformation on Ngong Road featuring a custom geometric terracotta accent wall, handcrafted timber furniture, and layered interior styling.',
      year: '2025',
      accentColour: Color(0xFF690400),
      surfaceColorHex: '#E6E3E2',
      featured: true,
      location: 'Ngong Road, Nairobi, Kenya',
      projectType: 'Residential Interior Design',
      scale: 'Residential Apartment',
      highlights: [
        'Interior Styling',
        'Furniture Design & Production',
        'Design Consultation',
        'Mood Board & Space Planning',
        'Accessories',
        'Custom Window Treatment',
      ],
      galleryImages: [
        'assets/images/projects/bronze_effect_cover.jpg',
        'assets/images/projects/bronze_effect_living_2.jpg',
        'assets/images/projects/bronze_effect_detail_wall.jpg',
        'assets/images/projects/bronze_effect_detail_console.jpg',
        'assets/images/projects/bronze_effect_detail_lamp.jpg',
        'assets/images/projects/bronze_effect_detail_succulent.jpg',
        'assets/images/projects/bronze_effect_detail_curtain.jpg',
        'assets/images/projects/bronze_effect_before_1.jpg',
        'assets/images/projects/bronze_effect_before_2.jpg',
      ],
      storyDetails:
          'Located along Ngong Road, Nairobi, the Bronze Effect Project reimagines a residential apartment through bold geometric wall panelling in burnt terracotta, custom charred-timber TV console and coffee table pieces, tactile upholstery, botanical accents, and tailored window treatments.',
      sortOrder: 0,
    ),
    GalleryItem(
      id: 'the-white-oak',
      title: 'THE WHITE OAK PROJECT',
      category: 'BESPOKE FURNITURE & STYLING',
      image: 'assets/images/projects/white_oak_cover.jpg',
      description:
          'A curated seating and styling commission pairing tailored striped and velvet barrel accent chairs with solid-wood side tables and artisanal brass accents.',
      year: '2025',
      accentColour: Color(0xFF725D24),
      surfaceColorHex: '#CFD9A3',
      featured: true,
      location: 'Nairobi, Kenya',
      projectType: 'Bespoke Furniture & Interior Styling',
      scale: 'Custom Accent Seating & Side Tables',
      highlights: [
        'Striped Upholstered Accent Chairs',
        'Charcoal & Emerald Velvet Barrel Chairs',
        'Solid Wood & Black-Leg Side Tables',
        'Embossed Brass Trays & Styling',
        'Coordinated Cushions & Wall Art',
      ],
      galleryImages: [
        'assets/images/projects/white_oak_cover.jpg',
        'assets/images/projects/white_oak_striped_pair.jpg',
        'assets/images/projects/white_oak_barrel_charcoal.jpg',
        'assets/images/projects/white_oak_cushions_pair.jpg',
        'assets/images/projects/white_oak_emerald_pair.jpg',
      ],
      storyDetails:
          'The White Oak Project showcases Sage Studio’s custom upholstery and timber craftsmanship—combining architectural striped accent chairs on turned oak legs, plush charcoal and deep emerald velvet barrel chairs, and sculptural round side tables styled with embossed brass trays and monochrome artwork.',
      sortOrder: 1,
    ),
    GalleryItem(
      id: 'the-silver',
      title: 'THE SILVER PROJECT',
      category: 'APARTMENT FURNISHING',
      image: 'assets/images/projects/silver_cover.jpg',
      description:
          'Full-scale apartment furnishing across 50 residential units in Westlands, Nairobi—delivering cohesive living, dining, and bedroom suites.',
      year: '2025',
      accentColour: Color(0xFFCC5600),
      surfaceColorHex: '#E6E3E2',
      featured: true,
      location: 'Westlands, Nairobi, Kenya',
      projectType: 'Apartment Furnishing',
      scale: '50 Apartment Units',
      highlights: [
        'Sofas',
        'Accent Chairs',
        'Bedroom Chairs',
        'Beds',
        'Console Tables',
        'Decor Accessories',
      ],
      galleryImages: [
        'assets/images/projects/silver_cover.jpg',
        'assets/images/projects/silver_living_dining.jpg',
        'assets/images/projects/silver_bedroom_chairs.jpg',
        'assets/images/projects/silver_sectional.jpg',
        'assets/images/projects/silver_accent_chair.jpg',
      ],
      storyDetails:
          'Spanning 50 apartment units in Westlands, Nairobi, The Silver Project pairs neutral L-shaped sectional sofas and organic timber nested coffee tables with deep teal and charcoal accent chairs, bedroom seating, beds, console tables, and curated Kenyan-inspired cushions and botanical wall art.',
      sortOrder: 2,
    ),
  ];
}
