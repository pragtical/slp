/**
 * The **`MediaKeySystemAccess`** interface of the Encrypted Media Extensions API provides access to a Key System for decryption and/or a content protection provider. You can request an instance of this object using the Navigator.requestMediaKeySystemAccess() method. Available only in secure contexts.
 */
declare class MediaKeySystemAccess {

  /**
   * The **`keySystem`** read-only property of the MediaKeySystemAccess interface returns a string identifying the key system being used.
   */
  keySystem: string;

  /**
   * The **`MediaKeySystemAccess.createMediaKeys()`** method returns a Promise that resolves to a new MediaKeys object.
   */
  createMediaKeys(): Promise<MediaKeys>;

  /**
   * The **`getConfiguration()`** method of the MediaKeySystemAccess interface returns an object with the supported combination of the following configuration options:
   */
  getConfiguration(): MediaKeySystemConfiguration;

  /**
   * Prototype shared by instances of `MediaKeySystemAccess`. Use it to inspect the instance API.
   */
  static prototype: MediaKeySystemAccess;

  /**
   * Construct an instance with `new MediaKeySystemAccess()`.
   *
   * The **`MediaKeySystemAccess`** interface of the Encrypted Media Extensions API provides access to a Key System for decryption and/or a content protection provider. You can request an instance of this object using the Navigator.requestMediaKeySystemAccess() method. Available only in secure contexts.
   */
  constructor();
}
