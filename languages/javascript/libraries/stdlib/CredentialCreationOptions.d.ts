/**
 * Options for credential creation. Pass to `CredentialsContainer.create()`. Supported fields include `publicKey` and `signal`.
 */
declare class CredentialCreationOptions {

  /**
   * A `PublicKeyCredentialCreationOptions` object containing requirements for creating a public key credential. Causes the `create()` call to request that the user agent creates new credentials via an authenticator — either for registering a new account or for associating a new asymmetric key pair with an existing account.
   */
  publicKey: PublicKeyCredentialCreationOptions;

  /**
   * An `AbortSignal` object instance that allows an ongoing `create()` operation to be aborted. An aborted operation may complete normally (generally if the abort was received after the operation finished) or reject with an `AbortError` `DOMException`.
   */
  signal: AbortSignal;
}
