/**
 * The **`CSSKeyframesRule`** interface describes an object representing a complete set of keyframes for a CSS animation. It corresponds to the contents of a whole
 */
declare class CSSKeyframesRule extends CSSRule {

  /**
   * The read-only **`cssRules`** property of the CSSKeyframeRule interface returns a CSSRuleList containing the rules in the keyframes at-rule.
   */
  cssRules: CSSRuleList;

  /**
   * The read-only **`length`** property of the CSSKeyframesRule interface returns the number of CSSKeyframeRule objects in its list. You can then access each keyframe rule by its index directly on the CSSKeyframeRule object.
   */
  length: number;

  /**
   * The **`name`** property of the CSSKeyframeRule interface gets and sets the name of the animation as used by the animation-name property.
   */
  name: string;

  /**
   * The **`appendRule()`** method of the CSSKeyframeRule interface appends a CSSKeyFrameRule to the end of the rules.
   */
  appendRule(rule: string): void;

  /**
   * The **`deleteRule()`** method of the CSSKeyframeRule interface deletes the CSSKeyFrameRule that matches the specified keyframe selector.
   */
  deleteRule(select: string): void;

  /**
   * The **`findRule()`** method of the CSSKeyframeRule interface finds the CSSKeyFrameRule that matches the specified keyframe selector.
   */
  findRule(select: string): CSSKeyframeRule | null;

  /**
   * Prototype shared by instances of `CSSKeyframesRule`. Use it to inspect the instance API.
   */
  static prototype: CSSKeyframesRule;

  /**
   * Construct an instance with `new CSSKeyframesRule()`.
   *
   * The **`CSSKeyframesRule`** interface describes an object representing a complete set of keyframes for a CSS animation. It corresponds to the contents of a whole
   */
  constructor();
}
