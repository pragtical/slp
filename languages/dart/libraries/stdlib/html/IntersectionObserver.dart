import 'dart:html';

/// Use `IntersectionObserver` from `dart:html` as a class type.
class IntersectionObserver {

  /// Declared by `dart:html`. Use `IntersectionObserver(IntersectionObserverCallback callback, [ Map? options ]);` on `IntersectionObserver`.
  IntersectionObserver(IntersectionObserverCallback callback, [ Map? options ]);

  /// Declared by `dart:html`. Use `void disconnect();` on `IntersectionObserver`.
  void disconnect();

  /// Declared by `dart:html`. Use `void observe(Element target);` on `IntersectionObserver`.
  void observe(Element target);

  /// Declared by `dart:html`. Use `Element? root;` on `IntersectionObserver`.
  Element? root;

  /// Declared by `dart:html`. Use `String? rootMargin;` on `IntersectionObserver`.
  String? rootMargin;

  /// Declared by `dart:html`. Use `List<IntersectionObserverEntry> takeRecords();` on `IntersectionObserver`.
  List<IntersectionObserverEntry> takeRecords();

  /// Declared by `dart:html`. Use `List<num>? thresholds;` on `IntersectionObserver`.
  List<num>? thresholds;

  /// Declared by `dart:html`. Use `void unobserve(Element target);` on `IntersectionObserver`.
  void unobserve(Element target);

}
