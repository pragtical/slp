/**
 * The **`CSSContainerRule`** interface represents a single CSS
 */
declare class CSSContainerRule extends CSSConditionRule {

  /**
   * The read-only **`containerName`** property of the CSSContainerRule interface represents the container name of the associated CSS
   */
  containerName: string;

  /**
   * The read-only **`containerQuery`** property of the CSSContainerRule interface returns a string representing the container conditions that are evaluated when the container changes size in order to determine if the styles in the associated
   */
  containerQuery: string;

  /**
   * Prototype shared by instances of `CSSContainerRule`. Use it to inspect the instance API.
   */
  static prototype: CSSContainerRule;

  /**
   * Construct an instance with `new CSSContainerRule()`.
   *
   * The **`CSSContainerRule`** interface represents a single CSS
   */
  constructor();
}
