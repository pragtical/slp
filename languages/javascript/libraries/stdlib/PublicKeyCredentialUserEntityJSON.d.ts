/**
 * Public key credential user entity JSON interface. Members include `displayName`, `id` and `name`.
 */
declare class PublicKeyCredentialUserEntityJSON {

  /**
   * A string representing the updated user `displayName`.
   */
  displayName: string;

  /**
   * Required ID for `PublicKeyCredentialUserEntityJSON`. Supply the field as `id: Base64URLString`.
   */
  id: Base64URLString;

  /**
   * Required name for `PublicKeyCredentialUserEntityJSON`. Supply the field as `name: string`.
   */
  name: string;
}
