// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter();

  @override
  final Map<String, PageFactory> pagesMap = {
    AddEditNoteRoute.name: (routeData) {
      final args = routeData.argsAs<AddEditNoteRouteArgs>(
          orElse: () => const AddEditNoteRouteArgs());
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: AddEditNotePage(
          key: args.key,
          note: args.note,
        ),
      );
    },
    NoteDetailRoute.name: (routeData) {
      final args = routeData.argsAs<NoteDetailRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: NoteDetailPage(
          key: args.key,
          note: args.note,
        ),
      );
    },
    NoteListRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const NoteListPage(),
      );
    },
  };
}

/// generated route for
/// [AddEditNotePage]
class AddEditNoteRoute extends PageRouteInfo<AddEditNoteRouteArgs> {
  AddEditNoteRoute({
    Key? key,
    Note? note,
    List<PageRouteInfo>? children,
  }) : super(
          AddEditNoteRoute.name,
          args: AddEditNoteRouteArgs(
            key: key,
            note: note,
          ),
          initialChildren: children,
        );

  static const String name = 'AddEditNoteRoute';

  static const PageInfo<AddEditNoteRouteArgs> page =
      PageInfo<AddEditNoteRouteArgs>(name);
}

class AddEditNoteRouteArgs {
  const AddEditNoteRouteArgs({
    this.key,
    this.note,
  });

  final Key? key;

  final Note? note;

  @override
  String toString() {
    return 'AddEditNoteRouteArgs{key: $key, note: $note}';
  }
}

/// generated route for
/// [NoteDetailPage]
class NoteDetailRoute extends PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    Key? key,
    required Note note,
    List<PageRouteInfo>? children,
  }) : super(
          NoteDetailRoute.name,
          args: NoteDetailRouteArgs(
            key: key,
            note: note,
          ),
          initialChildren: children,
        );

  static const String name = 'NoteDetailRoute';

  static const PageInfo<NoteDetailRouteArgs> page =
      PageInfo<NoteDetailRouteArgs>(name);
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({
    this.key,
    required this.note,
  });

  final Key? key;

  final Note note;

  @override
  String toString() {
    return 'NoteDetailRouteArgs{key: $key, note: $note}';
  }
}

/// generated route for
/// [NoteListPage]
class NoteListRoute extends PageRouteInfo<void> {
  const NoteListRoute({List<PageRouteInfo>? children})
      : super(
          NoteListRoute.name,
          initialChildren: children,
        );

  static const String name = 'NoteListRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}
