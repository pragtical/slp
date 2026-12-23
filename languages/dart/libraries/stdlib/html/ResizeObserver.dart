import 'dart:html';

/// Use `ResizeObserver` from `dart:html` as a class type.
class ResizeObserver {

  /// Declared by `dart:html`. Use `ResizeObserver(ResizeObserverCallback callback);` on `ResizeObserver`.
  ResizeObserver(ResizeObserverCallback callback);

  /// Declared by `dart:html`. Use `void disconnect();` on `ResizeObserver`.
  void disconnect();

  /// Declared by `dart:html`. Use `void observe(Element target);` on `ResizeObserver`.
  void observe(Element target);

  /// Declared by `dart:html`. Use `void unobserve(Element target);` on `ResizeObserver`.
  void unobserve(Element target);

}
