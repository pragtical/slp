/**
 * The **`BeforeUnloadEvent`** interface represents the event object for the beforeunload event, which is fired when the current window, contained document, and associated resources are about to be unloaded.
 */
declare class BeforeUnloadEvent extends Event {

  /**
   * The **`returnValue`** property of the BeforeUnloadEvent interface, when set to a truthy value, triggers a browser-generated confirmation dialog asking users to confirm if they really want to leave the page when they try to close or reload it, or navigate somewhere else. This is intended to help prevent loss of unsaved data.
   */
  returnValue: any;

  /**
   * Prototype shared by instances of `BeforeUnloadEvent`. Use it to inspect the instance API.
   */
  static prototype: BeforeUnloadEvent;

  /**
   * Construct an instance with `new BeforeUnloadEvent()`.
   *
   * The **`BeforeUnloadEvent`** interface represents the event object for the beforeunload event, which is fired when the current window, contained document, and associated resources are about to be unloaded.
   */
  constructor();
}
