/**
 * The **`MediaKeyMessageEvent`** interface of the Encrypted Media Extensions API contains the content and related data when the content decryption module generates a message for the session. Available only in secure contexts.
 */
declare class MediaKeyMessageEvent extends Event {

  /**
   * The **`MediaKeyMessageEvent.message`** read-only property returns an ArrayBuffer with a message from the content decryption module. Messages vary by key system.
   */
  message: ArrayBuffer;

  /**
   * The **`MediaKeyMessageEvent.messageType`** read-only property indicates the type of message. It may be one of license-request, license-renewal, license-release, or individualization-request.
   */
  messageType: MediaKeyMessageType;

  /**
   * Prototype shared by instances of `MediaKeyMessageEvent`. Use it to inspect the instance API.
   */
  static prototype: MediaKeyMessageEvent;

  /**
   * Construct an instance with `new MediaKeyMessageEvent(type, eventInitDict)`.
   *
   * The **`MediaKeyMessageEvent`** interface of the Encrypted Media Extensions API contains the content and related data when the content decryption module generates a message for the session. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict: MediaKeyMessageEventInit);
}
