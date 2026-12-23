/**
 * Shadow root event map interface. Pass to `ShadowRoot.addEventListener()` and `ShadowRoot.removeEventListener()`.
 */
declare class ShadowRootEventMap {

  /**
   * The `slotchange` event supplies a `Event` to a listener registered for this name.
   */
  slotchange: Event;
}
