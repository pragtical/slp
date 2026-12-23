/**
 * The **`CSSPerspective`** interface of the CSS Typed Object Model API represents the perspective() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSPerspective extends CSSTransformComponent {

  /**
   * The **`length`** property of the CSSPerspective interface sets the distance from z=0.
   */
  length: CSSPerspectiveValue;

  /**
   * Prototype shared by instances of `CSSPerspective`. Use it to inspect the instance API.
   */
  static prototype: CSSPerspective;

  /**
   * Construct an instance with `new CSSPerspective(length)`.
   *
   * The **`CSSPerspective`** interface of the CSS Typed Object Model API represents the perspective() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(length: CSSPerspectiveValue);
}
