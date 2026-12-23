/**
 * The **`RTCCertificate`** interface of the WebRTC API provides an object representing a certificate that an RTCPeerConnection uses to authenticate.
 */
declare class RTCCertificate {

  /**
   * The read-only **`expires`** property of the RTCCertificate interface returns the expiration date of the certificate.
   */
  expires: EpochTimeStamp;

  /**
   * The **`getFingerprints()`** method of the RTCCertificate interface is used to get an array of certificate fingerprints.
   */
  getFingerprints(): RTCDtlsFingerprint[];

  /**
   * Prototype shared by instances of `RTCCertificate`. Use it to inspect the instance API.
   */
  static prototype: RTCCertificate;

  /**
   * Construct an instance with `new RTCCertificate()`.
   *
   * The **`RTCCertificate`** interface of the WebRTC API provides an object representing a certificate that an RTCPeerConnection uses to authenticate.
   */
  constructor();
}
