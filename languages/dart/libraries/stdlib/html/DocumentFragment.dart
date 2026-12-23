import 'dart:html';

/// Use `DocumentFragment` from `dart:html` as a class type.
class DocumentFragment extends Node implements ParentNode, NonElementParentNode {

  /// Declared by `dart:html`. Use `DocumentFragment.html(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });` on `DocumentFragment`.
  DocumentFragment.html(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:html`. Use `DocumentFragment();` on `DocumentFragment`.
  DocumentFragment();

  /// Declared by `dart:html`. Use `DocumentFragment.svg(String? svgContent, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });` on `DocumentFragment`.
  DocumentFragment.svg(String? svgContent, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Parses the specified text as HTML and adds the resulting node after the last child of this document fragment.
  void appendHtml(String text, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Adds the specified text as a text node after the last child of this document fragment.
  void appendText(String text);

  /// Declared by `dart:html`. Use `List<Element> children;` on `DocumentFragment`.
  List<Element> children;

  /// Declared by `dart:html`. Use `Element? getElementById(String elementId);` on `DocumentFragment`.
  Element? getElementById(String elementId);

  /// Declared by `dart:html`. Use `String? innerHtml;` on `DocumentFragment`.
  String? innerHtml;

  /// Finds the first descendant element of this document fragment that matches the specified group of selectors.
  ///
  /// `selectors` should be a string using CSS selector syntax.
  Element? querySelector(String selectors);

  /// Finds all descendant elements of this document fragment that match the specified group of selectors.
  ///
  /// `selectors` should be a string using CSS selector syntax.
  ElementList<T> querySelectorAll<T extends Element>(String selectors);

  /// Declared by `dart:html`. Use `void setInnerHtml(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });` on `DocumentFragment`.
  void setInnerHtml(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

}
