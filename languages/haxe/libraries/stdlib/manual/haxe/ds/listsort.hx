import haxe.ds.ListSort;

/** ListSort provides a stable implementation of merge sort through its sort method. It has a O(N.log(N)) complexity and does not require additional memory allocation. */
class ListSort {

  /** Sorts List lst according to the comparison function cmp, where cmp(x,y) returns 0 if x == y, a positive Int if x > y and a negative Int if x < y. */
  static function sort<T>(list:T, cmp:(T, T) -> Int): T

  /** Same as sort but on single linked list. */
  static function sortSingleLinked<T>(list:T, cmp:(T, T) -> Int): T

}
