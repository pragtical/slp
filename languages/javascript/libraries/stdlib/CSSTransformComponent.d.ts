/**
 * The **`CSSTransformComponent`** interface of the CSS Typed Object Model API is part of the CSSTransformValue interface.
 */
declare class CSSTransformComponent {

  /**
   * The **`is2D`** read-only property of the CSSTransformComponent interface indicates where the transform is 2D or 3D.
   */
  is2D: boolean;

  /**
   * The **`toMatrix()`** method of the CSSTransformComponent interface returns a DOMMatrix object.
   */
  toMatrix(): DOMMatrix;

  /**
   * The `toString()` method of the `CSSTransformComponent` interface is a `stringifier` returning a CSS Transforms function.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSTransformComponent/toString)
   */
  toString(): string;

  /**
   * Prototype shared by instances of `CSSTransformComponent`. Use it to inspect the instance API.
   */
  static prototype: CSSTransformComponent;

  /**
   * Construct an instance with `new CSSTransformComponent()`.
   *
   * The **`CSSTransformComponent`** interface of the CSS Typed Object Model API is part of the CSSTransformValue interface.
   */
  constructor();
}
