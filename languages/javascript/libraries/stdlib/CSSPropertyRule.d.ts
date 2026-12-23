/**
 * The **`CSSPropertyRule`** interface of the CSS Properties and Values API represents a single CSS
 */
declare class CSSPropertyRule extends CSSRule {

  /**
   * The read-only **`inherits`** property of the CSSPropertyRule interface returns the inherit flag of the custom property registration represented by the
   */
  inherits: boolean;

  /**
   * The read-only **`initialValue`** nullable property of the CSSPropertyRule interface returns the initial value of the custom property registration represented by the
   */
  initialValue: string | null;

  /**
   * The read-only **`name`** property of the CSSPropertyRule interface represents the property name, this being the serialization of the name given to the custom property in the
   */
  name: string;

  /**
   * The read-only **`syntax`** property of the CSSPropertyRule interface returns the literal syntax of the custom property registration represented by the
   */
  syntax: string;

  /**
   * Prototype shared by instances of `CSSPropertyRule`. Use it to inspect the instance API.
   */
  static prototype: CSSPropertyRule;

  /**
   * Construct an instance with `new CSSPropertyRule()`.
   *
   * The **`CSSPropertyRule`** interface of the CSS Properties and Values API represents a single CSS
   */
  constructor();
}
