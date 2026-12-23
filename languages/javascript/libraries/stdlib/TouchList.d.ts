/**
 * The **`TouchList`** interface represents a list of contact points on a touch surface. For example, if the user has three fingers on the touch surface (such as a screen or trackpad), the corresponding TouchList object would have one Touch object for each finger, for a total of three entries.
 */
declare class TouchList {

  /**
   * The **`length`** read-only property indicates the number of items (touch points) in a given TouchList.
   */
  length: number;

  /**
   * The **`item()`** method returns the Touch object at the specified index in the TouchList.
   */
  item(index: number): Touch | null;

  /**
   * Prototype shared by instances of `TouchList`. Use it to inspect the instance API.
   */
  static prototype: TouchList;

  /**
   * Construct an instance with `new TouchList()`.
   *
   * The **`TouchList`** interface represents a list of contact points on a touch surface. For example, if the user has three fingers on the touch surface (such as a screen or trackpad), the corresponding TouchList object would have one Touch object for each finger, for a total of three entries.
   */
  constructor();
}
