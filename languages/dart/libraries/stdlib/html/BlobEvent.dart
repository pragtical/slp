import 'dart:html';

/// Use `BlobEvent` from `dart:html` as a class type.
class BlobEvent extends Event {

  /// Declared by `dart:html`. Use `BlobEvent(String type, Map eventInitDict);` on `BlobEvent`.
  BlobEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `Blob? data;` on `BlobEvent`.
  Blob? data;

  /// Declared by `dart:html`. Use `num? timecode;` on `BlobEvent`.
  num? timecode;

}
