import 'package:hive/hive.dart';

part 'journal_entry.g.dart';

@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String ambienceTitle;
  
  @HiveField(2)
  final DateTime timestamp;
  
  @HiveField(3)
  final String mood;
  
  @HiveField(4)
  final String content;

  JournalEntry({
    required this.id,
    required this.ambienceTitle,
    required this.timestamp,
    required this.mood,
    required this.content,
  });
}
