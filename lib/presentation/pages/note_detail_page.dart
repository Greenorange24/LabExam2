import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labexam2/app_router.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/presentation/blocs/note_bloc.dart';
import 'package:labexam2/presentation/blocs/note_event.dart';

@RoutePage()
class NoteDetailPage extends StatelessWidget {
  final Note note;

  const NoteDetailPage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(note.title),
        actions: [
          IconButton(
            icon: Icon(
              note.isFavorite ? Icons.favorite : Icons.favorite_border,
            ),
            onPressed: () {
              context.read<NoteBloc>().add(ToggleFavoriteEvent(note.id!));
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              context.router.push(AddEditNoteRoute(note: note));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete Note'),
                  content: const Text(
                    'Are you sure you want to delete this note?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        context.read<NoteBloc>().add(DeleteNoteEvent(note.id!));
                        Navigator.of(context).pop();
                        context.router.maybePop();
                      },
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (note.imagePath != null && !kIsWeb)
              Hero(
                tag: 'note-image-${note.id}',
                child: Image.file(
                  File(note.imagePath!),
                  errorBuilder: (context, error, stackTrace) {
                    return const Text('Failed to load image');
                  },
                ),
              ),
            if (note.imagePath != null && kIsWeb)
              const Text('Image preview not available on web'),
            const SizedBox(height: 16),
            Text('Content:', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(note.content),
            if (note.summary != null) ...[
              const SizedBox(height: 16),
              Text(
                'AI Summary:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(note.summary!),
            ],
            const SizedBox(height: 16),
            Text(
              'Created: ${note.createdAt}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
