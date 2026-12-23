/**
 * The `RTCIceCandidatePairStats` dictionary of the WebRTC API is used to report statistics that provide insight into the quality and performance of an `RTCPeerConnection` while connected and configured as described by the specified pair of `ICE` candidates.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats)
 */
declare class RTCIceCandidatePairStats extends RTCStats {

  /**
   * The `availableIncomingBitrate` property of the `RTCIceCandidatePairStats` dictionary indicates the available inbound capacity of the network connection represented by the candidate pair. The higher the value, the more bandwidth you can assume is available for incoming data.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/availableIncomingBitrate)
   */
  availableIncomingBitrate: number;

  /**
   * The `availableOutgoingBitrate` property of the `RTCIceCandidatePairStats` dictionary indicates the available outbound capacity of the network connection represented by the candidate pair. The higher the value, the more bandwidth you can assume is available for outgoing data.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/availableOutgoingBitrate)
   */
  availableOutgoingBitrate: number;

  /**
   * The `bytesDiscardedOnSend` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of bytes discarded due to socket errors.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/bytesDiscardedOnSend)
   */
  bytesDiscardedOnSend: number;

  /**
   * The `bytesReceived` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of received payload bytes that have been received so far on the connection described by the candidate pair.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/bytesReceived)
   */
  bytesReceived: number;

  /**
   * The `bytesSent` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of payload bytes that have been sent so far on the connection described by the candidate pair.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/bytesSent)
   */
  bytesSent: number;

  /**
   * The `consentRequestsSent` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of consent requests sent on this candidate pair.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/consentRequestsSent)
   */
  consentRequestsSent: number;

  /**
   * The `currentRoundTripTime` property of the `RTCIceCandidatePairStats` dictionary indicates the number of seconds it takes for data to be sent by this peer to the remote peer and back over the connection described by this pair of `ICE` candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/currentRoundTripTime)
   */
  currentRoundTripTime: number;

  /**
   * The `lastPacketReceivedTimestamp` property of the `RTCIceCandidatePairStats` dictionary indicates the time at which the connection described by the candidate pair last received a packet.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/lastPacketReceivedTimestamp)
   */
  lastPacketReceivedTimestamp: DOMHighResTimeStamp;

  /**
   * The `lastPacketSentTimestamp` property of the `RTCIceCandidatePairStats` dictionary indicates the time at which the connection described by the candidate pair last sent a packet, not including `STUN` packets.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/lastPacketSentTimestamp)
   */
  lastPacketSentTimestamp: DOMHighResTimeStamp;

  /**
   * The `localCandidateId` property of the `RTCIceCandidatePairStats` dictionary is a string that uniquely identifies the local `ICE` candidate which was analyzed to generate the `RTCIceCandidateStats` used to compute the statistics for this pair of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/localCandidateId)
   */
  localCandidateId: string;

  /**
   * The `nominated` property of the `RTCIceCandidatePairStats` dictionary specifies whether or not the candidate pair described by the underlying `RTCIceCandidatePair` has been nominated to be used as the configuration for the WebRTC connection.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/nominated)
   */
  nominated: boolean;

  /**
   * The `packetsDiscardedOnSend` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of packets discarded due to socket errors
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/packetsDiscardedOnSend)
   */
  packetsDiscardedOnSend: number;

  /**
   * The `packetsReceived` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of packets received on the candidate pair.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/packetsReceived)
   */
  packetsReceived: number;

  /**
   * The `packetsSent` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of packets sent on the candidate pair.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/packetsSent)
   */
  packetsSent: number;

  /**
   * The `remoteCandidateId` property of the `RTCIceCandidatePairStats` dictionary uniquely identifies the remote `ICE` candidate which was analyzed to generate the `RTCIceCandidateStats` used to compute the statistics for this pair of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/remoteCandidateId)
   */
  remoteCandidateId: string;

  /**
   * The `requestsReceived` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of `STUN` connectivity check requests that have been received so far on the connection described by this pairing of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/requestsReceived)
   */
  requestsReceived: number;

  /**
   * The `requestsSent` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of `STUN` connectivity check requests that have been sent so far on the connection described by this pair of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/requestsSent)
   */
  requestsSent: number;

  /**
   * The `responsesReceived` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of `STUN` connectivity check responses that have been received on the connection described by this pair of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/responsesReceived)
   */
  responsesReceived: number;

  /**
   * The `responsesSent` property of the `RTCIceCandidatePairStats` dictionary indicates the total number of `STUN` connectivity check responses that have been sent so far on the connection described by this pair of candidates.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/responsesSent)
   */
  responsesSent: number;

  /**
   * The `state` property of the `RTCIceCandidatePairStats` dictionary indicates the state of the [checklist](#ice_check_lists) of which the candidate pair is a member.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/state)
   */
  state: RTCStatsIceCandidatePairState;

  /**
   * The `totalRoundTripTime` property of the `RTCIceCandidatePairStats` dictionary indicates the total time that has elapsed between sending `STUN` requests and receiving the responses, for all such requests that have been made so far on the pair of candidates described by this `RTCIceCandidatePairStats` object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/totalRoundTripTime)
   */
  totalRoundTripTime: number;

  /**
   * The `transportId` property of the `RTCIceCandidatePairStats` dictionary uniquely identifies the `RTCIceTransport` object that was inspected to obtain the transport-related statistics contained in the stats object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceCandidatePairStats/transportId)
   */
  transportId: string;
}
