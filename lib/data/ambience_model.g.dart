// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AmbienceModel _$AmbienceModelFromJson(Map<String, dynamic> json) =>
    AmbienceModel(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      duration: (json['duration'] as num).toInt(),
      imageUrl: json['imageUrl'] as String,
      description: json['description'] as String,
      sensoryChips: (json['sensoryChips'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      audioUrl: json['audioUrl'] as String,
    );

Map<String, dynamic> _$AmbienceModelToJson(AmbienceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'tag': instance.tag,
      'duration': instance.duration,
      'imageUrl': instance.imageUrl,
      'description': instance.description,
      'sensoryChips': instance.sensoryChips,
      'audioUrl': instance.audioUrl,
    };
