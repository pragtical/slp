import haxe.atomic.AtomicBool;

/** Atomic boolean. (js) The Atomics and SharedArrayBuffer objects need to be available. Errors will be thrown if this is not the case. */
class AtomicBool {

  /** Available on cs, js, hl, cpp */
  static function compareExchange(this:AtomicInt, expected:Bool, replacement:Bool): Bool

  /** Available on java */
  static function compareExchange(this:AtomicBoolean, expected:Bool, replacement:Bool): Bool

  /** Available on cs, js, hl, cpp */
  static function exchange(this:AtomicInt, value:Bool): Bool

  /** Available on java */
  static function exchange(this:AtomicBoolean, value:Bool): Bool

  /** Available on cs, js, hl, cpp */
  static function load(this:AtomicInt): Bool

  /** Available on java */
  static function load(this:AtomicBoolean): Bool

  /** Available on cs, js, hl, cpp */
  static function store(this:AtomicInt, value:Bool): Bool

  /** Available on java */
  static function store(this:AtomicBoolean, value:Bool): Bool

}
