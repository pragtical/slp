import 'dart:ffi';

/// Annotation specifying the default asset ID for the current library.
///
/// The annotation applies only to `library` declarations.
class DefaultAsset {

  /// Declared by `dart:ffi`. Use `DefaultAsset(String id);` on `DefaultAsset`.
  DefaultAsset(String id);

  /// The default asset name for Native external functions in this library.
  String id;

}
