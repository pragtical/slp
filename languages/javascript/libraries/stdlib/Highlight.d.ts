/**
 * The **`Highlight`** interface of the CSS Custom Highlight API is used to represent a collection of Range instances to be styled using the API.
 */
declare class Highlight extends Set {

  /**
   * The **`priority`** property of the Highlight interface is a number used to determine which highlight's styles should be used to resolve style conflicts in overlapping parts. Highlights with a higher priority number have preference over those with a lower priority.
   */
  priority: number;

  /**
   * The **`type`** property of the Highlight interface is an enumerated String used to specify the meaning of the highlight. This allows assistive technologies, such as screen readers, to include this meaning when exposing the highlight to users.
   */
  type: HighlightType;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: AbstractRange, key: AbstractRange, parent: Highlight) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `Highlight`. Use it to inspect the instance API.
   */
  static prototype: Highlight;

  /**
   * Construct an instance with `new Highlight(initialRanges)`.
   *
   * The **`Highlight`** interface of the CSS Custom Highlight API is used to represent a collection of Range instances to be styled using the API.
   */
  constructor(...initialRanges: AbstractRange[]);
}
