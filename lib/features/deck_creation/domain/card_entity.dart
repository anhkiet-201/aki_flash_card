class CardEntity {
  final String id;
  final String front;
  final String back;
  final String? imageUrl;
  final String? voiceUrl;
  final List<String> tags;

  CardEntity({
    required this.id,
    required this.front,
    required this.back,
    this.imageUrl,
    this.voiceUrl,
    this.tags = const [],
  });
}
