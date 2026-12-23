/**
 * Options for public key credential. Include `alg` and `type`.
 */
declare class PublicKeyCredentialParameters {

  /**
   * Required alg for `PublicKeyCredentialParameters`. Supply the field as `alg: COSEAlgorithmIdentifier`.
   */
  alg: COSEAlgorithmIdentifier;

  /**
   * Required type for `PublicKeyCredentialParameters`. Supply the field as `type: PublicKeyCredentialType`.
   */
  type: PublicKeyCredentialType;
}
