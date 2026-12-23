/**
 * Extends `PublicKeyCredentialEntity` with public key credential user entity behavior. Members include `displayName` and `id`.
 */
declare class PublicKeyCredentialUserEntity extends PublicKeyCredentialEntity {

  /**
   * A string representing the updated user `displayName`.
   */
  displayName: string;

  /**
   * Required ID for `PublicKeyCredentialUserEntity`. Supply the field as `id: BufferSource`.
   */
  id: BufferSource;
}
