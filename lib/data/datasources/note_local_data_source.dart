import 'package:flutter/foundation.dart';
import 'package:labexam2/data/models/note_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

abstract class NoteLocalDataSource {
  Future<List<NoteModel>> getNotes();
  Future<NoteModel> getNote(int id);
  Future<NoteModel> insertNote(NoteModel note);
  Future<NoteModel> updateNote(NoteModel note);
  Future<void> deleteNote(int id);
  Future<List<NoteModel>> searchNotes(String query);
  Future<NoteModel> toggleFavorite(int id);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  static Database? _database;
  static final List<NoteModel> _webNotes = []; // For web fallback

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Database not supported on web');
    }
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'notes.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        summary TEXT,
        imagePath TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        isFavorite INTEGER DEFAULT 0
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE notes ADD COLUMN isFavorite INTEGER DEFAULT 0',
      );
    }
  }

  @override
  Future<List<NoteModel>> getNotes() async {
    if (kIsWeb) {
      return _webNotes;
    }
    final db = await database;
    final maps = await db.query('notes', orderBy: 'createdAt DESC');
    return maps.map((map) => NoteModel.fromJson(map)).toList();
  }

  @override
  Future<NoteModel> getNote(int id) async {
    if (kIsWeb) {
      return _webNotes.firstWhere(
        (note) => note.id == id,
        orElse: () => throw Exception('Note not found'),
      );
    }
    final db = await database;
    final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return NoteModel.fromJson(maps.first);
    } else {
      throw Exception('Note not found');
    }
  }

  @override
  Future<NoteModel> insertNote(NoteModel note) async {
    if (kIsWeb) {
      final newId = _webNotes.isEmpty ? 1 : _webNotes.last.id! + 1;
      final newNote = NoteModel(
        id: newId,
        title: note.title,
        content: note.content,
        summary: note.summary,
        imagePath: note.imagePath,
        createdAt: note.createdAt,
        updatedAt: note.updatedAt,
        isFavorite: note.isFavorite,
      );
      _webNotes.add(newNote);
      return newNote;
    }
    final db = await database;
    final id = await db.insert('notes', note.toJson());
    return NoteModel(
      id: id,
      title: note.title,
      content: note.content,
      summary: note.summary,
      imagePath: note.imagePath,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
      isFavorite: note.isFavorite,
    );
  }

  @override
  Future<NoteModel> updateNote(NoteModel note) async {
    if (kIsWeb) {
      final index = _webNotes.indexWhere((n) => n.id == note.id);
      if (index != -1) {
        _webNotes[index] = note;
        return note;
      }
      throw Exception('Note not found');
    }
    final db = await database;
    await db.update(
      'notes',
      note.toJson(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
    return note;
  }

  @override
  Future<void> deleteNote(int id) async {
    if (kIsWeb) {
      _webNotes.removeWhere((note) => note.id == id);
      return;
    }
    final db = await database;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<NoteModel>> searchNotes(String query) async {
    if (kIsWeb) {
      return _webNotes
          .where(
            (note) =>
                note.title.toLowerCase().contains(query.toLowerCase()) ||
                note.content.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    final db = await database;
    final maps = await db.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => NoteModel.fromJson(map)).toList();
  }

  @override
  Future<NoteModel> toggleFavorite(int id) async {
    if (kIsWeb) {
      final index = _webNotes.indexWhere((note) => note.id == id);
      if (index != -1) {
        final note = _webNotes[index];
        final updatedNote = NoteModel(
          id: note.id,
          title: note.title,
          content: note.content,
          summary: note.summary,
          imagePath: note.imagePath,
          createdAt: note.createdAt,
          updatedAt: note.updatedAt,
          isFavorite: !note.isFavorite,
        );
        _webNotes[index] = updatedNote;
        return updatedNote;
      }
      throw Exception('Note not found');
    }
    final db = await database;
    // First get the current note
    final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      final currentNote = NoteModel.fromJson(maps.first);
      final newFavoriteValue = currentNote.isFavorite ? 0 : 1;

      await db.update(
        'notes',
        {
          'isFavorite': newFavoriteValue,
          'updatedAt': DateTime.now().toIso8601String(),
        },
        where: 'id = ?',
        whereArgs: [id],
      );

      return NoteModel(
        id: currentNote.id,
        title: currentNote.title,
        content: currentNote.content,
        summary: currentNote.summary,
        imagePath: currentNote.imagePath,
        createdAt: currentNote.createdAt,
        updatedAt: DateTime.now(),
        isFavorite: !currentNote.isFavorite,
      );
    } else {
      throw Exception('Note not found');
    }
  }
}
