/**
 * The **`MediaKeys`** interface of Encrypted Media Extensions API represents a set of keys that an associated HTMLMediaElement can use for decryption of media data during playback. Available only in secure contexts.
 */
declare class MediaKeys {

  /**
   * The **`createSession()`** method of the MediaKeys interface returns a new MediaKeySession object, which represents a context for message exchange with a content decryption module (CDM).
   */
  createSession(sessionType?: MediaKeySessionType): MediaKeySession;

  /**
   * The **`getStatusForPolicy()`** method of the MediaKeys interface is used to check whether the Content Decryption Module (CDM) would allow the presentation of encrypted media data using the keys, based on the specified policy requirements.
   */
  getStatusForPolicy(policy?: MediaKeysPolicy): Promise<MediaKeyStatus>;

  /**
   * The **`setServerCertificate()`** method of the MediaKeys interface provides a server certificate to be used to encrypt messages to the license server.
   */
  setServerCertificate(serverCertificate: BufferSource): Promise<boolean>;

  /**
   * Prototype shared by instances of `MediaKeys`. Use it to inspect the instance API.
   */
  static prototype: MediaKeys;

  /**
   * Construct an instance with `new MediaKeys()`.
   *
   * The **`MediaKeys`** interface of Encrypted Media Extensions API represents a set of keys that an associated HTMLMediaElement can use for decryption of media data during playback. Available only in secure contexts.
   */
  constructor();
}
