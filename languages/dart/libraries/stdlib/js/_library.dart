/// Low-level support for interoperating with JavaScript.
///
/// You should usually use `dart:js_interop` instead of this library. To learn more, check out the JS interop documentation.
library js;

import 'dart:js';

/// The JavaScript global object, usually `window`.
JsObject context;
