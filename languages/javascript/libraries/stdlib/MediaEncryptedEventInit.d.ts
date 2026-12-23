/**
 * Pass an options object to `new MediaEncryptedEvent()`. Supported fields include `initData` and `initDataType`.
 */
declare class MediaEncryptedEventInit extends EventInit {

  /**
   * Set the initial `initData` value for `MediaEncryptedEvent`. The read-only `initData` property of the `MediaKeyMessageEvent` returns the initialization data contained in this event, if any.
   */
  initData: ArrayBuffer | null;

  /**
   * A string with the type of the initialization data contained in this object
   */
  initDataType: string;
}
