import 'package:flutter/material.dart';
import 'package:labexam2/domain/entities/note.dart';

class NoteSearchDelegate extends SearchDelegate<Note?> {
  final List<Note> notes;

  NoteSearchDelegate({required this.notes});

  @override
  String get searchFieldLabel => 'Search notes';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  List<Note> _filterNotes() {
    if (query.isEmpty) return notes;
    final lower = query.toLowerCase();
    return notes.where((note) {
      return note.title.toLowerCase().contains(lower) ||
          note.content.toLowerCase().contains(lower);
    }).toList();
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = _filterNotes();
    if (results.isEmpty) {
      return const Center(child: Text('No results found.'));
    }
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final note = results[index];
        return ListTile(
          title: Text(note.title),
          subtitle: Text(
            note.content,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => close(context, note),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = _filterNotes();
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final note = suggestions[index];
        return ListTile(
          title: Text(note.title),
          subtitle: Text(
            note.content,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () {
            query = note.title;
            showResults(context);
          },
        );
      },
    );
  }
}
