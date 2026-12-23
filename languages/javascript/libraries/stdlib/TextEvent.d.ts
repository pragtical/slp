/**
 * The **`TextEvent`** interface is a legacy UI event interface for reporting changes to text UI elements.
 */
declare class TextEvent extends UIEvent {

  /**
   * The **`data`** read-only property of the TextEvent interface returns the last character added to the input element.
   */
  data: string;

  /**
   * The **`initTextEvent`**Event() method of the TextEvent interface initializes the value of a TextEvent after it has been created.
   */
  initTextEvent(type: string, bubbles?: boolean, cancelable?: boolean, view?: Window | null, data?: string): void;

  /**
   * Prototype shared by instances of `TextEvent`. Use it to inspect the instance API.
   */
  static prototype: TextEvent;

  /**
   * Construct an instance with `new TextEvent()`.
   *
   * The **`TextEvent`** interface is a legacy UI event interface for reporting changes to text UI elements.
   */
  constructor();
}
