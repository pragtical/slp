import 'dart:html';

/// Contains the set of standard values returned by HTMLDocument.getReadyState.
class ReadyState {

  /// Indicates the document and all subresources have been loaded.
  static const String COMPLETE;

  /// Indicates the document is finished parsing but is still loading subresources.
  static const String INTERACTIVE;

  /// Indicates the document is still loading and parsing.
  static const String LOADING;

  /// Declared by `dart:html`. Use `ReadyState();` on `ReadyState`.
  ReadyState();

}
