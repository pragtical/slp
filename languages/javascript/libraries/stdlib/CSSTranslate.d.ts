/**
 * The **`CSSTranslate`** interface of the CSS Typed Object Model API represents the translate() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSTranslate extends CSSTransformComponent {

  /**
   * The **`x`** property of the CSSTranslate interface gets and sets the abscissa or x-axis of the translating vector.
   */
  x: CSSNumericValue;

  /**
   * The **`y`** property of the CSSTranslate interface gets and sets the ordinate or y-axis of the translating vector.
   */
  y: CSSNumericValue;

  /**
   * The **`z`** property of the CSSTranslate interface representing the z-component of the translating vector. A positive value moves the element towards the viewer, and a negative value farther away.
   */
  z: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSTranslate`. Use it to inspect the instance API.
   */
  static prototype: CSSTranslate;

  /**
   * Construct an instance with `new CSSTranslate(x, y, z)`.
   *
   * The **`CSSTranslate`** interface of the CSS Typed Object Model API represents the translate() value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(x: CSSNumericValue, y: CSSNumericValue, z?: CSSNumericValue);
}
