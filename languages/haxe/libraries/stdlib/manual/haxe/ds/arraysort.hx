import haxe.ds.ArraySort;

/** ArraySort provides a stable implementation of merge sort through its sort method. It should be used instead of Array.sort in cases where the order of equal elements has to be retained on all targets. */
class ArraySort {

  /** Sorts Array a according to the comparison function cmp, where cmp(x,y) returns 0 if x == y, a positive Int if x > y and a negative Int if x < y. */
  static function sort<T>(a:Array<T>, cmp:(T, T) -> Int): Void

}
