import 'dart:html';

/// Use `OffscreenCanvas` from `dart:html` as a class type.
class OffscreenCanvas extends EventTarget {

  /// Declared by `dart:html`. Use `OffscreenCanvas(int width, int height);` on `OffscreenCanvas`.
  OffscreenCanvas(int width, int height);

  /// Declared by `dart:html`. Use `Future<Blob> convertToBlob([ Map? options ]);` on `OffscreenCanvas`.
  Future<Blob> convertToBlob([ Map? options ]);

  /// Declared by `dart:html`. Use `Object? getContext(String contextType, [ Map? attributes ]);` on `OffscreenCanvas`.
  Object? getContext(String contextType, [ Map? attributes ]);

  /// Declared by `dart:html`. Use `int? height;` on `OffscreenCanvas`.
  int? height;

  /// Declared by `dart:html`. Use `ImageBitmap transferToImageBitmap();` on `OffscreenCanvas`.
  ImageBitmap transferToImageBitmap();

  /// Declared by `dart:html`. Use `int? width;` on `OffscreenCanvas`.
  int? width;

}
