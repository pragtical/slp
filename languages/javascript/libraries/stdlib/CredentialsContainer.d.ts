/**
 * The **`CredentialsContainer`** interface of the Credential Management API exposes methods to request credentials and notify the user agent when events such as successful sign in or sign out happen. This interface is accessible from Navigator.credentials. Available only in secure contexts.
 */
declare class CredentialsContainer {

  /**
   * The **`create()`** method of the CredentialsContainer interface creates a new credential, which can then be stored and later retrieved using the navigator.credentials.get() method. The retrieved credential can then be used by a website to authenticate a user.
   */
  create(options?: CredentialCreationOptions): Promise<Credential | null>;

  /**
   * The **`get()`** method of the CredentialsContainer interface returns a Promise that fulfills with a single credential, which can then be used to authenticate a user to a website.
   */
  get(options?: CredentialRequestOptions): Promise<Credential | null>;

  /**
   * The **`preventSilentAccess()`** method of the CredentialsContainer interface sets a flag that specifies whether automatic log in is allowed for future visits to the current origin, then returns a Promise that resolves to undefined. For example, you might call this, after a user signs out of a website to ensure that they aren't automatically signed in on the next site visit. Mediation varies by origin, and is an added check point of browser stored credentials, informing a user of an account login status. This method is typically called after a user signs out of a website, ensuring this user's login information is not automatically passed on the next site visit.
   */
  preventSilentAccess(): Promise<void>;

  /**
   * The **`store()`** method of the CredentialsContainer stores a set of credentials for the user inside a Credential instance, returning this in a Promise.
   */
  store(credential: Credential): Promise<void>;

  /**
   * Prototype shared by instances of `CredentialsContainer`. Use it to inspect the instance API.
   */
  static prototype: CredentialsContainer;

  /**
   * Construct an instance with `new CredentialsContainer()`.
   *
   * The **`CredentialsContainer`** interface of the Credential Management API exposes methods to request credentials and notify the user agent when events such as successful sign in or sign out happen. This interface is accessible from Navigator.credentials. Available only in secure contexts.
   */
  constructor();
}
