import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../domain/ambience.dart';
import '../domain/journal_entry.dart';
import '../data/journal_repository.dart';

class PostSessionReflectionScreen extends ConsumerStatefulWidget {
  final Ambience ambience;

  const PostSessionReflectionScreen({super.key, required this.ambience});

  @override
  ConsumerState<PostSessionReflectionScreen> createState() => _PostSessionReflectionScreenState();
}

class _PostSessionReflectionScreenState extends ConsumerState<PostSessionReflectionScreen> {
  final TextEditingController _controller = TextEditingController();
  String _selectedMood = 'Calm';
  final List<String> _moods = ['Calm', 'Grounded', 'Energized', 'Sleepy'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveReflection() async {
    final box = Hive.box<JournalEntry>('reflections');
    final repository = HiveJournalRepository(box);
    
    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      ambienceTitle: widget.ambience.title,
      timestamp: DateTime.now(),
      mood: _selectedMood,
      content: _controller.text,
    );

    await repository.saveEntry(entry);
    if (mounted) {
      Navigator.popUntil(context, (route) => route.isFirst);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reflection saved')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'What is gently present with you right now?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text('How are you feeling?', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: _moods.map((mood) => ChoiceChip(
                label: Text(mood),
                selected: _selectedMood == mood,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedMood = mood);
                },
              )).toList(),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _controller,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Share your thoughts...',
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _saveReflection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Save Reflection', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: const Center(child: Text('Skip for now', style: TextStyle(color: Colors.white60))),
            ),
          ],
        ),
      ),
    );
  }
}
