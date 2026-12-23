/**
 * The **`MediaDeviceInfo`** interface of the Media Capture and Streams API contains information that describes a single media input or output device. Available only in secure contexts.
 */
declare class MediaDeviceInfo {

  /**
   * The **`deviceId`** read-only property of the MediaDeviceInfo interface returns a string that is an identifier for the represented device and is persisted across sessions.
   */
  deviceId: string;

  /**
   * The **`groupId`** read-only property of the MediaDeviceInfo interface returns a string that is a group identifier.
   */
  groupId: string;

  /**
   * The **`kind`** read-only property of the MediaDeviceInfo interface returns an enumerated value, that is either "videoinput", "audioinput" or "audiooutput".
   */
  kind: MediaDeviceKind;

  /**
   * The **`label`** read-only property of the MediaDeviceInfo interface returns a string describing this device (for example "External USB Webcam").
   */
  label: string;

  /**
   * The **`toJSON()`** method of the MediaDeviceInfo interface is a serializer; it returns a JSON representation of the MediaDeviceInfo object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `MediaDeviceInfo`. Use it to inspect the instance API.
   */
  static prototype: MediaDeviceInfo;

  /**
   * Construct an instance with `new MediaDeviceInfo()`.
   *
   * The **`MediaDeviceInfo`** interface of the Media Capture and Streams API contains information that describes a single media input or output device. Available only in secure contexts.
   */
  constructor();
}
