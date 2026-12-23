/**
 * Pass an options object to `new FocusEvent()`. Supported fields include `relatedTarget`.
 */
declare class FocusEventInit extends UIEventInit {

  /**
   * An `EventTarget` representing the secondary target of a `FocusEvent`. It defaults to `null`.
   */
  relatedTarget: EventTarget | null;
}
