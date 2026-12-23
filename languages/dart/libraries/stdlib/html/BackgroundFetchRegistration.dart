import 'dart:html';

/// Use `BackgroundFetchRegistration` from `dart:html` as a class type.
class BackgroundFetchRegistration extends EventTarget {

  /// Declared by `dart:html`. Use `Future<bool> abort();` on `BackgroundFetchRegistration`.
  Future<bool> abort();

  /// Declared by `dart:html`. Use `int? downloadTotal;` on `BackgroundFetchRegistration`.
  int? downloadTotal;

  /// Declared by `dart:html`. Use `int? downloaded;` on `BackgroundFetchRegistration`.
  int? downloaded;

  /// Declared by `dart:html`. Use `String? id;` on `BackgroundFetchRegistration`.
  String? id;

  /// Declared by `dart:html`. Use `String? title;` on `BackgroundFetchRegistration`.
  String? title;

  /// Declared by `dart:html`. Use `int? totalDownloadSize;` on `BackgroundFetchRegistration`.
  int? totalDownloadSize;

  /// Declared by `dart:html`. Use `int? uploadTotal;` on `BackgroundFetchRegistration`.
  int? uploadTotal;

  /// Declared by `dart:html`. Use `int? uploaded;` on `BackgroundFetchRegistration`.
  int? uploaded;

}
