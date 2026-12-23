/**
 * Extends `RTCEncodedFrameMetadata` with rtc encoded video frame metadata behavior. Returned by `RTCEncodedVideoFrame.getMetadata()`.
 */
declare class RTCEncodedVideoFrameMetadata extends RTCEncodedFrameMetadata {

  /**
   * An `Array` of positive integers indicating the frameIds of frames on which this frame depends.
   */
  dependencies: number[];

  /**
   * A positive integer value indicating the id of this frame.
   */
  frameId: number;

  /**
   * A positive integer indicating the height of the frame.
   */
  height: number;

  /**
   * A positive integer indicating the spatial index of the frame.
   */
  spatialIndex: number;

  /**
   * A positive integer indicating the temporal index of the frame.
   */
  temporalIndex: number;

  /**
   * Timestamp reported in `RTCEncodedVideoFrameMetadata`. Check whether the value is available before using it.
   */
  timestamp: number;

  /**
   * A positive integer indicating the width of the frame.
   */
  width: number;
}
