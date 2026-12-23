import 'dart:html';

/// Use `FontFaceSetLoadEvent` from `dart:html` as a class type.
class FontFaceSetLoadEvent extends Event {

  /// Declared by `dart:html`. Use `FontFaceSetLoadEvent(String type, [ Map? eventInitDict ]);` on `FontFaceSetLoadEvent`.
  FontFaceSetLoadEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `List<FontFace>? fontfaces;` on `FontFaceSetLoadEvent`.
  List<FontFace>? fontfaces;

}
