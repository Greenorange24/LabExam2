import 'package:equatable/equatable.dart';

class Note extends Equatable {
  final int? id;
  final String title;
  final String content;
  final String? summary;
  final String? imagePath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isFavorite;

  const Note({
    this.id,
    required this.title,
    required this.content,
    this.summary,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    content,
    summary,
    imagePath,
    createdAt,
    updatedAt,
    isFavorite,
  ];

  Note copyWith({
    int? id,
    String? title,
    String? content,
    String? summary,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      summary: summary ?? this.summary,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
