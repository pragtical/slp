import 'dart:html';

/// Use `CssKeyframesRule` from `dart:html` as a class type.
class CssKeyframesRule extends CssRule {

  /// Declared by `dart:html`. Use `void appendRule(String rule);` on `CssKeyframesRule`.
  void appendRule(String rule);

  /// Declared by `dart:html`. Use `List<CssRule>? cssRules;` on `CssKeyframesRule`.
  List<CssRule>? cssRules;

  /// Declared by `dart:html`. Use `void deleteRule(String select);` on `CssKeyframesRule`.
  void deleteRule(String select);

  /// Declared by `dart:html`. Use `CssKeyframeRule? findRule(String select);` on `CssKeyframesRule`.
  CssKeyframeRule? findRule(String select);

  /// Declared by `dart:html`. Use `String? name;` on `CssKeyframesRule`.
  String? name;

}
