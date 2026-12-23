/**
 * Element content editable interface. Members include `contentEditable`, `enterKeyHint`, `inputMode` and `isContentEditable`.
 */
declare class ElementContentEditable {

  /**
   * The `contentEditable` property of the `HTMLElement` interface specifies whether or not the element is editable.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/contentEditable)
   */
  contentEditable: string;

  /**
   * The `enterKeyHint` property is an enumerated property defining what action label (or icon) to present for the enter key on virtual keyboards. It reflects the `enterkeyhint` HTML global attribute and is an enumerated property, only accepting the following values as a string:
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/enterKeyHint)
   */
  enterKeyHint: string;

  /**
   * The `HTMLElement` property `inputMode` reflects the value of the element's `inputmode` attribute.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/inputMode)
   */
  inputMode: string;

  /**
   * The `HTMLElement.isContentEditable` read-only property returns a boolean value that is `true` if the contents of the element are editable; otherwise it returns `false`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/isContentEditable)
   */
  isContentEditable: boolean;
}
