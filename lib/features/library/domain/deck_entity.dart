class Deck {
  final String id;
  final String title;
  final String description;
  final int cardCount;
  final double mastery; // 0.0 to 1.0
  final String? imageUrl;
  final String category;

  Deck({
    required this.id,
    required this.title,
    required this.description,
    required this.cardCount,
    this.mastery = 0.0,
    this.imageUrl,
    this.category = 'General',
  });
}
