import 'dart:convert';
import 'package:flutter/services.dart';
import '../domain/ambience.dart';
import 'ambience_model.dart';

abstract class AmbienceRepository {
  Future<List<Ambience>> getAmbiences();
}

class LocalAmbienceRepository implements AmbienceRepository {
  @override
  Future<List<Ambience>> getAmbiences() async {
    final String response = await rootBundle.loadString('assets/data/ambience_data.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => AmbienceModel.fromJson(json).toEntity()).toList();
  }
}
