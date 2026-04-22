enum AmbienceTag { focus, calm, sleep, reset }

class Ambience {
  final String id;
  final String title;
  final AmbienceTag tag;
  final int duration;
  final String imageUrl;
  final String description;
  final List<String> sensoryChips;
  final String audioUrl;

  Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.duration,
    required this.imageUrl,
    required this.description,
    required this.sensoryChips,
    required this.audioUrl,
  });
}
