/**
 * The **`FocusEvent`** interface represents focus-related events, including focus, blur, focusin, and focusout.
 */
declare class FocusEvent extends UIEvent {

  /**
   * The **`relatedTarget`** read-only property of the FocusEvent interface is the secondary target, depending on the type of event:
   */
  relatedTarget: EventTarget | null;

  /**
   * Prototype shared by instances of `FocusEvent`. Use it to inspect the instance API.
   */
  static prototype: FocusEvent;

  /**
   * Construct an instance with `new FocusEvent(type, eventInitDict)`.
   *
   * The **`FocusEvent`** interface represents focus-related events, including focus, blur, focusin, and focusout.
   */
  constructor(type: string, eventInitDict?: FocusEventInit);
}
