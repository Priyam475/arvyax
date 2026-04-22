import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/ambience_repository.dart';
import '../domain/ambience.dart';

final ambienceRepositoryProvider = Provider<AmbienceRepository>((ref) {
  return LocalAmbienceRepository();
});

final ambiencesProvider = AsyncNotifierProvider<AmbiencesNotifier, List<Ambience>>(() {
  return AmbiencesNotifier();
});

class AmbiencesNotifier extends AsyncNotifier<List<Ambience>> {
  @override
  Future<List<Ambience>> build() async {
    return ref.watch(ambienceRepositoryProvider).getAmbiences();
  }
}

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedTagProvider = StateProvider<AmbienceTag?>((ref) => null);

final filteredAmbiencesProvider = Provider<AsyncValue<List<Ambience>>>((ref) {
  final ambiencesAsync = ref.watch(ambiencesProvider);
  final searchQuery = ref.watch(searchQueryProvider).toLowerCase();
  final selectedTag = ref.watch(selectedTagProvider);

  return ambiencesAsync.whenData((ambiences) {
    return ambiences.where((ambience) {
      final matchesSearch = ambience.title.toLowerCase().contains(searchQuery);
      final matchesTag = selectedTag == null || ambience.tag == selectedTag;
      return matchesSearch && matchesTag;
    }).toList();
  });
});
