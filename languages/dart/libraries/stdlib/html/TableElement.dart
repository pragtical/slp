import 'dart:html';

/// Use `TableElement` from `dart:html` as a class type.
class TableElement extends HtmlElement {

  /// Declared by `dart:html`. Use `TableElement();` on `TableElement`.
  TableElement();

  /// Declared by `dart:html`. Use `TableRowElement addRow();` on `TableElement`.
  TableRowElement addRow();

  /// Declared by `dart:html`. Use `TableCaptionElement? caption;` on `TableElement`.
  TableCaptionElement? caption;

  /// Declared by `dart:html`. Use `TableCaptionElement createCaption();` on `TableElement`.
  TableCaptionElement createCaption();

  /// Create a DocumentFragment from the HTML fragment and ensure that it follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  DocumentFragment createFragment(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:html`. Use `TableSectionElement createTBody();` on `TableElement`.
  TableSectionElement createTBody();

  /// Declared by `dart:html`. Use `TableSectionElement createTFoot();` on `TableElement`.
  TableSectionElement createTFoot();

  /// Declared by `dart:html`. Use `TableSectionElement createTHead();` on `TableElement`.
  TableSectionElement createTHead();

  /// Declared by `dart:html`. Use `void deleteCaption();` on `TableElement`.
  void deleteCaption();

  /// Declared by `dart:html`. Use `void deleteRow(int index);` on `TableElement`.
  void deleteRow(int index);

  /// Declared by `dart:html`. Use `void deleteTFoot();` on `TableElement`.
  void deleteTFoot();

  /// Declared by `dart:html`. Use `void deleteTHead();` on `TableElement`.
  void deleteTHead();

  /// Declared by `dart:html`. Use `TableRowElement insertRow(int index);` on `TableElement`.
  TableRowElement insertRow(int index);

  /// Declared by `dart:html`. Use `List<TableRowElement> rows;` on `TableElement`.
  List<TableRowElement> rows;

  /// Declared by `dart:html`. Use `List<TableSectionElement> tBodies;` on `TableElement`.
  List<TableSectionElement> tBodies;

  /// Declared by `dart:html`. Use `TableSectionElement? tFoot;` on `TableElement`.
  TableSectionElement? tFoot;

  /// Declared by `dart:html`. Use `TableSectionElement? tHead;` on `TableElement`.
  TableSectionElement? tHead;

}
