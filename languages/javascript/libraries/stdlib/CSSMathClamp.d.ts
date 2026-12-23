/**
 * The `CSSMathClamp` interface of the CSS Typed Object Model API represents the CSS `clamp()` function.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSMathClamp)
 */
declare class CSSMathClamp extends CSSMathValue {

  /**
   * The `lower` read-only property of the `CSSMathClamp` interface returns a `CSSNumericValue` object representing its minimum value.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSMathClamp/lower)
   */
  lower: CSSNumericValue;

  /**
   * The `upper` read-only property of the `CSSMathClamp` interface returns a `CSSNumericValue` object representing its maximum value.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSMathClamp/upper)
   */
  upper: CSSNumericValue;

  /**
   * The `value` read-only property of the `CSSMathClamp` interface returns a `CSSNumericValue` instance representing its preferred value.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSMathClamp/value)
   */
  value: CSSNumericValue;

  /**
   * Prototype shared by instances of `CSSMathClamp`. Use it to inspect the instance API.
   */
  static prototype: CSSMathClamp;

  /**
   * Construct an instance with `new CSSMathClamp(lower, value, upper)`.
   */
  constructor(lower: CSSNumberish, value: CSSNumberish, upper: CSSNumberish);
}
