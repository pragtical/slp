import 'dart:html';

/// Use `CanvasElement` from `dart:html` as a class type.
class CanvasElement extends HtmlElement implements CanvasImageSource {

  /// Declared by `dart:html`. Use `CanvasElement({ int? width, int? height, });` on `CanvasElement`.
  CanvasElement({ int? width, int? height, });

  /// Declared by `dart:html`. Use `MediaStream captureStream([ num? frameRate ]);` on `CanvasElement`.
  MediaStream captureStream([ num? frameRate ]);

  /// An API for drawing on this canvas.
  CanvasRenderingContext2D context2D;

  /// Declared by `dart:html`. Use `Object? getContext(String contextId, [ Map? attributes ]);` on `CanvasElement`.
  Object? getContext(String contextId, [ Map? attributes ]);

  /// Returns a new Web GL context for this canvas.
  RenderingContext? getContext3d({ dynamic alpha = true, dynamic depth = true, dynamic stencil = false, dynamic antialias = true, dynamic premultipliedAlpha = true, dynamic preserveDrawingBuffer = false, });

  /// The height of this canvas element in CSS pixels.
  int? height;

  /// Stream of `webglcontextlost` events handled by this CanvasElement.
  ElementStream<ContextEvent> onWebGlContextLost;

  /// Stream of `webglcontextrestored` events handled by this CanvasElement.
  ElementStream<ContextEvent> onWebGlContextRestored;

  /// Declared by `dart:html`. Use `Future<Blob> toBlob([ String? type, Object? arguments ]);` on `CanvasElement`.
  Future<Blob> toBlob([ String? type, Object? arguments ]);

  /// Returns a data URI containing a representation of the image in the format specified by type (defaults to 'image/png').
  ///
  /// Data Uri format is as follow `data:[<MIME-type>][;charset=<encoding>][;base64],<data>`
  String toDataUrl([ String type = 'image&#47;png', num? quality ]);

  /// Declared by `dart:html`. Use `OffscreenCanvas transferControlToOffscreen();` on `CanvasElement`.
  OffscreenCanvas transferControlToOffscreen();

  /// Static factory designed to expose `webglcontextlost` events to event handlers that are not necessarily instances of CanvasElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ContextEvent> webGlContextLostEvent;

  /// Static factory designed to expose `webglcontextrestored` events to event handlers that are not necessarily instances of CanvasElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ContextEvent> webGlContextRestoredEvent;

  /// The width of this canvas element in CSS pixels.
  int? width;

}
