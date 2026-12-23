/**
 * The **`CSSSkewY`** interface of the CSS Typed Object Model API represents the skewY() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSSkewY extends CSSTransformComponent {

  /**
   * The **`ay`** property of the CSSSkewY interface gets and sets the angle used to distort the element along the y-axis (or ordinate).
   */
  ay: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSSkewY`. Use it to inspect the instance API.
   */
  static prototype: CSSSkewY;

  /**
   * Construct an instance with `new CSSSkewY(ay)`.
   *
   * The **`CSSSkewY`** interface of the CSS Typed Object Model API represents the skewY() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(ay: CSSNumericValue);
}
