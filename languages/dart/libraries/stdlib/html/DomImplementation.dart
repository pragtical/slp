import 'dart:html';

/// Use `DomImplementation` from `dart:html` as a class type.
class DomImplementation {

  /// Declared by `dart:html`. Use `XmlDocument createDocument(String? namespaceURI, String qualifiedName, _DocumentType? doctype);` on `DomImplementation`.
  XmlDocument createDocument(String? namespaceURI, String qualifiedName, _DocumentType? doctype);

  /// Declared by `dart:html`. Use `_DocumentType createDocumentType(String qualifiedName, String publicId, String systemId);` on `DomImplementation`.
  _DocumentType createDocumentType(String qualifiedName, String publicId, String systemId);

  /// Declared by `dart:html`. Use `HtmlDocument createHtmlDocument([ String? title ]);` on `DomImplementation`.
  HtmlDocument createHtmlDocument([ String? title ]);

  /// Declared by `dart:html`. Use `bool hasFeature();` on `DomImplementation`.
  bool hasFeature();

}
