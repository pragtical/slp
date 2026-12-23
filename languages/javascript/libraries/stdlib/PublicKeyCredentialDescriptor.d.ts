/**
 * Options for public key credential. Include `id` and `type`.
 */
declare class PublicKeyCredentialDescriptor {

  /**
   * Set the initial `id` value for `PublicKeyCredential`. The `id` read-only property of the `PublicKeyCredential` interface is a string, inherited from `Credential`, which represents the identifier of the current `PublicKeyCredential` instance.
   */
  id: BufferSource;

  /**
   * Optional transports for `PublicKeyCredentialDescriptor`. Supply the field as `transports: AuthenticatorTransport[]`.
   */
  transports: AuthenticatorTransport[];

  /**
   * Required type for `PublicKeyCredentialDescriptor`. Supply the field as `type: PublicKeyCredentialType`.
   */
  type: PublicKeyCredentialType;
}
