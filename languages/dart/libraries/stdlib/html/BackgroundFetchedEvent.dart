import 'dart:html';

/// Use `BackgroundFetchedEvent` from `dart:html` as a class type.
class BackgroundFetchedEvent extends BackgroundFetchEvent {

  /// Declared by `dart:html`. Use `BackgroundFetchedEvent(String type, Map init);` on `BackgroundFetchedEvent`.
  BackgroundFetchedEvent(String type, Map init);

  /// Declared by `dart:html`. Use `List<BackgroundFetchSettledFetch>? fetches;` on `BackgroundFetchedEvent`.
  List<BackgroundFetchSettledFetch>? fetches;

  /// Declared by `dart:html`. Use `Future updateUI(String title);` on `BackgroundFetchedEvent`.
  Future updateUI(String title);

}
