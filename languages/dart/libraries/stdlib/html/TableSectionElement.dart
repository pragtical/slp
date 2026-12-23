import 'dart:html';

/// Use `TableSectionElement` from `dart:html` as a class type.
class TableSectionElement extends HtmlElement {

  /// Declared by `dart:html`. Use `TableRowElement addRow();` on `TableSectionElement`.
  TableRowElement addRow();

  /// Create a DocumentFragment from the HTML fragment and ensure that it follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  DocumentFragment createFragment(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:html`. Use `void deleteRow(int index);` on `TableSectionElement`.
  void deleteRow(int index);

  /// Declared by `dart:html`. Use `TableRowElement insertRow(int index);` on `TableSectionElement`.
  TableRowElement insertRow(int index);

  /// Declared by `dart:html`. Use `List<TableRowElement> rows;` on `TableSectionElement`.
  List<TableRowElement> rows;

}
