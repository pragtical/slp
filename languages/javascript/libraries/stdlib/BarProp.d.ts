/**
 * The **`BarProp`** interface of the Document Object Model represents the web browser user interface elements that are exposed to scripts in web pages. Each of the following interface elements are represented by a BarProp object.
 */
declare class BarProp {

  /**
   * The **`visible`** read-only property of the BarProp interface returns true if the user interface element it represents is visible.
   */
  visible: boolean;

  /**
   * Prototype shared by instances of `BarProp`. Use it to inspect the instance API.
   */
  static prototype: BarProp;

  /**
   * Construct an instance with `new BarProp()`.
   *
   * The **`BarProp`** interface of the Document Object Model represents the web browser user interface elements that are exposed to scripts in web pages. Each of the following interface elements are represented by a BarProp object.
   */
  constructor();
}
