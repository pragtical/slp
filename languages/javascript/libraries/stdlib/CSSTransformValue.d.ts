/**
 * The **`CSSTransformValue`** interface of the CSS Typed Object Model API represents transform-list values as used by the CSS transform property.
 */
declare class CSSTransformValue extends CSSStyleValue {

  /**
   * The read-only **`is2D`** property of the CSSTransformValue interface returns whether the transform is 2D or 3D.
   */
  is2D: boolean;

  /**
   * The read-only **`length`** property of the CSSTransformValue interface returns the number of transform components in the list.
   */
  length: number;

  /**
   * The **`toMatrix()`** method of the CSSTransformValue interface returns a DOMMatrix object.
   */
  toMatrix(): DOMMatrix;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: CSSTransformComponent, key: number, parent: CSSTransformValue) => void, thisArg?: any): void;

  /**
   * The `entries()` method of the `CSSTransformValue` interface returns a new _array iterator_ that yields `[index, value]` pairs for each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSTransformValue/entries)
   */
  entries(): ArrayIterator<[number, CSSTransformComponent]>;

  /**
   * The `keys()` method of the `CSSTransformValue` interface returns a new _array iterator_ that yields the index of each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSTransformValue/keys)
   */
  keys(): ArrayIterator<number>;

  /**
   * The `values()` method of the `CSSTransformValue` interface returns a new _array iterator_ that yields each item in the object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSTransformValue/values)
   */
  values(): ArrayIterator<CSSTransformComponent>;

  /**
   * Prototype shared by instances of `CSSTransformValue`. Use it to inspect the instance API.
   */
  static prototype: CSSTransformValue;

  /**
   * Construct an instance with `new CSSTransformValue(transforms)`.
   *
   * The **`CSSTransformValue`** interface of the CSS Typed Object Model API represents transform-list values as used by the CSS transform property.
   */
  constructor(transforms: CSSTransformComponent[]);
}
