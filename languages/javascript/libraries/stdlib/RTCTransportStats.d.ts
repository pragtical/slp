/**
 * The `RTCTransportStats` dictionary of the WebRTC API provides information about the transport (`RTCDtlsTransport` and its underlying `RTCIceTransport`) used by a particular candidate pair.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats)
 */
declare class RTCTransportStats extends RTCStats {

  /**
   * The `bytesReceived` property of the `RTCTransportStats` dictionary indicates the total number of payload bytes received on this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/bytesReceived)
   */
  bytesReceived: number;

  /**
   * The `bytesSent` property of the `RTCTransportStats` dictionary indicates the total number of payload bytes sent on this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/bytesSent)
   */
  bytesSent: number;

  /**
   * The `dtlsCipher` property of the `RTCTransportStats` dictionary is a string that indicates the descriptive name of the cipher suite used for the DTLS transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/dtlsCipher)
   */
  dtlsCipher: string;

  /**
   * The `dtlsRole` property of the `RTCTransportStats` dictionary is a string that indicates the role of the associated `RTCPeerConnection` in the DTLS negotiation.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/dtlsRole)
   */
  dtlsRole: RTCDtlsRole;

  /**
   * The `dtlsState` property of the `RTCTransportStats` dictionary is a string that indicates the current state of the underlying `RTCDtlsTransport`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/dtlsState)
   */
  dtlsState: RTCDtlsTransportState;

  /**
   * The `iceLocalUsernameFragment` property of the `RTCTransportStats` dictionary is a string that indicates the local username fragment ("ufrag" or "ice-ufrag") that uniquely identifies the ICE interaction session managed by this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/iceLocalUsernameFragment)
   */
  iceLocalUsernameFragment: string;

  /**
   * The `iceRole` property of the `RTCTransportStats` dictionary is a string that indicates the ICE role that the transport is fulfilling: that of the controlling agent, or the agent that is being controlled.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/iceRole)
   */
  iceRole: RTCIceRole;

  /**
   * The `iceState` property of the `RTCTransportStats` dictionary is a string that indicates the current ICE state of the underlying `RTCIceTransport`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/iceState)
   */
  iceState: RTCIceTransportState;

  /**
   * The `localCertificateId` property of the `RTCTransportStats` dictionary is a string that indicates the id of the local certificate used by this `RTCIceTransport`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/localCertificateId)
   */
  localCertificateId: string;

  /**
   * The `packetsReceived` property of the `RTCTransportStats` dictionary indicates the total number of packets received on this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/packetsReceived)
   */
  packetsReceived: number;

  /**
   * The `packetsSent` property of the `RTCTransportStats` dictionary indicates the total number of packets sent over this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/packetsSent)
   */
  packetsSent: number;

  /**
   * The `remoteCertificateId` property of the `RTCTransportStats` dictionary is a string that indicates the id of the remote certificate used by this `RTCIceTransport`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/remoteCertificateId)
   */
  remoteCertificateId: string;

  /**
   * The `selectedCandidatePairChanges` property of the `RTCTransportStats` dictionary indicates the total number of times that the selected candidate pair of this transport has changed.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/selectedCandidatePairChanges)
   */
  selectedCandidatePairChanges: number;

  /**
   * The `selectedCandidatePairId` property of the `RTCTransportStats` dictionary represents the unique identifier for the candidate pair stats associated with this transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/selectedCandidatePairId)
   */
  selectedCandidatePairId: string;

  /**
   * The `srtpCipher` property of the `RTCTransportStats` dictionary indicates the descriptive name of the protection profile used for the Secure Real-time Transport Protocol (SRTP) transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/srtpCipher)
   */
  srtpCipher: string;

  /**
   * The `tlsVersion` property of the `RTCTransportStats` dictionary indicates the negotiated TLS version of an underlying DTLS transport.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/RTCTransportStats/tlsVersion)
   */
  tlsVersion: string;
}
