import haxe.crypto.Hmac.HashMethod;

/** Hash methods for Hmac calculation. */
enum HashMethod {

  /** Match the `MD5` case of `HashMethod` in a switch expression. */
  MD5;

  /** Match the `SHA1` case of `HashMethod` in a switch expression. */
  SHA1;

  /** Match the `SHA256` case of `HashMethod` in a switch expression. */
  SHA256;

}
