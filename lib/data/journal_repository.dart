import 'package:hive_flutter/hive_flutter.dart';
import '../domain/journal_entry.dart';

abstract class JournalRepository {
  Future<void> saveEntry(JournalEntry entry);
  List<JournalEntry> getEntries();
}

class HiveJournalRepository implements JournalRepository {
  final Box<JournalEntry> _box;

  HiveJournalRepository(this._box);

  @override
  Future<void> saveEntry(JournalEntry entry) async {
    await _box.add(entry);
  }

  @override
  List<JournalEntry> getEntries() {
    return _box.values.toList().reversed.toList();
  }
}
