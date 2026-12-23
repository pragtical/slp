/**
 * The **`HighlightRegistry`** interface of the CSS Custom Highlight API is used to register Highlight objects to be styled using the API. It is accessed via CSS.highlights.
 */
declare class HighlightRegistry extends Map {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: Highlight, key: string, parent: HighlightRegistry) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `HighlightRegistry`. Use it to inspect the instance API.
   */
  static prototype: HighlightRegistry;

  /**
   * Construct an instance with `new HighlightRegistry()`.
   *
   * The **`HighlightRegistry`** interface of the CSS Custom Highlight API is used to register Highlight objects to be styled using the API. It is accessed via CSS.highlights.
   */
  constructor();
}
