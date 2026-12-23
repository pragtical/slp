/**
 * Element CSS inline style interface. Members include `attributeStyleMap`.
 */
declare class ElementCSSInlineStyle {

  /**
   * The `attributeStyleMap` read-only property of the `HTMLElement` interface returns a live `StylePropertyMap` object that contains a list of style properties of the element that are defined in the element's inline `style` attribute, or assigned using the `style` property of the `HTMLElement` interface via script.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/attributeStyleMap)
   */
  attributeStyleMap: StylePropertyMap;

  /**
   * The read-only `style` property of the `HTMLElement` interface returns the _inline_ `style` of an element in the form of a live `CSSStyleProperties` object. This object can be used to get and set the inline styles of an element.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/style)
   */
  style: CSSStyleDeclaration;
}
