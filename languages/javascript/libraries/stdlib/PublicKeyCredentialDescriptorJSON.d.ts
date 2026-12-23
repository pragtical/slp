/**
 * Public key credential descriptor JSON interface. Members include `id`, `transports` and `type`.
 */
declare class PublicKeyCredentialDescriptorJSON {

  /**
   * Required ID for `PublicKeyCredentialDescriptorJSON`. Supply the field as `id: Base64URLString`.
   */
  id: Base64URLString;

  /**
   * Optional transports for `PublicKeyCredentialDescriptorJSON`. Supply the field as `transports: string[]`.
   */
  transports: string[];

  /**
   * Required type for `PublicKeyCredentialDescriptorJSON`. Supply the field as `type: string`.
   */
  type: string;
}
