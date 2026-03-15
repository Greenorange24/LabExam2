import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:labexam2/domain/entities/note.dart';

class NoteListItem extends StatelessWidget {
  final Note note;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  const NoteListItem({
    super.key,
    required this.note,
    this.onTap,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: note.imagePath != null && !kIsWeb
            ? Hero(
                tag: 'note-image-${note.id}',
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Image.file(
                    File(note.imagePath!),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported);
                    },
                  ),
                ),
              )
            : null,
        title: Text(note.title),
        subtitle: Text(
          note.content.length > 100
              ? '${note.content.substring(0, 100)}...'
              : note.content,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                note.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: note.isFavorite ? Colors.red : null,
              ),
              onPressed: onFavoriteToggle,
            ),
            Text(
              '${note.createdAt.day}/${note.createdAt.month}/${note.createdAt.year}',
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
