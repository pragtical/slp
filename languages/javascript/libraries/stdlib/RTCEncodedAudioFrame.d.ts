/**
 * The **`RTCEncodedAudioFrame`** of the WebRTC API represents an encoded audio frame in the WebRTC receiver or sender pipeline, which may be modified using a WebRTC Encoded Transform.
 */
declare class RTCEncodedAudioFrame {

  /**
   * The **`data`** property of the RTCEncodedAudioFrame interface returns a buffer containing the data for an encoded frame.
   */
  data: ArrayBuffer;

  /**
   * The **`timestamp`** read-only property of the RTCEncodedAudioFrame interface indicates the time at which frame sampling started.
   */
  timestamp: number;

  /**
   * The **`getMetadata()`** method of the RTCEncodedAudioFrame interface returns an object containing the metadata associated with the frame.
   */
  getMetadata(): RTCEncodedAudioFrameMetadata;

  /**
   * Prototype shared by instances of `RTCEncodedAudioFrame`. Use it to inspect the instance API.
   */
  static prototype: RTCEncodedAudioFrame;

  /**
   * Construct an instance with `new RTCEncodedAudioFrame()`.
   *
   * The **`RTCEncodedAudioFrame`** of the WebRTC API represents an encoded audio frame in the WebRTC receiver or sender pipeline, which may be modified using a WebRTC Encoded Transform.
   */
  constructor();
}
