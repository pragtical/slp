import 'dart:html';

/// Use `XsltProcessor` from `dart:html` as a class type.
class XsltProcessor {

  /// Declared by `dart:html`. Use `XsltProcessor();` on `XsltProcessor`.
  XsltProcessor();

  /// Declared by `dart:html`. Use `void clearParameters();` on `XsltProcessor`.
  void clearParameters();

  /// Declared by `dart:html`. Use `String? getParameter(String? namespaceURI, String localName);` on `XsltProcessor`.
  String? getParameter(String? namespaceURI, String localName);

  /// Declared by `dart:html`. Use `void importStylesheet(Node style);` on `XsltProcessor`.
  void importStylesheet(Node style);

  /// Declared by `dart:html`. Use `void removeParameter(String? namespaceURI, String localName);` on `XsltProcessor`.
  void removeParameter(String? namespaceURI, String localName);

  /// Declared by `dart:html`. Use `void reset();` on `XsltProcessor`.
  void reset();

  /// Declared by `dart:html`. Use `void setParameter(String? namespaceURI, String localName, String value);` on `XsltProcessor`.
  void setParameter(String? namespaceURI, String localName, String value);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `Document? transformToDocument(Node source);` on `XsltProcessor`.
  Document? transformToDocument(Node source);

  /// Declared by `dart:html`. Use `DocumentFragment? transformToFragment(Node source, Document output);` on `XsltProcessor`.
  DocumentFragment? transformToFragment(Node source, Document output);

}
