/**
 * The `CSSStyleDeclaration` interface is the base class for objects that represent CSS declaration blocks with different supported sets of CSS style information:
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CSSStyleDeclaration)
 */
declare class CSSStyleDeclaration extends CSSStyleProperties {

  /**
   * Prototype shared by instances of `CSSStyleDeclaration`. Use it to inspect the instance API.
   */
  static prototype: CSSStyleDeclaration;

  /**
   * Construct an instance with `new CSSStyleDeclaration()`.
   */
  constructor();
}
