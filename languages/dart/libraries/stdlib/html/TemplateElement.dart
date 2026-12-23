import 'dart:html';

/// Use `TemplateElement` from `dart:html` as a class type.
class TemplateElement extends HtmlElement {

  /// Declared by `dart:html`. Use `TemplateElement();` on `TemplateElement`.
  TemplateElement();

  /// Declared by `dart:html`. Use `DocumentFragment? content;` on `TemplateElement`.
  DocumentFragment? content;

  /// An override to place the contents into content rather than as child nodes.
  ///
  /// See also:
  void setInnerHtml(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Checks if this type is supported on the current platform.
  bool supported;

}
