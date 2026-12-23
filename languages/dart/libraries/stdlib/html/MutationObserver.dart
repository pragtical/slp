import 'dart:html';

/// Use `MutationObserver` from `dart:html` as a class type.
class MutationObserver {

  /// Declared by `dart:html`. Use `MutationObserver(MutationCallback callback);` on `MutationObserver`.
  MutationObserver(MutationCallback callback);

  /// Declared by `dart:html`. Use `void disconnect();` on `MutationObserver`.
  void disconnect();

  /// Observes the target for the specified changes.
  ///
  /// Some requirements for the optional parameters:
  void observe(Node target, { bool? childList, bool? attributes, bool? characterData, bool? subtree, bool? attributeOldValue, bool? characterDataOldValue, List<String>? attributeFilter, });

  /// Checks to see if the mutation observer API is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `List<MutationRecord> takeRecords();` on `MutationObserver`.
  List<MutationRecord> takeRecords();

}
