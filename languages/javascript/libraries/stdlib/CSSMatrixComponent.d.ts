/**
 * The **`CSSMatrixComponent`** interface of the CSS Typed Object Model API represents the matrix() and matrix3d() values of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
 */
declare class CSSMatrixComponent extends CSSTransformComponent {

  /**
   * The **`matrix`** property of the CSSMatrixComponent interface gets and sets a 2d or 3d matrix.
   */
  matrix: DOMMatrix;

  /**
   * Prototype shared by instances of `CSSMatrixComponent`. Use it to inspect the instance API.
   */
  static prototype: CSSMatrixComponent;

  /**
   * Construct an instance with `new CSSMatrixComponent(matrix, options)`.
   *
   * The **`CSSMatrixComponent`** interface of the CSS Typed Object Model API represents the matrix() and matrix3d() values of the individual transform property in CSS. It inherits properties and methods from its parent CSSTransformValue.
   */
  constructor(matrix: DOMMatrixReadOnly, options?: CSSMatrixComponentOptions);
}
