/**
 * The **`MediaEncryptedEvent`** interface of the Encrypted Media Extensions API contains the information associated with an encrypted event sent to a HTMLMediaElement when some initialization data is encountered in the media.
 */
declare class MediaEncryptedEvent extends Event {

  /**
   * The read-only **`initData`** property of the MediaKeyMessageEvent returns the initialization data contained in this event, if any.
   */
  initData: ArrayBuffer | null;

  /**
   * The read-only **`initDataType`** property of the MediaKeyMessageEvent returns a case-sensitive string describing the type of the initialization data associated with this event.
   */
  initDataType: string;

  /**
   * Prototype shared by instances of `MediaEncryptedEvent`. Use it to inspect the instance API.
   */
  static prototype: MediaEncryptedEvent;

  /**
   * Construct an instance with `new MediaEncryptedEvent(type, eventInitDict)`.
   *
   * The **`MediaEncryptedEvent`** interface of the Encrypted Media Extensions API contains the information associated with an encrypted event sent to a HTMLMediaElement when some initialization data is encountered in the media.
   */
  constructor(type: string, eventInitDict?: MediaEncryptedEventInit);
}
