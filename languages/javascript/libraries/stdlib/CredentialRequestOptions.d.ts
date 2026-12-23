/**
 * Options for credential request. Pass to `CredentialsContainer.get()`. Supported fields include `mediation`, `publicKey` and `signal`.
 */
declare class CredentialRequestOptions {

  /**
   * A string indicating how the user is involved in creating the credential.
   */
  mediation: CredentialMediationRequirement;

  /**
   * This option asks the browser to retrieve an assertion signed using the Web Authentication API as a `PublicKeyCredential`.
   */
  publicKey: PublicKeyCredentialRequestOptions;

  /**
   * An `AbortSignal` object instance that allows an ongoing `get()` operation to be aborted. An aborted operation may complete normally (generally if the abort was received after the operation finished) or reject with the signal's reason (which is an `AbortError` `DOMException` by default, or a custom value if one was provided when calling `abort()`).
   */
  signal: AbortSignal;
}
