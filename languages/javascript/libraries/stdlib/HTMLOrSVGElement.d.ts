/**
 * HTML or svg element interface. Members include `autofocus`, `dataset`, `nonce` and `tabIndex`.
 */
declare class HTMLOrSVGElement {

  /**
   * Reflects the `autofocus` setting for the legacy `<orsvg>` element. Prefer modern HTML and CSS for new documents.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/autofocus)
   */
  autofocus: boolean;

  /**
   * The `dataset` read-only property of the `HTMLElement` interface provides read/write access to custom data attributes (`data-*`) on elements. It exposes a map of strings (`DOMStringMap`) with an entry for each `data-*` attribute.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dataset)
   */
  dataset: DOMStringMap;

  /**
   * The `nonce` property of the `HTMLElement` interface returns the cryptographic number used once that is used by Content Security Policy to determine whether a given fetch will be allowed to proceed.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/nonce)
   */
  nonce: string;

  /**
   * The `tabIndex` property of the `HTMLElement` interface represents the tab order of the current element.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/tabIndex)
   */
  tabIndex: number;

  /**
   * The `HTMLElement.blur()` method removes keyboard focus from the current element.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/blur)
   */
  blur(): void;

  /**
   * The `HTMLElement.focus()` method sets focus on the specified element, if it can be focused. The focused element is the element that will receive keyboard and similar events by default.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/focus)
   */
  focus(options?: FocusOptions): void;
}
