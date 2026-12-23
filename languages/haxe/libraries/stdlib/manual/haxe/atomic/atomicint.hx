import haxe.atomic.AtomicInt;

/** Import `haxe.atomic.AtomicInt` to access its members. */
class AtomicInt {

  /** Available on cs */
  static function add(this:IntWrapper, b:Int): Int

  /** Available on java */
  static function add(this:AtomicInteger, b:Int): Int

  /** Available on js */
  static function add(this:Int32Array, b:Int): Int

  /** Available on hl */
  static function add(this:NativeArray<Int>, b:Int): Int

  /** Available on cpp */
  static function add(this:Pointer<Int>, b:Int): Int

  /** Available on cs */
  static function and(this:IntWrapper, b:Int): Int

  /** Available on java */
  static function and(this:AtomicInteger, b:Int): Int

  /** Available on js */
  static function and(this:Int32Array, b:Int): Int

  /** Available on hl */
  static function and(this:NativeArray<Int>, b:Int): Int

  /** Available on cpp */
  static function and(this:Pointer<Int>, b:Int): Int

  /** Available on cs */
  static function compareExchange(this:IntWrapper, expected:Int, replacement:Int): Int

  /** Available on java */
  static function compareExchange(this:AtomicInteger, expected:Int, replacement:Int): Int

  /** Available on js */
  static function compareExchange(this:Int32Array, expected:Int, replacement:Int): Int

  /** Available on hl */
  static function compareExchange(this:NativeArray<Int>, expected:Int, replacement:Int): Int

  /** Available on cpp */
  static function compareExchange(this:Pointer<Int>, expected:Int, replacement:Int): Int

  /** Available on cs */
  static function exchange(this:IntWrapper, value:Int): Int

  /** Available on java */
  static function exchange(this:AtomicInteger, value:Int): Int

  /** Available on js */
  static function exchange(this:Int32Array, value:Int): Int

  /** Available on hl */
  static function exchange(this:NativeArray<Int>, value:Int): Int

  /** Available on cpp */
  static function exchange(this:Pointer<Int>, value:Int): Int

  /** Available on cs */
  static function load(this:IntWrapper): Int

  /** Available on java */
  static function load(this:AtomicInteger): Int

  /** Available on js */
  static function load(this:Int32Array): Int

  /** Available on hl */
  static function load(this:NativeArray<Int>): Int

  /** Available on cpp */
  static function load(this:Pointer<Int>): Int

  /** Available on cs */
  static function or(this:IntWrapper, b:Int): Int

  /** Available on java */
  static function or(this:AtomicInteger, b:Int): Int

  /** Available on js */
  static function or(this:Int32Array, b:Int): Int

  /** Available on hl */
  static function or(this:NativeArray<Int>, b:Int): Int

  /** Available on cpp */
  static function or(this:Pointer<Int>, b:Int): Int

  /** Available on cs */
  static function store(this:IntWrapper, value:Int): Int

  /** Available on java */
  static function store(this:AtomicInteger, value:Int): Int

  /** Available on js */
  static function store(this:Int32Array, value:Int): Int

  /** Available on hl */
  static function store(this:NativeArray<Int>, value:Int): Int

  /** Available on cpp */
  static function store(this:Pointer<Int>, value:Int): Int

  /** Available on cs */
  static function sub(this:IntWrapper, b:Int): Int

  /** Available on java */
  static function sub(this:AtomicInteger, b:Int): Int

  /** Available on js */
  static function sub(this:Int32Array, b:Int): Int

  /** Available on hl */
  static function sub(this:NativeArray<Int>, b:Int): Int

  /** Available on cpp */
  static function sub(this:Pointer<Int>, b:Int): Int

  /** Available on cs */
  static function xor(this:IntWrapper, b:Int): Int

  /** Available on java */
  static function xor(this:AtomicInteger, b:Int): Int

  /** Available on js */
  static function xor(this:Int32Array, b:Int): Int

  /** Available on hl */
  static function xor(this:NativeArray<Int>, b:Int): Int

  /** Available on cpp */
  static function xor(this:Pointer<Int>, b:Int): Int

}
