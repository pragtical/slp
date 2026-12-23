/**
 * Source buffer list event map interface. Pass to `SourceBufferList.addEventListener()` and `SourceBufferList.removeEventListener()`.
 */
declare class SourceBufferListEventMap {

  /**
   * The `addsourcebuffer` event supplies a `Event` to a listener registered for this name.
   */
  addsourcebuffer: Event;

  /**
   * The `removesourcebuffer` event supplies a `Event` to a listener registered for this name.
   */
  removesourcebuffer: Event;
}
