import 'dart:html';

/// Use `CssStyleSheet` from `dart:html` as a class type.
class CssStyleSheet extends StyleSheet {

  /// Declared by `dart:html`. Use `int addRule(String? selector, String? style, [ int? index ]);` on `CssStyleSheet`.
  int addRule(String? selector, String? style, [ int? index ]);

  /// Declared by `dart:html`. Use `List<CssRule> cssRules;` on `CssStyleSheet`.
  List<CssRule> cssRules;

  /// Declared by `dart:html`. Use `void deleteRule(int index);` on `CssStyleSheet`.
  void deleteRule(int index);

  /// Declared by `dart:html`. Use `int insertRule(String rule, [ int? index ]);` on `CssStyleSheet`.
  int insertRule(String rule, [ int? index ]);

  /// Declared by `dart:html`. Use `CssRule? ownerRule;` on `CssStyleSheet`.
  CssRule? ownerRule;

  /// Declared by `dart:html`. Use `void removeRule(int? index);` on `CssStyleSheet`.
  void removeRule(int? index);

  /// Declared by `dart:html`. Use `List<CssRule>? rules;` on `CssStyleSheet`.
  List<CssRule>? rules;

}
