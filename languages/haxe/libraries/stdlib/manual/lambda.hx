/** The Lambda class is a collection of methods to support functional programming. It is ideally used with using Lambda and then acts as an extension to Iterable types. */
class Lambda {

  /** Creates an Array from Iterable it. */
  static function array<A>(it:Iterable<A>): Array<A>

  /** Returns a new Array containing all elements of Iterable a followed by all elements of Iterable b. */
  static function concat<T>(a:Iterable<T>, b:Iterable<T>): Array<T>

  /** Returns the number of elements in it for which pred is true, or the total number of elements in it if pred is null. */
  static function count<A>(it:Iterable<A>, ?pred:(item:A) -> Bool): Int

  /** Tells if Iterable it does not contain any element. */
  static function empty<T>(it:Iterable<T>): Bool

  /** Tells if it contains an element for which f is true. */
  static function exists<A>(it:Iterable<A>, f:(item:A) -> Bool): Bool

  /** Returns a Array containing those elements of it for which f returned true. If it is empty, the result is the empty Array even if f is null. Otherwise if f is null, the result is unspecified. */
  static function filter<A>(it:Iterable<A>, f:(item:A) -> Bool): Array<A>

  /** Returns the first element of it for which f is true. */
  static function find<T>(it:Iterable<T>, f:(item:T) -> Bool): Null<T>

  /** Returns the index of the first element of it for which f is true. */
  static function findIndex<T>(it:Iterable<T>, f:(item:T) -> Bool): Int

  /** A composition of map and flatten. The order of elements is preserved. If f is null, the result is unspecified. */
  static function flatMap<A, B>(it:Iterable<A>, f:(item:A) -> Iterable<B>): Array<B>

  /** Concatenate a list of iterables. The order of elements is preserved. */
  static function flatten<A>(it:Iterable<Iterable<A>>): Array<A>

  /** Functional fold on Iterable it, using function f with start argument first. */
  static function fold<A, B>(it:Iterable<A>, f:(item:A, result:B) -> B, first:B): B

  /** Similar to fold, but also passes the index of each element to f. */
  static function foldi<A, B>(it:Iterable<A>, f:(item:A, result:B, index:Int) -> B, first:B): B

  /** Tells if f is true for all elements of it. */
  static function foreach<A>(it:Iterable<A>, f:(item:A) -> Bool): Bool

  /** Tells if it contains elt. */
  static function has<A>(it:Iterable<A>, elt:A): Bool

  /** Returns the index of the first element v within Iterable it. */
  static function indexOf<T>(it:Iterable<T>, v:T): Int

  /** Calls f on all elements of it, in order. */
  static function iter<A>(it:Iterable<A>, f:(item:A) -> Void): Void

  /** Creates a List form Iterable it. */
  static function list<A>(it:Iterable<A>): List<A>

  /** Creates a new Array by applying function f to all elements of it. The order of elements is preserved. If f is null, the result is unspecified. */
  static function map<A, B>(it:Iterable<A>, f:(item:A) -> B): Array<B>

  /** Similar to map, but also passes the index of each element to f. The order of elements is preserved. If f is null, the result is unspecified. */
  static function mapi<A, B>(it:Iterable<A>, f:(index:Int, item:A) -> B): Array<B>

}
