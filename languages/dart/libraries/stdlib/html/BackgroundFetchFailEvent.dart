import 'dart:html';

/// Use `BackgroundFetchFailEvent` from `dart:html` as a class type.
class BackgroundFetchFailEvent extends BackgroundFetchEvent {

  /// Declared by `dart:html`. Use `BackgroundFetchFailEvent(String type, Map init);` on `BackgroundFetchFailEvent`.
  BackgroundFetchFailEvent(String type, Map init);

  /// Declared by `dart:html`. Use `List<BackgroundFetchSettledFetch>? fetches;` on `BackgroundFetchFailEvent`.
  List<BackgroundFetchSettledFetch>? fetches;

}
