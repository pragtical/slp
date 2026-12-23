/**
 * The **`RTCRtpSender`** interface provides the ability to control and obtain details about how a particular MediaStreamTrack is encoded and sent to a remote peer.
 */
declare class RTCRtpSender {

  /**
   * The read-only **`dtmf`** property on the RTCRtpSender interface returns a RTCDTMFSender object which can be used to send DTMF tones over the RTCPeerConnection. See Using DTMF for details on how to make use of the returned RTCDTMFSender object.
   */
  dtmf: RTCDTMFSender | null;

  /**
   * The **`track`** read-only property of the RTCRtpSender interface returns the MediaStreamTrack which is being handled by the RTCRtpSender.
   */
  track: MediaStreamTrack | null;

  /**
   * The **`transform`** property of the RTCRtpSender object is used to insert a transform stream (TransformStream) running in a worker thread into the sender pipeline. This allows stream transforms to be applied to encoded video and audio frames after they are output by a codec, and before they are sent.
   */
  transform: RTCRtpSenderTransform | null;

  /**
   * The read-only **`transport`** property of an RTCRtpSender object provides the RTCDtlsTransport object used to interact with the underlying transport over which the sender is exchanging Real-time Transport Control Protocol (RTCP) packets.
   */
  transport: RTCDtlsTransport | null;

  /**
   * The **`getParameters()`** method of the RTCRtpSender interface returns an object describing the current configuration for how the sender's track will be encoded and transmitted to a remote RTCRtpReceiver.
   */
  getParameters(): RTCRtpSendParameters;

  /**
   * The RTCRtpSender method **`getStats()`** asynchronously requests an RTCStatsReport object which provides statistics about outgoing traffic on the RTCPeerConnection which owns the sender, returning a Promise which is fulfilled when the results are available.
   */
  getStats(): Promise<RTCStatsReport>;

  /**
   * The RTCRtpSender method **`replaceTrack()`** replaces the track currently being used as the sender's source with a new MediaStreamTrack.
   */
  replaceTrack(withTrack: MediaStreamTrack | null): Promise<void>;

  /**
   * The **`setParameters()`** method of the RTCRtpSender interface applies changes the configuration of sender's track, which is the MediaStreamTrack for which the RTCRtpSender is responsible.
   */
  setParameters(parameters: RTCRtpSendParameters, setParameterOptions?: RTCSetParameterOptions): Promise<void>;

  /**
   * The RTCRtpSender method **`setStreams()`** associates the sender's track with the specified MediaStream objects.
   */
  setStreams(...streams: MediaStream[]): void;

  /**
   * Prototype shared by instances of `RTCRtpSender`. Use it to inspect the instance API.
   */
  static prototype: RTCRtpSender;

  /**
   * Construct an instance with `new RTCRtpSender()`.
   *
   * The **`RTCRtpSender`** interface provides the ability to control and obtain details about how a particular MediaStreamTrack is encoded and sent to a remote peer.
   */
  constructor();

  /**
   * The static method **`RTCRtpSender.getCapabilities()`** returns an object describing the codec and header extension capabilities supported by the RTCRtpSender.
   */
  static getCapabilities(kind: string): RTCRtpCapabilities | null;
}
