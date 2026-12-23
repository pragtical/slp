/**
 * The WebRTC interface **`RTCRtpTransceiver`** describes a permanent pairing of an RTCRtpSender and an RTCRtpReceiver, along with some shared state.
 */
declare class RTCRtpTransceiver {

  /**
   * The read-only RTCRtpTransceiver property **`currentDirection`** is a string which indicates the current negotiated directionality of the transceiver.
   */
  currentDirection: RTCRtpTransceiverDirection | null;

  /**
   * The RTCRtpTransceiver property **`direction`** is a string that indicates the transceiver's preferred directionality.
   */
  direction: RTCRtpTransceiverDirection;

  /**
   * The read-only RTCRtpTransceiver interface's **`mid`** property specifies the negotiated media ID (mid) which the local and remote peers have agreed upon to uniquely identify the stream's pairing of sender and receiver.
   */
  mid: string | null;

  /**
   * The read-only **`receiver`** property of WebRTC's RTCRtpTransceiver interface indicates the RTCRtpReceiver responsible for receiving and decoding incoming media data for the transceiver's stream.
   */
  receiver: RTCRtpReceiver;

  /**
   * The read-only **`sender`** property of WebRTC's RTCRtpTransceiver interface indicates the RTCRtpSender responsible for encoding and sending outgoing media data for the transceiver's stream.
   */
  sender: RTCRtpSender;

  /**
   * The **`setCodecPreferences()`** method of the RTCRtpTransceiver interface is used to set the codecs that the transceiver allows for decoding received data, in order of decreasing preference.
   */
  setCodecPreferences(codecs: RTCRtpCodec[]): void;

  /**
   * The **`stop()`** method in the RTCRtpTransceiver interface permanently stops the transceiver by stopping both the associated RTCRtpSender and RTCRtpReceiver.
   */
  stop(): void;

  /**
   * The **`setCodecPreferences()`** method of the RTCRtpTransceiver interface is used to set the codecs that the transceiver allows for decoding received data, in order of decreasing preference.
   */
  setCodecPreferences(codecs: Iterable<RTCRtpCodec>): void;

  /**
   * Prototype shared by instances of `RTCRtpTransceiver`. Use it to inspect the instance API.
   */
  static prototype: RTCRtpTransceiver;

  /**
   * Construct an instance with `new RTCRtpTransceiver()`.
   *
   * The WebRTC interface **`RTCRtpTransceiver`** describes a permanent pairing of an RTCRtpSender and an RTCRtpReceiver, along with some shared state.
   */
  constructor();
}
