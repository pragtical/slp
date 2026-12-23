/**
 * Pass an options object to `new SubmitEvent()`. Supported fields include `submitter`.
 */
declare class SubmitEventInit extends EventInit {

  /**
   * An `HTMLElement` object that is the submit button that triggered the form submission.
   */
  submitter: HTMLElement | null;
}
