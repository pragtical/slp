import haxe.atomic.AtomicObject;

/** Import `haxe.atomic.AtomicObject` to access its members. */
class AtomicObject {

  /** Available on cs */
  static function compareExchange(this:ObjectWrapper<T>, expected:T, replacement:T): T

  /** Available on java */
  static function compareExchange(this:AtomicReference<T>, expected:T, replacement:T): T

  /** Available on hl */
  static function compareExchange(this:NativeArray<Dynamic>, expected:T, replacement:T): T

  /** Available on cs */
  static function exchange(this:ObjectWrapper<T>, value:T): T

  /** Available on java */
  static function exchange(this:AtomicReference<T>, value:T): T

  /** Available on hl */
  static function exchange(this:NativeArray<Dynamic>, value:T): T

  /** Available on cs */
  static function load(this:ObjectWrapper<T>): T

  /** Available on java */
  static function load(this:AtomicReference<T>): T

  /** Available on hl */
  static function load(this:NativeArray<Dynamic>): T

  /** Available on cs */
  static function store(this:ObjectWrapper<T>, value:T): T

  /** Available on java */
  static function store(this:AtomicReference<T>, value:T): T

  /** Available on hl */
  static function store(this:NativeArray<Dynamic>, value:T): T

}
