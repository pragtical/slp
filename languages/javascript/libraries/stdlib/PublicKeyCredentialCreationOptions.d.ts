/**
 * The `PublicKeyCredentialCreationOptions` dictionary represents the object passed to `CredentialsContainer.create()` as the value of the `publicKey` option: that is, when using `create()` to create a public key credential using the Web Authentication API.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/PublicKeyCredentialCreationOptions)
 */
declare class PublicKeyCredentialCreationOptions {

  /**
   * Optional attestation for `PublicKeyCredentialCreationOptions`. Supply the field as `attestation: AttestationConveyancePreference`.
   */
  attestation: AttestationConveyancePreference;

  /**
   * Optional authenticator selection for `PublicKeyCredentialCreationOptions`. Supply the field as `authenticatorSelection: AuthenticatorSelectionCriteria`.
   */
  authenticatorSelection: AuthenticatorSelectionCriteria;

  /**
   * An `ArrayBuffer`, `TypedArray`, or `DataView` provided by the relying party's server and used as a cryptographic challenge. This value will be signed by the authenticator and the signature will be sent back as part of `AuthenticatorAttestationResponse.attestationObject`.
   */
  challenge: BufferSource;

  /**
   * Optional exclude credentials for `PublicKeyCredentialCreationOptions`. Supply the field as `excludeCredentials: PublicKeyCredentialDescriptor[]`.
   */
  excludeCredentials: PublicKeyCredentialDescriptor[];

  /**
   * An object containing properties representing the input values for any requested extensions. These extensions are used to specific additional processing by the client or authenticator during the credential creation process. Examples include specifying whether a returned credential is discoverable, or whether the relying party will be able to store large blob data associated with a credential.
   */
  extensions: AuthenticationExtensionsClientInputs;

  /**
   * Required pub key cred params for `PublicKeyCredentialCreationOptions`. Supply the field as `pubKeyCredParams: PublicKeyCredentialParameters[]`.
   */
  pubKeyCredParams: PublicKeyCredentialParameters[];

  /**
   * Required rp for `PublicKeyCredentialCreationOptions`. Supply the field as `rp: PublicKeyCredentialRpEntity`.
   */
  rp: PublicKeyCredentialRpEntity;

  /**
   * A numerical hint, in milliseconds, which indicates the time the calling web app is willing to wait for the creation operation to complete. This hint may be overridden by the browser.
   */
  timeout: number;

  /**
   * Required user for `PublicKeyCredentialCreationOptions`. Supply the field as `user: PublicKeyCredentialUserEntity`.
   */
  user: PublicKeyCredentialUserEntity;
}
