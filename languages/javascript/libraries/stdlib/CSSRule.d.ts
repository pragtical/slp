/**
 * The **`CSSRule`** interface represents a single CSS rule. There are several types of rules which inherit properties from CSSRule.
 */
declare class CSSRule {

  /**
   * The **`cssText`** property of the CSSRule interface returns the actual text of a CSSStyleSheet style-rule.
   */
  cssText: string;

  /**
   * The **`parentRule`** property of the CSSRule interface returns the containing rule of the current rule if this exists, or otherwise returns null.
   */
  parentRule: CSSRule | null;

  /**
   * The **`parentStyleSheet`** property of the CSSRule interface returns the StyleSheet object in which the current rule is defined.
   */
  parentStyleSheet: CSSStyleSheet | null;

  /**
   * The read-only **`type`** property of the CSSRule interface is a deprecated property that returns an integer indicating which type of rule the CSSRule represents.
   */
  type: number;

  /**
   * Identifies a style rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  STYLE_RULE: 1;

  /**
   * Identifies a charset rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  CHARSET_RULE: 2;

  /**
   * Identifies a import rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  IMPORT_RULE: 3;

  /**
   * Identifies a media rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  MEDIA_RULE: 4;

  /**
   * Identifies a font face rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  FONT_FACE_RULE: 5;

  /**
   * Identifies a page rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  PAGE_RULE: 6;

  /**
   * Identifies a margin rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  MARGIN_RULE: 9;

  /**
   * Identifies a namespace rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  NAMESPACE_RULE: 10;

  /**
   * Identifies a keyframes rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  KEYFRAMES_RULE: 7;

  /**
   * Identifies a keyframe rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  KEYFRAME_RULE: 8;

  /**
   * Identifies a supports rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  SUPPORTS_RULE: 12;

  /**
   * Identifies a counter style rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  COUNTER_STYLE_RULE: 11;

  /**
   * Identifies a font feature values rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  FONT_FEATURE_VALUES_RULE: 14;

  /**
   * Prototype shared by instances of `CSSRule`. Use it to inspect the instance API.
   */
  static prototype: CSSRule;

  /**
   * Construct an instance with `new CSSRule()`.
   *
   * The **`CSSRule`** interface represents a single CSS rule. There are several types of rules which inherit properties from CSSRule.
   */
  constructor();

  /**
   * Identifies a style rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static STYLE_RULE: 1;

  /**
   * Identifies a charset rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static CHARSET_RULE: 2;

  /**
   * Identifies a import rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static IMPORT_RULE: 3;

  /**
   * Identifies a media rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static MEDIA_RULE: 4;

  /**
   * Identifies a font face rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static FONT_FACE_RULE: 5;

  /**
   * Identifies a page rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static PAGE_RULE: 6;

  /**
   * Identifies a margin rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static MARGIN_RULE: 9;

  /**
   * Identifies a namespace rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static NAMESPACE_RULE: 10;

  /**
   * Identifies a keyframes rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static KEYFRAMES_RULE: 7;

  /**
   * Identifies a keyframe rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static KEYFRAME_RULE: 8;

  /**
   * Identifies a supports rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static SUPPORTS_RULE: 12;

  /**
   * Identifies a counter style rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static COUNTER_STYLE_RULE: 11;

  /**
   * Identifies a font feature values rule when inspecting `rule.type`. New code can check the concrete CSS rule interface.
   */
  static FONT_FEATURE_VALUES_RULE: 14;
}
