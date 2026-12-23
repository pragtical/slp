/**
 * Rtc dtls fingerprint interface. Returned by `RTCCertificate.getFingerprints()`.
 */
declare class RTCDtlsFingerprint {

  /**
   * Optional algorithm for `RTCDtlsFingerprint`. Returned by `RTCCertificate.getFingerprints()`.
   */
  algorithm: string;

  /**
   * Optional value for `RTCDtlsFingerprint`. Returned by `RTCCertificate.getFingerprints()`.
   */
  value: string;
}
