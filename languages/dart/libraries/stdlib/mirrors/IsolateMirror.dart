import 'dart:mirrors';

/// An IsolateMirror reflects an isolate.
class IsolateMirror implements Mirror {

  /// Declared by `dart:mirrors`. Use `IsolateMirror();` on `IsolateMirror`.
  IsolateMirror();

  /// A unique name used to refer to the isolate in debugging messages.
  String debugName;

  /// Whether this mirror reflects the currently running isolate.
  bool isCurrent;

  /// Loads the library at the given uri into this isolate.
  ///
  /// WARNING: You are strongly encouraged to use Isolate.spawnUri instead when possible. IsolateMirror.loadUri should only be used when synchronous communication or shared state with dynamically loaded code is needed.
  Future<LibraryMirror> loadUri(Uri uri);

  /// Whether `other` is an IsolateMirror on the same isolate as this mirror.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// The root library for the reflected isolate.
  LibraryMirror rootLibrary;

}
