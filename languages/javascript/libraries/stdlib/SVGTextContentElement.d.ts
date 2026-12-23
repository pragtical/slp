/**
 * The **`SVGTextContentElement`** interface is implemented by elements that support rendering child text content. It is inherited by various text-related interfaces, such as SVGTextElement, SVGTSpanElement, and SVGTextPathElement.
 */
declare class SVGTextContentElement extends SVGGraphicsElement {

  /**
   * The **`lengthAdjust`** read-only property of the SVGTextContentElement interface reflects the lengthAdjust attribute of the given element. It takes one of the LENGTHADJUST_* constants defined on this interface.
   */
  lengthAdjust: SVGAnimatedEnumeration;

  /**
   * The **`textLength`** read-only property of the SVGTextContentElement interface reflects the textLength attribute of the given element.
   */
  textLength: SVGAnimatedLength;

  /**
   * The **`getCharNumAtPosition()`** method of the SVGTextContentElement interface represents the character which caused a text glyph to be rendered at a given position in the coordinate system. Because the relationship between characters and glyphs is not one-to-one, only the first character of the relevant typographic character is returned.
   */
  getCharNumAtPosition(point?: DOMPointInit): number;

  /**
   * The **`getComputedTextLength()`** method of the SVGTextContentElement interface represents the computed length for the text within the element.
   */
  getComputedTextLength(): number;

  /**
   * The **`getEndPositionOfChar()`** method of the SVGTextContentElement interface returns the trailing position of a typographic character after text layout has been performed.
   */
  getEndPositionOfChar(charnum: number): DOMPoint;

  /**
   * The **`getExtentOfChar()`** method of the SVGTextContentElement interface the represents computed tight bounding box of the glyph cell that corresponds to a given typographic character.
   */
  getExtentOfChar(charnum: number): DOMRect;

  /**
   * The **`getNumberOfChars()`** method of the SVGTextContentElement interface represents the total number of addressable characters available for rendering within the current element, regardless of whether they will be rendered.
   */
  getNumberOfChars(): number;

  /**
   * The **`getRotationOfChar()`** method of the SVGTextContentElement interface the represents the rotation of a typographic character.
   */
  getRotationOfChar(charnum: number): number;

  /**
   * The **`getStartPositionOfChar()`** method of the SVGTextContentElement interface returns the position of a typographic character after text layout has been performed.
   */
  getStartPositionOfChar(charnum: number): DOMPoint;

  /**
   * The **`getSubStringLength()`** method of the SVGTextContentElement interface represents the computed length of the formatted text advance distance for a substring of text within the element.
   */
  getSubStringLength(charnum: number, nchars: number): number;

  /**
   * Select sub string on `SVGTextContentElement`. Invoke on an existing instance.
   */
  selectSubString(charnum: number, nchars: number): void;

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  LENGTHADJUST_UNKNOWN: 0;

  /**
   * Corresponds to the value `spacing`.
   */
  LENGTHADJUST_SPACING: 1;

  /**
   * Corresponds to the value `spacingAndGlyphs`.
   */
  LENGTHADJUST_SPACINGANDGLYPHS: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGTextContentElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGTextContentElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGTextContentElement`. Use it to inspect the instance API.
   */
  static prototype: SVGTextContentElement;

  /**
   * Construct an instance with `new SVGTextContentElement()`.
   *
   * The **`SVGTextContentElement`** interface is implemented by elements that support rendering child text content. It is inherited by various text-related interfaces, such as SVGTextElement, SVGTSpanElement, and SVGTextPathElement.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static LENGTHADJUST_UNKNOWN: 0;

  /**
   * Corresponds to the value `spacing`.
   */
  static LENGTHADJUST_SPACING: 1;

  /**
   * Corresponds to the value `spacingAndGlyphs`.
   */
  static LENGTHADJUST_SPACINGANDGLYPHS: 2;
}
