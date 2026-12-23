/**
 * Document or shadow root interface. Members include `activeElement`, `adoptedStyleSheets`, `customElementRegistry` and `fullscreenElement`.
 */
declare class DocumentOrShadowRoot {

  /**
   * Returns the deepest element in the document through which or to which key events are being routed. This is, roughly speaking, the focused element in the document.
   */
  activeElement: Element | null;

  /**
   * The `adoptedStyleSheets` property of the `Document` interface is used for setting an array of constructed stylesheets to be used by the document.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/adoptedStyleSheets)
   */
  adoptedStyleSheets: CSSStyleSheet[];

  /**
   * A `CustomElementRegistry` that sets the Scoped custom element registry of a custom element.
   */
  customElementRegistry: CustomElementRegistry | null;

  /**
   * Returns document's fullscreen element.
   */
  fullscreenElement: Element | null;

  /**
   * Required picture in picture element for `DocumentOrShadowRoot`. Supply the field as `pictureInPictureElement: Element | null`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/pictureInPictureElement)
   */
  pictureInPictureElement: Element | null;

  /**
   * The `pointerLockElement` read-only property of the `Document` interface provides the element set as the target for mouse events while the pointer is locked. It is `null` if lock is pending, pointer is unlocked, or the target is in another document.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/pointerLockElement)
   */
  pointerLockElement: Element | null;

  /**
   * Required style sheets for `DocumentOrShadowRoot`. Supply the field as `styleSheets: StyleSheetList`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/styleSheets)
   */
  styleSheets: StyleSheetList;

  /**
   * Element from point on `DocumentOrShadowRoot`. Returns `Element | null`.
   */
  elementFromPoint(x: number, y: number): Element | null;

  /**
   * Elements from point on `DocumentOrShadowRoot`. Returns `Element[]`.
   */
  elementsFromPoint(x: number, y: number): Element[];

  /**
   * The `getAnimations()` method of the `Document` interface returns an array of all `Animation` objects currently in effect whose target elements are descendants of the document. This array includes CSS Animations, CSS Transitions, and Web Animations.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/getAnimations)
   */
  getAnimations(): Animation[];
}
