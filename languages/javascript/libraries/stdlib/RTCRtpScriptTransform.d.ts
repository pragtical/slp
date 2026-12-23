/**
 * The **`RTCRtpScriptTransform`** interface of the WebRTC API is used to insert a WebRTC Encoded Transform (a TransformStream running in a worker thread) into the WebRTC sender and receiver pipelines.
 */
declare class RTCRtpScriptTransform {

  /**
   * Prototype shared by instances of `RTCRtpScriptTransform`. Use it to inspect the instance API.
   */
  static prototype: RTCRtpScriptTransform;

  /**
   * Construct an instance with `new RTCRtpScriptTransform(worker, options, transfer)`.
   *
   * The **`RTCRtpScriptTransform`** interface of the WebRTC API is used to insert a WebRTC Encoded Transform (a TransformStream running in a worker thread) into the WebRTC sender and receiver pipelines.
   */
  constructor(worker: Worker, options?: any, transfer?: any[]);
}
