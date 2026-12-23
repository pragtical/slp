/**
 * Video frame callback metadata interface. Members include `captureTime`, `expectedDisplayTime`, `height` and `mediaTime`.
 */
declare class VideoFrameCallbackMetadata {

  /**
   * A `DOMHighResTimeStamp` indicating the capture time of the frame relative to `Performance.timeOrigin`.
   */
  captureTime: DOMHighResTimeStamp;

  /**
   * A `DOMHighResTimeStamp` representing the time when the browser expects the frame to be visible.
   */
  expectedDisplayTime: DOMHighResTimeStamp;

  /**
   * The height of the frame.
   */
  height: number;

  /**
   * Media time reported in `VideoFrameCallbackMetadata`. Read it as `number`.
   */
  mediaTime: number;

  /**
   * A `DOMHighResTimeStamp` representing the time when the browser submitted the frame for composition.
   */
  presentationTime: DOMHighResTimeStamp;

  /**
   * A number representing the number of frames submitted for composition so far alongside the current callback.
   */
  presentedFrames: number;

  /**
   * A number, in seconds, representing the duration between the submission of the encoded packet with the same presentation timestamp as this frame to the decoder (i.e., the `mediaTime`) and the decoded frame being ready for presentation.
   */
  processingDuration: number;

  /**
   * Receive time reported in `VideoFrameCallbackMetadata`. Check whether the value is available before using it.
   */
  receiveTime: DOMHighResTimeStamp;

  /**
   * The RTP timestamp of the corresponding encoded frame.
   */
  rtpTimestamp: number;

  /**
   * The width of the frame.
   */
  width: number;
}
