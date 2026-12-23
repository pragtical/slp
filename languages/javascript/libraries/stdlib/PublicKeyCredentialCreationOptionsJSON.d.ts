/**
 * Public key credential creation options JSON interface. Members include `attestation`, `authenticatorSelection`, `challenge` and `excludeCredentials`.
 */
declare class PublicKeyCredentialCreationOptionsJSON {

  /**
   * Optional attestation for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `attestation: string`.
   */
  attestation: string;

  /**
   * Optional authenticator selection for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `authenticatorSelection: AuthenticatorSelectionCriteria`.
   */
  authenticatorSelection: AuthenticatorSelectionCriteria;

  /**
   * An `ArrayBuffer`, `TypedArray`, or `DataView` provided by the relying party's server and used as a cryptographic challenge. This value will be signed by the authenticator and the signature will be sent back as part of `AuthenticatorAttestationResponse.attestationObject`.
   */
  challenge: Base64URLString;

  /**
   * Optional exclude credentials for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `excludeCredentials: PublicKeyCredentialDescriptorJSON[]`.
   */
  excludeCredentials: PublicKeyCredentialDescriptorJSON[];

  /**
   * An object containing properties representing the input values for any requested extensions. These extensions are used to specific additional processing by the client or authenticator during the credential creation process. Examples include specifying whether a returned credential is discoverable, or whether the relying party will be able to store large blob data associated with a credential.
   */
  extensions: AuthenticationExtensionsClientInputsJSON;

  /**
   * An array of strings providing hints as to what UI the browser should provide for the user to create a public key credential.
   */
  hints: string[];

  /**
   * Required pub key cred params for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `pubKeyCredParams: PublicKeyCredentialParameters[]`.
   */
  pubKeyCredParams: PublicKeyCredentialParameters[];

  /**
   * Required rp for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `rp: PublicKeyCredentialRpEntity`.
   */
  rp: PublicKeyCredentialRpEntity;

  /**
   * A numerical hint, in milliseconds, which indicates the time the calling web app is willing to wait for the creation operation to complete. This hint may be overridden by the browser.
   */
  timeout: number;

  /**
   * Required user for `PublicKeyCredentialCreationOptionsJSON`. Supply the field as `user: PublicKeyCredentialUserEntityJSON`.
   */
  user: PublicKeyCredentialUserEntityJSON;
}
