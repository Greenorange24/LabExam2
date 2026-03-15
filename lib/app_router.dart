import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/presentation/pages/note_list_page.dart';
import 'package:labexam2/presentation/pages/note_detail_page.dart';
import 'package:labexam2/presentation/pages/add_edit_note_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: NoteListRoute.page, initial: true),
    AutoRoute(page: NoteDetailRoute.page),
    AutoRoute(page: AddEditNoteRoute.page),
  ];
}
