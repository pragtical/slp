/**
 * The **`CSSSkew`** interface of the CSS Typed Object Model API is part of the CSSTransformValue interface. It represents the skew() value of the individual transform property in CSS.
 */
declare class CSSSkew extends CSSTransformComponent {

  /**
   * The **`ax`** property of the CSSSkew interface gets and sets the angle used to distort the element along the x-axis (or abscissa).
   */
  ax: CSSNumericValue;

  /**
   * The **`ay`** property of the CSSSkew interface gets and sets the angle used to distort the element along the y-axis (or ordinate).
   */
  ay: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSSkew`. Use it to inspect the instance API.
   */
  static prototype: CSSSkew;

  /**
   * Construct an instance with `new CSSSkew(ax, ay)`.
   *
   * The **`CSSSkew`** interface of the CSS Typed Object Model API is part of the CSSTransformValue interface. It represents the skew() value of the individual transform property in CSS.
   */
  constructor(ax: CSSNumericValue, ay: CSSNumericValue);
}
