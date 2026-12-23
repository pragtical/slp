import 'dart:js_interop';

/// Annotation to allow Dart classes to be wrapped with a JS object using `dart:js_interop`'s `createJSInteropWrapper`.
///
/// When an instance of a class annotated with this annotation is passed to `createJSInteropWrapper`, the method returns a JS object that contains a property for each of the class' instance members. When called, these properties forward to the instance's corresponding members.
class JSExport {

  /// Declared by `dart:js_interop`. Use `JSExport([ String name = '' ]);` on `JSExport`.
  JSExport([ String name = '' ]);

  /// Declared by `dart:js_interop`. Use `String name;` on `JSExport`.
  String name;

}
