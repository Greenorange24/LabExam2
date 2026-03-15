import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labexam2/app_router.dart';
import 'package:labexam2/presentation/blocs/note_bloc.dart';
import 'package:labexam2/presentation/blocs/note_event.dart';
import 'package:labexam2/presentation/blocs/note_state.dart';
import 'package:labexam2/presentation/widgets/note_list_item.dart';
import 'package:labexam2/presentation/widgets/note_search_delegate.dart';

@RoutePage()
class NoteListPage extends StatelessWidget {
  const NoteListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Vision Journal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              // Show search UI using current note list if available
              final state = context.read<NoteBloc>().state;
              if (state is NotesLoaded) {
                await showSearch(
                  context: context,
                  delegate: NoteSearchDelegate(notes: state.notes),
                );
              }
            },
          ),
        ],
      ),
      body: BlocBuilder<NoteBloc, NoteState>(
        builder: (context, state) {
          if (state is NoteLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotesLoaded) {
            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                final note = state.notes[index];
                return NoteListItem(
                  note: note,
                  onTap: () {
                    context.router.push(NoteDetailRoute(note: note));
                  },
                  onFavoriteToggle: () {
                    context.read<NoteBloc>().add(ToggleFavoriteEvent(note.id!));
                  },
                );
              },
            );
          } else if (state is NoteError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('No notes yet'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.router.push(AddEditNoteRoute());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
