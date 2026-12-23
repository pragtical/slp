/**
 * The **`CSSSkewX`** interface of the CSS Typed Object Model API represents the skewX() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSSkewX extends CSSTransformComponent {

  /**
   * The **`ax`** property of the CSSSkewX interface gets and sets the angle used to distort the element along the x-axis (or abscissa).
   */
  ax: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSSkewX`. Use it to inspect the instance API.
   */
  static prototype: CSSSkewX;

  /**
   * Construct an instance with `new CSSSkewX(ax)`.
   *
   * The **`CSSSkewX`** interface of the CSS Typed Object Model API represents the skewX() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(ax: CSSNumericValue);
}
