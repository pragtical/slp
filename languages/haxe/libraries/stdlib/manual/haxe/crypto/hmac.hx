import haxe.crypto.Hmac;

/** Calculates a Hmac of the given Bytes using a HashMethod. */
class Hmac {

  /** Use `Hmac.new(hashMethod:HashMethod)` in the `haxe.crypto.Hmac` API. */
  function new(hashMethod:HashMethod): Void

  /** Use `Hmac.make(key:Bytes, msg:Bytes):Bytes` in the `haxe.crypto.Hmac` API. */
  function make(key:Bytes, msg:Bytes): Bytes

}
