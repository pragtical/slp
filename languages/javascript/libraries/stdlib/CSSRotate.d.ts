/**
 * The **`CSSRotate`** interface of the CSS Typed Object Model API represents the rotate value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSRotate extends CSSTransformComponent {

  /**
   * The **`angle`** property of the CSSRotate interface gets and sets the angle of rotation. A positive angle denotes a clockwise rotation, a negative angle a counter-clockwise one.
   */
  angle: CSSNumericValue;

  /**
   * The **`x`** property of the CSSRotate interface gets and sets the abscissa or x-axis of the translating vector.
   */
  x: CSSNumberish;

  /**
   * The **`y`** property of the CSSRotate interface gets and sets the ordinate or y-axis of the translating vector.
   */
  y: CSSNumberish;

  /**
   * The **`z`** property of the CSSRotate interface representing the z-component of the translating vector. A positive value moves the element towards the viewer, and a negative value farther away.
   */
  z: CSSNumberish;

  /**
   * Prototype shared by instances of `CSSRotate`. Use it to inspect the instance API.
   */
  static prototype: CSSRotate;

  /**
   * Construct an instance with `new CSSRotate(angle)`.
   *
   * The **`CSSRotate`** interface of the CSS Typed Object Model API represents the rotate value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(angle: CSSNumericValue);

  /**
   * Construct an instance with `new CSSRotate(x, y, z, angle)`.
   *
   * The **`CSSRotate`** interface of the CSS Typed Object Model API represents the rotate value of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(x: CSSNumberish, y: CSSNumberish, z: CSSNumberish, angle: CSSNumericValue);
}
