/**
 * The **`SubmitEvent`** interface defines the object used to represent an HTML form's submit event. This event is fired at the <form> when the form's submit action is invoked.
 */
declare class SubmitEvent extends Event {

  /**
   * The read-only **`submitter`** property found on the SubmitEvent interface specifies the submit button or other element that was invoked to cause the form to be submitted.
   */
  submitter: HTMLElement | null;

  /**
   * Prototype shared by instances of `SubmitEvent`. Use it to inspect the instance API.
   */
  static prototype: SubmitEvent;

  /**
   * Construct an instance with `new SubmitEvent(type, eventInitDict)`.
   *
   * The **`SubmitEvent`** interface defines the object used to represent an HTML form's submit event. This event is fired at the <form> when the form's submit action is invoked.
   */
  constructor(type: string, eventInitDict?: SubmitEventInit);
}
