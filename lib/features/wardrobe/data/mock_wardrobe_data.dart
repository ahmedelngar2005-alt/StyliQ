/// Mock data for My Wardrobe Main (Figma node 2-7196).
/// Real wardrobe storage/sync arrives with the team backend.
class WardrobePiece {
  const WardrobePiece({
    required this.image,
    required this.colorLabel,
    required this.category,
    required this.name,
    required this.trait,
    required this.outfits,
  });
  final String image;
  final String colorLabel;
  final String category;
  final String name;
  final String trait;
  final int outfits;
}

class MockWardrobeRepository {
  const MockWardrobeRepository();

  String get capsule => 'AUTUMN/WINTER CAPSULE';
  String get cataloged => '92% Cataloged';
  int get archived => 148;
  Map<String, int> get stats =>
      const {'Tops': 42, 'Bottoms': 31, 'Shoes': 24, 'Accs': 51};
  List<(String, int)> get filters =>
      const [('All', 148), ('Tops', 42), ('Bottoms', 31), ('Dresses', 18)];
  List<WardrobePiece> get pieces => const [
        WardrobePiece(
          image: 'assets/images/wardrobe_coat.jpg',
          colorLabel: 'Olive Green',
          category: 'OUTERWEAR',
          name: 'Olive Utility Jacket',
          trait: 'Cotton Twill',
          outfits: 3,
        ),
        WardrobePiece(
          image: 'assets/images/wardrobe_blouse.jpg',
          colorLabel: 'Ivory White',
          category: 'TOPS',
          name: 'Ivory Cotton Tee',
          trait: 'Organic Cotton',
          outfits: 6,
        ),
        WardrobePiece(
          image: 'assets/images/wardrobe_pants.jpg',
          colorLabel: 'Navy Blue',
          category: 'TOPS',
          name: 'Navy Tailored Blazer',
          trait: 'Structured Fit',
          outfits: 5,
        ),
        WardrobePiece(
          image: 'assets/images/wardrobe_bag.jpg',
          colorLabel: 'Cherry Red',
          category: 'BAGS',
          name: 'Cherry Red Handbag',
          trait: 'Smooth Leather',
          outfits: 8,
        ),
      ];
  String get inspiration => 'Pair the Olive Utility Jacket with the Ivory Cotton Tee';
}
