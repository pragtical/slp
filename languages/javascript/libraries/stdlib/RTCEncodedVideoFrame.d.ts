/**
 * The **`RTCEncodedVideoFrame`** of the WebRTC API represents an encoded video frame in the WebRTC receiver or sender pipeline, which may be modified using a WebRTC Encoded Transform.
 */
declare class RTCEncodedVideoFrame {

  /**
   * The **`data`** property of the RTCEncodedVideoFrame interface returns a buffer containing the frame data.
   */
  data: ArrayBuffer;

  /**
   * The **`timestamp`** read-only property of the RTCEncodedVideoFrame interface indicates the time at which frame sampling started.
   */
  timestamp: number;

  /**
   * The **`type`** read-only property of the RTCEncodedVideoFrame interface indicates whether this frame is a key frame, delta frame, or empty frame.
   */
  type: EncodedVideoChunkType;

  /**
   * The **`getMetadata()`** method of the RTCEncodedVideoFrame interface returns an object containing the metadata associated with the frame.
   */
  getMetadata(): RTCEncodedVideoFrameMetadata;

  /**
   * Prototype shared by instances of `RTCEncodedVideoFrame`. Use it to inspect the instance API.
   */
  static prototype: RTCEncodedVideoFrame;

  /**
   * Construct an instance with `new RTCEncodedVideoFrame()`.
   *
   * The **`RTCEncodedVideoFrame`** of the WebRTC API represents an encoded video frame in the WebRTC receiver or sender pipeline, which may be modified using a WebRTC Encoded Transform.
   */
  constructor();
}
