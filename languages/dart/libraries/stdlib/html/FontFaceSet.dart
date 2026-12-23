import 'dart:html';

/// Use `FontFaceSet` from `dart:html` as a class type.
class FontFaceSet extends EventTarget {

  /// Declared by `dart:html`. Use `FontFaceSet? add(FontFace arg);` on `FontFaceSet`.
  FontFaceSet? add(FontFace arg);

  /// Declared by `dart:html`. Use `bool check(String font, [ String? text ]);` on `FontFaceSet`.
  bool check(String font, [ String? text ]);

  /// Declared by `dart:html`. Use `void clear();` on `FontFaceSet`.
  void clear();

  /// Declared by `dart:html`. Use `bool delete(FontFace arg);` on `FontFaceSet`.
  bool delete(FontFace arg);

  /// Declared by `dart:html`. Use `void forEach(FontFaceSetForEachCallback callback, [ Object? thisArg ]);` on `FontFaceSet`.
  void forEach(FontFaceSetForEachCallback callback, [ Object? thisArg ]);

  /// Declared by `dart:html`. Use `bool has(FontFace arg);` on `FontFaceSet`.
  bool has(FontFace arg);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<FontFaceSetLoadEvent> loadingDoneEvent;` on `FontFaceSet`.
  static const EventStreamProvider<FontFaceSetLoadEvent> loadingDoneEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<FontFaceSetLoadEvent> loadingErrorEvent;` on `FontFaceSet`.
  static const EventStreamProvider<FontFaceSetLoadEvent> loadingErrorEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<FontFaceSetLoadEvent> loadingEvent;` on `FontFaceSet`.
  static const EventStreamProvider<FontFaceSetLoadEvent> loadingEvent;

  /// Declared by `dart:html`. Use `Stream<FontFaceSetLoadEvent> onLoading;` on `FontFaceSet`.
  Stream<FontFaceSetLoadEvent> onLoading;

  /// Declared by `dart:html`. Use `Stream<FontFaceSetLoadEvent> onLoadingDone;` on `FontFaceSet`.
  Stream<FontFaceSetLoadEvent> onLoadingDone;

  /// Declared by `dart:html`. Use `Stream<FontFaceSetLoadEvent> onLoadingError;` on `FontFaceSet`.
  Stream<FontFaceSetLoadEvent> onLoadingError;

  /// Declared by `dart:html`. Use `String? status;` on `FontFaceSet`.
  String? status;

}
