import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:labexam2/data/datasources/ai_summary_data_source.dart';
import 'package:labexam2/data/datasources/note_local_data_source.dart';
import 'package:labexam2/data/datasources/text_recognition_data_source.dart';
import 'package:labexam2/data/repositories/ai_summary_repository_impl.dart';
import 'package:labexam2/data/repositories/note_repository_impl.dart';
import 'package:labexam2/data/repositories/text_recognition_repository_impl.dart';
import 'package:labexam2/domain/repositories/ai_summary_repository.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/repositories/text_recognition_repository.dart';
import 'package:labexam2/domain/usecases/add_note.dart';
import 'package:labexam2/domain/usecases/delete_note.dart';
import 'package:labexam2/domain/usecases/get_notes.dart';
import 'package:labexam2/domain/usecases/recognize_text.dart';
import 'package:labexam2/domain/usecases/search_notes.dart';
import 'package:labexam2/domain/usecases/summarize_text.dart';
import 'package:labexam2/domain/usecases/chat_with_ai.dart';
import 'package:labexam2/domain/usecases/toggle_favorite.dart';
import 'package:labexam2/domain/usecases/update_note.dart';
import 'package:labexam2/presentation/blocs/note_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Data sources
  sl.registerLazySingleton<NoteLocalDataSource>(
    () => NoteLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<TextRecognitionDataSource>(
    () => TextRecognitionDataSourceImpl(),
  );
  sl.registerLazySingleton<AiSummaryDataSource>(
    () => AiSummaryDataSourceImpl(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<TextRecognitionRepository>(
    () => TextRecognitionRepositoryImpl(dataSource: sl()),
  );
  sl.registerLazySingleton<AiSummaryRepository>(
    () => AiSummaryRepositoryImpl(dataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNotes(sl()));
  sl.registerLazySingleton(() => AddNote(sl()));
  sl.registerLazySingleton(() => UpdateNote(sl()));
  sl.registerLazySingleton(() => DeleteNote(sl()));
  sl.registerLazySingleton(() => SearchNotes(sl()));
  sl.registerLazySingleton(() => RecognizeText(sl()));
  sl.registerLazySingleton(() => SummarizeText(sl()));
  sl.registerLazySingleton(() => ChatWithAI(sl()));
  sl.registerLazySingleton(() => ToggleFavorite(sl()));

  // External
  sl.registerLazySingleton(
    () => Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    ),
  );

  // Blocs
  sl.registerFactory(
    () => NoteBloc(
      getNotes: sl(),
      addNote: sl(),
      updateNote: sl(),
      deleteNote: sl(),
      searchNotes: sl(),
      toggleFavorite: sl(),
    ),
  );
}
