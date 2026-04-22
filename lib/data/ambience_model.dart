import 'package:json_annotation/json_annotation.dart';
import '../domain/ambience.dart';

part 'ambience_model.g.dart';

@JsonSerializable()
class AmbienceModel {
  final String id;
  final String title;
  final String tag;
  final int duration;
  final String imageUrl;
  final String description;
  final List<String> sensoryChips;
  final String audioUrl;

  AmbienceModel({
    required this.id,
    required this.title,
    required this.tag,
    required this.duration,
    required this.imageUrl,
    required this.description,
    required this.sensoryChips,
    required this.audioUrl,
  });

  factory AmbienceModel.fromJson(Map<String, dynamic> json) => _$AmbienceModelFromJson(json);
  Map<String, dynamic> toJson() => _$AmbienceModelToJson(this);

  Ambience toEntity() {
    return Ambience(
      id: id,
      title: title,
      tag: _parseTag(tag),
      duration: duration,
      imageUrl: imageUrl,
      description: description,
      sensoryChips: sensoryChips,
      audioUrl: audioUrl,
    );
  }

  static AmbienceTag _parseTag(String tag) {
    switch (tag.toLowerCase()) {
      case 'focus':
        return AmbienceTag.focus;
      case 'calm':
        return AmbienceTag.calm;
      case 'sleep':
        return AmbienceTag.sleep;
      case 'reset':
        return AmbienceTag.reset;
      default:
        return AmbienceTag.calm;
    }
  }
}
