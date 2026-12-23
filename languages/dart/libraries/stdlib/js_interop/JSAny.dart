import 'dart:js_interop';

/// A non-nullish JavaScript value.
///
/// A JSAny can be any JavaScript value except JavaScript `null` and `undefined`. JavaScript `null` and `undefined` are instead converted to Dart `null` by the compiler. Therefore, `JSAny?` is the top type of the type hierarchy as it includes nullish JavaScript values as well.
extension type JSAny {

}
