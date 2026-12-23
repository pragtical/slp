/**
 * The **`CSSStyleSheet`** interface represents a single CSS stylesheet, and lets you inspect and modify the list of rules contained in the stylesheet. It inherits properties and methods from its parent, StyleSheet.
 */
declare class CSSStyleSheet extends StyleSheet {

  /**
   * The read-only CSSStyleSheet property **`cssRules`** returns a live CSSRuleList which provides a real-time, up-to-date list of every CSS rule which comprises the stylesheet. Each item in the list is a CSSRule defining a single rule.
   */
  cssRules: CSSRuleList;

  /**
   * The read-only CSSStyleSheet property **`ownerRule`** returns the CSSImportRule corresponding to the
   */
  ownerRule: CSSRule | null;

  /**
   * **`rules`** is a deprecated legacy property of the CSSStyleSheet interface. Functionally identical to the preferred cssRules property, it provides access to a live-updating list of the CSS rules comprising the stylesheet.
   */
  rules: CSSRuleList;

  /**
   * The obsolete CSSStyleSheet interface's **`addRule()`** legacy method adds a new rule to the stylesheet. You should avoid using this method, and should instead use the more standard insertRule() method.
   */
  addRule(selector?: string, style?: string, index?: number): number;

  /**
   * The CSSStyleSheet method **`deleteRule()`** removes a rule from the stylesheet object.
   */
  deleteRule(index: number): void;

  /**
   * The **`CSSStyleSheet.insertRule()`** method inserts a new CSS rule into the current style sheet.
   */
  insertRule(rule: string, index?: number): number;

  /**
   * The obsolete CSSStyleSheet method **`removeRule()`** removes a rule from the stylesheet object. It is functionally identical to the standard, preferred method deleteRule().
   */
  removeRule(index?: number): void;

  /**
   * The **`replace()`** method of the CSSStyleSheet interface asynchronously replaces the content of the stylesheet with the content passed into it. The method returns a promise that resolves with the CSSStyleSheet object.
   */
  replace(text: string): Promise<CSSStyleSheet>;

  /**
   * The **`replaceSync()`** method of the CSSStyleSheet interface synchronously replaces the content of the stylesheet with the content passed into it.
   */
  replaceSync(text: string): void;

  /**
   * Prototype shared by instances of `CSSStyleSheet`. Use it to inspect the instance API.
   */
  static prototype: CSSStyleSheet;

  /**
   * Construct an instance with `new CSSStyleSheet(options)`.
   *
   * The **`CSSStyleSheet`** interface represents a single CSS stylesheet, and lets you inspect and modify the list of rules contained in the stylesheet. It inherits properties and methods from its parent, StyleSheet.
   */
  constructor(options?: CSSStyleSheetInit);
}
