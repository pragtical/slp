import 'dart:html';

/// Use `SyncEvent` from `dart:html` as a class type.
class SyncEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `SyncEvent(String type, Map init);` on `SyncEvent`.
  SyncEvent(String type, Map init);

  /// Declared by `dart:html`. Use `bool? lastChance;` on `SyncEvent`.
  bool? lastChance;

  /// Declared by `dart:html`. Use `String? tag;` on `SyncEvent`.
  String? tag;

}
