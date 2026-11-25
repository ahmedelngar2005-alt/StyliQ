/// Mock data for the Home screen (Figma node 30-1023).
/// The team replaces this with the real wardrobe/styling backend later.
class OutfitPiece {
  const OutfitPiece(this.name, this.detail);
  final String name;
  final String detail;
}

class StudioTile {
  const StudioTile(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

class CuratedLook {
  const CuratedLook(this.image, this.matchPct, this.tag, this.title, this.detail);
  final String image;
  final int matchPct;
  final String tag;
  final String title;
  final String detail;
}

class ScheduledEnsemble {
  const ScheduledEnsemble(this.weekday, this.day, this.title, this.detail);
  final String weekday;
  final String day;
  final String title;
  final String detail;
}

class MockHomeRepository {
  const MockHomeRepository();

  String get greeting => 'Good Morning, Alex';
  String get weatherLine => '18°C Mild Autumn Breeze • Capsule Synced';
  String get styleTag => 'Minimal Classic';
  String get pickChip => "TODAY'S PICK";
  String get pickOccasion => 'Executive & Gallery Lunch';
  String get pickTitle => 'The Cream Crochet Poncho Look';
  List<String> get palette => const ['Ivory', 'Cream', 'Sand'];
  List<OutfitPiece> get pieces => const [
        OutfitPiece('Crochet Knit Poncho', 'Ivory Fringe Hem'),
        OutfitPiece('Ribbed Base Tee', 'Soft White'),
        OutfitPiece('Straight-Leg Denim', 'Light Wash'),
        OutfitPiece('Suede Ankle Boots', 'Warm Sand'),
      ];
  List<StudioTile> get studioTiles => const [
        StudioTile('My Wardrobe', '148 garments indexed'),
        StudioTile('AI Stylist', 'Occasion formulas'),
        StudioTile('Add Piece', 'AI tag & fabric scan'),
        StudioTile('Planner', 'Weekly schedules'),
      ];
  List<CuratedLook> get curated => const [
        CuratedLook('assets/images/auth_curation.jpg', 97, 'STREET UTILITY',
            'Olive Field Jacket & Denim', 'Cotton twill, ribbed beanie, grey denim'),
        CuratedLook('assets/images/guest_beige.jpg', 95, 'BOLD MONOCHROME',
            'Marigold Fleece Tracksuit', 'Sunshine fleece, white ankle boots'),
      ];
  List<ScheduledEnsemble> get ensembles => const [
        ScheduledEnsemble('WED', '16', 'Private Gallery Opening',
            'Silk Drape Tuxedo • Velvet Flats'),
        ScheduledEnsemble('THU', '17', 'Casual Atelier Studio',
            'Oversized Knit • Japanese Selvedge Denim'),
      ];
  String get proTipTitle => "Stylist's Pro Tip";
  String get proTipBody =>
      'The mild 18°C forecast makes today perfect for layering without bulk. '
      'Drape the crochet poncho over your shoulders during the afternoon gallery '
      'walk for natural editorial movement.';
}
