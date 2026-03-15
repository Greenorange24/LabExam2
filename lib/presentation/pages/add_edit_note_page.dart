import 'dart:io' as io show File, Directory;
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/usecases/recognize_text.dart';
import 'package:labexam2/domain/usecases/summarize_text.dart';
import 'package:labexam2/injection_container.dart';
import 'package:labexam2/presentation/blocs/note_bloc.dart';
import 'package:labexam2/presentation/blocs/note_event.dart';
import 'package:labexam2/presentation/blocs/note_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

@RoutePage()
class AddEditNotePage extends StatefulWidget {
  final Note? note;

  const AddEditNotePage({super.key, this.note});

  @override
  State<AddEditNotePage> createState() => _AddEditNotePageState();
}

class _AddEditNotePageState extends State<AddEditNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  String? _imageFile;
  bool _isLoading = false;

  late final RecognizeText _recognizeText;
  late final SummarizeText _summarizeText;

  @override
  void initState() {
    super.initState();
    _recognizeText = sl<RecognizeText>();
    _summarizeText = sl<SummarizeText>();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      // Load image if exists
      if (widget.note!.imagePath != null && !kIsWeb) {
        _imageFile = widget.note!.imagePath!;
      }
    }
  }

  Future<String?> _saveImageToAppDirectory(String imagePath) async {
    try {
      if (kIsWeb) return imagePath; // Return blob URL directly for web

      final directory = await getApplicationDocumentsDirectory();
      final fileName = path.basename(imagePath);
      final savedImagePath = path.join(directory.path, 'images', fileName);

      // Create images directory if it doesn't exist
      final imagesDir = io.Directory(path.dirname(savedImagePath));
      if (!await imagesDir.exists()) {
        await imagesDir.create(recursive: true);
      }

      // Copy the image file
      final imageFile = io.File(imagePath);
      await imageFile.copy(savedImagePath);

      return savedImagePath;
    } catch (e) {
      debugPrint('Error saving image: $e');
      return null;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final savedImagePath = await _saveImageToAppDirectory(pickedFile.path);
      setState(() {
        _imageFile = savedImagePath;
      });
      if (!kIsWeb) {
        // Only check Windows on non-web platforms
        await _recognizeTextFromImage(
          kIsWeb ? pickedFile.path : savedImagePath ?? '',
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Text recognition not available on Windows'),
          ),
        );
      }
    }
  }

  Future<void> _takePhoto() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      final savedImagePath = await _saveImageToAppDirectory(pickedFile.path);
      setState(() {
        _imageFile = savedImagePath;
      });
      if (!kIsWeb && savedImagePath != null) {
        await _recognizeTextFromImage(savedImagePath);
      } else {
        final message = kIsWeb
            ? 'Text recognition not available on web'
            : 'Failed to save image';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    }
  }

  Future<void> _recognizeTextFromImage(String path) async {
    setState(() => _isLoading = true);
    final result = await _recognizeText(RecognizeTextParams(path));
    if (!mounted) return;

    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to recognize text: ${failure.message}'),
          ),
        );
      },
      (text) {
        _contentController.text = text;
      },
    );
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _summarizeWithAI() async {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter content to summarize')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final result = await _summarizeText(
      SummarizeTextParams(_contentController.text),
    );
    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to summarize: ${failure.message}')),
        );
      },
      (summary) {
        // TODO: Save summary to note or show in UI
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Summary: $summary')));
      },
    );
    setState(() => _isLoading = false);
  }

  void _saveNote() {
    if (_formKey.currentState!.validate()) {
      final note = Note(
        id: widget.note?.id,
        title: _titleController.text,
        content: _contentController.text,
        imagePath: _imageFile,
        createdAt: widget.note?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final bloc = context.read<NoteBloc>();
      if (widget.note == null) {
        bloc.add(AddNoteEvent(note));
      } else {
        bloc.add(UpdateNoteEvent(note));
      }

      // TODO: Navigate back
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Add Note' : 'Edit Note'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveNote),
        ],
      ),
      body: BlocListener<NoteBloc, NoteState>(
        listener: (context, state) {
          if (state is NoteAdded || state is NoteUpdated) {
            context.router.maybePop();
          } else if (state is NoteError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Pick Image'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: kIsWeb ? null : _takePhoto,
                        icon: const Icon(Icons.camera),
                        label: Text(
                          kIsWeb ? 'Camera (Mobile Only)' : 'Take Photo',
                        ),
                      ),
                    ),
                  ],
                ),
                if (_imageFile != null) ...[
                  const SizedBox(height: 16),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: kIsWeb
                            ? NetworkImage(_imageFile!)
                            : FileImage(io.File(_imageFile!)),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) {
                          // Handle image loading error
                        },
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                TextFormField(
                  controller: _contentController,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 10,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter content';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _isLoading ? null : _summarizeWithAI,
                  child: Text(
                    _isLoading ? 'Summarizing...' : 'Summarize with AI',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
