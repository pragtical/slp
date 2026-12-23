/**
 * The **`PublicKeyCredential`** interface provides information about a public key / private key pair, which is a credential for logging in to a service using an un-phishable and data-breach resistant asymmetric key pair instead of a password. It inherits from Credential, and is part of the Web Authentication API extension to the Credential Management API. Available only in secure contexts.
 */
declare class PublicKeyCredential extends Credential {

  /**
   * The **`authenticatorAttachment`** read-only property of the PublicKeyCredential interface is a string that indicates the general category of authenticator used during the associated navigator.credentials.create() or navigator.credentials.get() call.
   */
  authenticatorAttachment: string | null;

  /**
   * The **`rawId`** read-only property of the PublicKeyCredential interface is an ArrayBuffer object containing the identifier of the credentials.
   */
  rawId: ArrayBuffer;

  /**
   * The **`response`** read-only property of the PublicKeyCredential interface is an AuthenticatorResponse object which is sent from the authenticator to the user agent for the creation/fetching of credentials. The information contained in this response will be used by the relying party's server to verify the demand is legitimate.
   */
  response: AuthenticatorResponse;

  /**
   * The **`getClientExtensionResults()`** method of the PublicKeyCredential interface returns an object mapping the identifiers of extensions requested during credential creation or authentication, and their results after processing by the user agent.
   */
  getClientExtensionResults(): AuthenticationExtensionsClientOutputs;

  /**
   * The **`toJSON()`** method of the PublicKeyCredential interface returns a JSON type representation of a PublicKeyCredential.
   */
  toJSON(): RegistrationResponseJSON | AuthenticationResponseJSON;

  /**
   * Prototype shared by instances of `PublicKeyCredential`. Use it to inspect the instance API.
   */
  static prototype: PublicKeyCredential;

  /**
   * Construct an instance with `new PublicKeyCredential()`.
   *
   * The **`PublicKeyCredential`** interface provides information about a public key / private key pair, which is a credential for logging in to a service using an un-phishable and data-breach resistant asymmetric key pair instead of a password. It inherits from Credential, and is part of the Web Authentication API extension to the Credential Management API. Available only in secure contexts.
   */
  constructor();

  /**
   * The **`getClientCapabilities()`** static method of the PublicKeyCredential interface returns a Promise that resolves with an object that can be used to check whether or not particular WebAuthn client capabilities and extensions are supported.
   */
  static getClientCapabilities(): Promise<PublicKeyCredentialClientCapabilities>;

  /**
   * The **`isConditionalMediationAvailable()`** static method of the PublicKeyCredential interface returns a Promise which resolves to true if conditional mediation is available.
   */
  static isConditionalMediationAvailable(): Promise<boolean>;

  /**
   * The **`isUserVerifyingPlatformAuthenticatorAvailable()`** static method of the PublicKeyCredential interface returns a Promise which resolves to true if a user-verifying platform authenticator is present.
   */
  static isUserVerifyingPlatformAuthenticatorAvailable(): Promise<boolean>;

  /**
   * The **`parseCreationOptionsFromJSON()`** static method of the PublicKeyCredential interface creates a PublicKeyCredentialCreationOptions object from a JSON representation of its properties.
   */
  static parseCreationOptionsFromJSON(options: PublicKeyCredentialCreationOptionsJSON): PublicKeyCredentialCreationOptions;

  /**
   * The **`parseRequestOptionsFromJSON()`** static method of the PublicKeyCredential interface converts a JSON type representation into a PublicKeyCredentialRequestOptions instance.
   */
  static parseRequestOptionsFromJSON(options: PublicKeyCredentialRequestOptionsJSON): PublicKeyCredentialRequestOptions;

  /**
   * The **`signalAllAcceptedCredentials()`** static method of the PublicKeyCredential interface signals to the authenticator all of the valid credential IDs that the relying party (RP) server still holds for a particular user.
   */
  static signalAllAcceptedCredentials(options: AllAcceptedCredentialsOptions): Promise<void>;

  /**
   * The **`signalCurrentUserDetails()`** static method of the PublicKeyCredential interface signals to the authenticator that a particular user has updated their user name and/or display name on the relying party (RP) server.
   */
  static signalCurrentUserDetails(options: CurrentUserDetailsOptions): Promise<void>;

  /**
   * The **`signalUnknownCredential()`** static method of the PublicKeyCredential interface signals to the authenticator that a credential ID was not recognized by the relying party (RP) server.
   */
  static signalUnknownCredential(options: UnknownCredentialOptions): Promise<void>;
}
