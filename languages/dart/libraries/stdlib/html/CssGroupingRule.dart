import 'dart:html';

/// Use `CssGroupingRule` from `dart:html` as a class type.
class CssGroupingRule extends CssRule {

  /// Declared by `dart:html`. Use `List<CssRule>? cssRules;` on `CssGroupingRule`.
  List<CssRule>? cssRules;

  /// Declared by `dart:html`. Use `void deleteRule(int index);` on `CssGroupingRule`.
  void deleteRule(int index);

  /// Declared by `dart:html`. Use `int insertRule(String rule, int index);` on `CssGroupingRule`.
  int insertRule(String rule, int index);

}
