import 'dart:html';

/// Use `StorageEvent` from `dart:html` as a class type.
class StorageEvent extends Event {

  /// Declared by `dart:html`. Use `StorageEvent(String type, { bool canBubble = false, bool cancelable = false, String? key, String? oldValue, String? newValue, String? url, Storage? storageArea, });` on `StorageEvent`.
  StorageEvent(String type, { bool canBubble = false, bool cancelable = false, String? key, String? oldValue, String? newValue, String? url, Storage? storageArea, });

  /// Declared by `dart:html`. Use `String? key;` on `StorageEvent`.
  String? key;

  /// Declared by `dart:html`. Use `String? newValue;` on `StorageEvent`.
  String? newValue;

  /// Declared by `dart:html`. Use `String? oldValue;` on `StorageEvent`.
  String? oldValue;

  /// Declared by `dart:html`. Use `Storage? storageArea;` on `StorageEvent`.
  Storage? storageArea;

  /// Declared by `dart:html`. Use `String? url;` on `StorageEvent`.
  String? url;

}
