/**
 * The **`CSSScale`** interface of the CSS Typed Object Model API represents the scale() and scale3d() values of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSScale extends CSSTransformComponent {

  /**
   * The **`x`** property of the CSSScale interface gets and sets the abscissa or x-axis of the translating vector.
   */
  x: CSSNumberish;

  /**
   * The **`y`** property of the CSSScale interface gets and sets the ordinate or y-axis of the translating vector.
   */
  y: CSSNumberish;

  /**
   * The **`z`** property of the CSSScale interface representing the z-component of the translating vector. A positive value moves the element towards the viewer, and a negative value farther away.
   */
  z: CSSNumberish;

  /**
   * Prototype shared by instances of `CSSScale`. Use it to inspect the instance API.
   */
  static prototype: CSSScale;

  /**
   * Construct an instance with `new CSSScale(x, y, z)`.
   *
   * The **`CSSScale`** interface of the CSS Typed Object Model API represents the scale() and scale3d() values of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(x: CSSNumberish, y: CSSNumberish, z?: CSSNumberish);
}
