/**
 * The **`RTCRtpReceiver`** interface of the WebRTC API manages the reception and decoding of data for a MediaStreamTrack on an RTCPeerConnection.
 */
declare class RTCRtpReceiver {

  /**
   * The **`jitterBufferTarget`** property of the RTCRtpReceiver interface is a DOMHighResTimeStamp that indicates the application's preferred duration, in milliseconds, for which the jitter buffer should hold media before playing it out.
   */
  jitterBufferTarget: DOMHighResTimeStamp | null;

  /**
   * The **`track`** read-only property of the RTCRtpReceiver interface returns the MediaStreamTrack associated with the current RTCRtpReceiver instance.
   */
  track: MediaStreamTrack;

  /**
   * The **`transform`** property of the RTCRtpReceiver object is used to insert a transform stream (TransformStream) running in a worker thread into the receiver pipeline. This allows stream transforms to be applied to encoded video and audio frames as they arrive from the packetizer (before they are played/rendered).
   */
  transform: RTCRtpReceiverTransform | null;

  /**
   * The read-only **`transport`** property of an RTCRtpReceiver object provides the RTCDtlsTransport object used to interact with the underlying transport over which the receiver is exchanging Real-time Transport Control Protocol (RTCP) packets.
   */
  transport: RTCDtlsTransport | null;

  /**
   * The **`getContributingSources()`** method of the RTCRtpReceiver interface returns an array of objects, each corresponding to one CSRC (contributing source) identifier received by the current RTCRtpReceiver in the last ten seconds.
   */
  getContributingSources(): RTCRtpContributingSource[];

  /**
   * The **`getParameters()`** method of the RTCRtpReceiver interface returns an object describing the current configuration for how the receiver's track is decoded.
   */
  getParameters(): RTCRtpReceiveParameters;

  /**
   * The RTCRtpReceiver method **`getStats()`** asynchronously requests an RTCStatsReport object which provides statistics about incoming traffic on the owning RTCPeerConnection, returning a Promise whose fulfillment handler will be called once the results are available.
   */
  getStats(): Promise<RTCStatsReport>;

  /**
   * The **`getSynchronizationSources()`** method of the RTCRtpReceiver interface returns an array of objects, each corresponding to one SSRC (synchronization source) identifier received by the current RTCRtpReceiver in the last ten seconds.
   */
  getSynchronizationSources(): RTCRtpSynchronizationSource[];

  /**
   * Prototype shared by instances of `RTCRtpReceiver`. Use it to inspect the instance API.
   */
  static prototype: RTCRtpReceiver;

  /**
   * Construct an instance with `new RTCRtpReceiver()`.
   *
   * The **`RTCRtpReceiver`** interface of the WebRTC API manages the reception and decoding of data for a MediaStreamTrack on an RTCPeerConnection.
   */
  constructor();

  /**
   * The static method **`RTCRtpReceiver.getCapabilities()`** returns an object describing the codec and header extension capabilities supported by RTCRtpReceiver objects on the current device.
   */
  static getCapabilities(kind: string): RTCRtpCapabilities | null;
}
