import 'dart:html';

/// Use `TableRowElement` from `dart:html` as a class type.
class TableRowElement extends HtmlElement {

  /// Declared by `dart:html`. Use `TableRowElement();` on `TableRowElement`.
  TableRowElement();

  /// Declared by `dart:html`. Use `TableCellElement addCell();` on `TableRowElement`.
  TableCellElement addCell();

  /// Declared by `dart:html`. Use `List<TableCellElement> cells;` on `TableRowElement`.
  List<TableCellElement> cells;

  /// Create a DocumentFragment from the HTML fragment and ensure that it follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  DocumentFragment createFragment(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:html`. Use `void deleteCell(int index);` on `TableRowElement`.
  void deleteCell(int index);

  /// Declared by `dart:html`. Use `TableCellElement insertCell(int index);` on `TableRowElement`.
  TableCellElement insertCell(int index);

  /// Declared by `dart:html`. Use `int rowIndex;` on `TableRowElement`.
  int rowIndex;

  /// Declared by `dart:html`. Use `int sectionRowIndex;` on `TableRowElement`.
  int sectionRowIndex;

}
