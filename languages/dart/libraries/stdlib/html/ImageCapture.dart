import 'dart:html';

/// Use `ImageCapture` from `dart:html` as a class type.
class ImageCapture {

  /// Declared by `dart:html`. Use `ImageCapture(MediaStreamTrack track);` on `ImageCapture`.
  ImageCapture(MediaStreamTrack track);

  /// Declared by `dart:html`. Use `Future<PhotoCapabilities> getPhotoCapabilities();` on `ImageCapture`.
  Future<PhotoCapabilities> getPhotoCapabilities();

  /// Declared by `dart:html`. Use `Future<Map<String, dynamic>?> getPhotoSettings();` on `ImageCapture`.
  Future<Map<String, dynamic>?> getPhotoSettings();

  /// Declared by `dart:html`. Use `Future<ImageBitmap> grabFrame();` on `ImageCapture`.
  Future<ImageBitmap> grabFrame();

  /// Declared by `dart:html`. Use `Future setOptions(Map photoSettings);` on `ImageCapture`.
  Future setOptions(Map photoSettings);

  /// Declared by `dart:html`. Use `Future<Blob> takePhoto([ Map? photoSettings ]);` on `ImageCapture`.
  Future<Blob> takePhoto([ Map? photoSettings ]);

  /// Declared by `dart:html`. Use `MediaStreamTrack? track;` on `ImageCapture`.
  MediaStreamTrack? track;

}
