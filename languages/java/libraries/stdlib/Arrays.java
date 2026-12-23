import java.util.Arrays;

/**
 * This class contains various methods for manipulating arrays (such as sorting and searching).
 */
public class Arrays {

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(int[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(int[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(long[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(long[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(short[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(short[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(char[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(char[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(byte[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(byte[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(float[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(float[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void sort(double[] a);

  /**
   * Sorts the specified range of the array into ascending order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(double[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(byte[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(byte[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(char[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(char[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(short[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(short[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(int[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(int[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(long[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(long[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(float[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(float[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array into ascending numerical order.
   * @param a the array to be sorted
   */
  public static void parallelSort(double[] a);

  /**
   * Sorts the specified range of the array into ascending numerical order.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element, inclusive, to be sorted
   * @param toIndex the index of the last element, exclusive, to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void parallelSort(double[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array of objects into ascending order, according to the `natural ordering` of its elements.
   * @param a the array to be sorted
   * @throws ClassCastException if the array contains elements that are not mutually comparable (for example, strings and integers)
   * @throws IllegalArgumentException (optional) if the natural ordering of the array elements is found to violate the `Comparable` contract
   */
  public static void parallelSort(T[] a);

  /**
   * Sorts the specified range of the specified array of objects into ascending order, according to the `natural ordering` of its elements.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element (inclusive) to be sorted
   * @param toIndex the index of the last element (exclusive) to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex` or (optional) if the natural ordering of the array elements is found to violate the `Comparable` contract
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   * @throws ClassCastException if the array contains elements that are not mutually comparable (for example, strings and integers).
   */
  public static void parallelSort(T[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array of objects according to the order induced by the specified comparator.
   * @param a the array to be sorted
   * @param cmp the comparator to determine the order of the array. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the array contains elements that are not mutually comparable using the specified comparator
   * @throws IllegalArgumentException (optional) if the comparator is found to violate the `java.util.Comparator` contract
   */
  public static void parallelSort(T[] a, Comparator<? super T> cmp);

  /**
   * Sorts the specified range of the specified array of objects according to the order induced by the specified comparator.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element (inclusive) to be sorted
   * @param toIndex the index of the last element (exclusive) to be sorted
   * @param cmp the comparator to determine the order of the array. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws IllegalArgumentException if `fromIndex > toIndex` or (optional) if the natural ordering of the array elements is found to violate the `Comparable` contract
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   * @throws ClassCastException if the array contains elements that are not mutually comparable (for example, strings and integers).
   */
  public static void parallelSort(T[] a, int fromIndex, int toIndex, Comparator<? super T> cmp);

  /**
   * Sorts the specified array of objects into ascending order, according to the `natural ordering` of its elements.
   * @param a the array to be sorted
   * @throws ClassCastException if the array contains elements that are not mutually comparable (for example, strings and integers)
   * @throws IllegalArgumentException (optional) if the natural ordering of the array elements is found to violate the `Comparable` contract
   */
  public static void sort(Object[] a);

  /**
   * Sorts the specified range of the specified array of objects into ascending order, according to the `natural ordering` of its elements.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element (inclusive) to be sorted
   * @param toIndex the index of the last element (exclusive) to be sorted
   * @throws IllegalArgumentException if `fromIndex > toIndex` or (optional) if the natural ordering of the array elements is found to violate the `Comparable` contract
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   * @throws ClassCastException if the array contains elements that are not mutually comparable (for example, strings and integers).
   */
  public static void sort(Object[] a, int fromIndex, int toIndex);

  /**
   * Sorts the specified array of objects according to the order induced by the specified comparator.
   * @param a the array to be sorted
   * @param c the comparator to determine the order of the array. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the array contains elements that are not mutually comparable using the specified comparator
   * @throws IllegalArgumentException (optional) if the comparator is found to violate the `Comparator` contract
   */
  public static void sort(T[] a, Comparator<? super T> c);

  /**
   * Sorts the specified range of the specified array of objects according to the order induced by the specified comparator.
   * @param a the array to be sorted
   * @param fromIndex the index of the first element (inclusive) to be sorted
   * @param toIndex the index of the last element (exclusive) to be sorted
   * @param c the comparator to determine the order of the array. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the array contains elements that are not mutually comparable using the specified comparator.
   * @throws IllegalArgumentException if `fromIndex > toIndex` or (optional) if the comparator is found to violate the `Comparator` contract
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void sort(T[] a, int fromIndex, int toIndex, Comparator<? super T> c);

  /**
   * Cumulates, in parallel, each element of the given array in place, using the supplied function.
   * @param array the array, which is modified in-place by this method
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(T[] array, BinaryOperator<T> op);

  /**
   * Performs `#parallelPrefix(Object[], BinaryOperator)` for the given subrange of the array.
   * @param array the array
   * @param fromIndex the index of the first element, inclusive
   * @param toIndex the index of the last element, exclusive
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > array.length`
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(T[] array, int fromIndex, int toIndex, BinaryOperator<T> op);

  /**
   * Cumulates, in parallel, each element of the given array in place, using the supplied function.
   * @param array the array, which is modified in-place by this method
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(long[] array, LongBinaryOperator op);

  /**
   * Performs `#parallelPrefix(long[], LongBinaryOperator)` for the given subrange of the array.
   * @param array the array
   * @param fromIndex the index of the first element, inclusive
   * @param toIndex the index of the last element, exclusive
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > array.length`
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(long[] array, int fromIndex, int toIndex, LongBinaryOperator op);

  /**
   * Cumulates, in parallel, each element of the given array in place, using the supplied function.
   * @param array the array, which is modified in-place by this method
   * @param op a side-effect-free function to perform the cumulation
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(double[] array, DoubleBinaryOperator op);

  /**
   * Performs `#parallelPrefix(double[], DoubleBinaryOperator)` for the given subrange of the array.
   * @param array the array
   * @param fromIndex the index of the first element, inclusive
   * @param toIndex the index of the last element, exclusive
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > array.length`
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(double[] array, int fromIndex, int toIndex, DoubleBinaryOperator op);

  /**
   * Cumulates, in parallel, each element of the given array in place, using the supplied function.
   * @param array the array, which is modified in-place by this method
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(int[] array, IntBinaryOperator op);

  /**
   * Performs `#parallelPrefix(int[], IntBinaryOperator)` for the given subrange of the array.
   * @param array the array
   * @param fromIndex the index of the first element, inclusive
   * @param toIndex the index of the last element, exclusive
   * @param op a side-effect-free, associative function to perform the cumulation
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > array.length`
   * @throws NullPointerException if the specified array or function is null
   */
  public static void parallelPrefix(int[] array, int fromIndex, int toIndex, IntBinaryOperator op);

  /**
   * Searches the specified array of longs for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(long[] a, long key);

  /**
   * Searches a range of the specified array of longs for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(long[] a, int fromIndex, int toIndex, long key);

  /**
   * Searches the specified array of ints for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(int[] a, int key);

  /**
   * Searches a range of the specified array of ints for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(int[] a, int fromIndex, int toIndex, int key);

  /**
   * Searches the specified array of shorts for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(short[] a, short key);

  /**
   * Searches a range of the specified array of shorts for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(short[] a, int fromIndex, int toIndex, short key);

  /**
   * Searches the specified array of chars for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(char[] a, char key);

  /**
   * Searches a range of the specified array of chars for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(char[] a, int fromIndex, int toIndex, char key);

  /**
   * Searches the specified array of bytes for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(byte[] a, byte key);

  /**
   * Searches a range of the specified array of bytes for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(byte[] a, int fromIndex, int toIndex, byte key);

  /**
   * Searches the specified array of doubles for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(double[] a, double key);

  /**
   * Searches a range of the specified array of doubles for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(double[] a, int fromIndex, int toIndex, double key);

  /**
   * Searches the specified array of floats for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   */
  public static int binarySearch(float[] a, float key);

  /**
   * Searches a range of the specified array of floats for the specified value using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(float[] a, int fromIndex, int toIndex, float key);

  /**
   * Searches the specified array for the specified object using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   * @throws ClassCastException if the search key is not comparable to the elements of the array.
   */
  public static int binarySearch(Object[] a, Object key);

  /**
   * Searches a range of the specified array for the specified object using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @throws ClassCastException if the search key is not comparable to the elements of the array within the specified range.
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(Object[] a, int fromIndex, int toIndex, Object key);

  /**
   * Searches the specified array for the specified object using the binary search algorithm.
   * @param a the array to be searched
   * @param key the value to be searched for
   * @param c the comparator by which the array is ordered. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the array contains elements that are not mutually comparable using the specified comparator, or the search key is not comparable to the elements of the array using this comparator.
   */
  public static int binarySearch(T[] a, T key, Comparator<? super T> c);

  /**
   * Searches a range of the specified array for the specified object using the binary search algorithm.
   * @param a the array to be searched
   * @param fromIndex the index of the first element (inclusive) to be searched
   * @param toIndex the index of the last element (exclusive) to be searched
   * @param key the value to be searched for
   * @param c the comparator by which the array is ordered. A `null` value indicates that the elements' `natural ordering` should be used.
   * @throws ClassCastException if the range contains elements that are not mutually comparable using the specified comparator, or the search key is not comparable to the elements in the range using this comparator.
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0 or toIndex > a.length`
   */
  public static int binarySearch(T[] a, int fromIndex, int toIndex, T key, Comparator<? super T> c);

  /**
   * Returns `true` if the two specified arrays of longs are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(long[] a, long[] a2);

  /**
   * Returns true if the two specified arrays of longs, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(long[] a, int aFromIndex, int aToIndex, long[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of ints are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(int[] a, int[] a2);

  /**
   * Returns true if the two specified arrays of ints, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(int[] a, int aFromIndex, int aToIndex, int[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of shorts are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(short[] a, short[] a2);

  /**
   * Returns true if the two specified arrays of shorts, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(short[] a, int aFromIndex, int aToIndex, short[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of chars are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(char[] a, char[] a2);

  /**
   * Returns true if the two specified arrays of chars, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(char[] a, int aFromIndex, int aToIndex, char[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of bytes are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(byte[] a, byte[] a2);

  /**
   * Returns true if the two specified arrays of bytes, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(byte[] a, int aFromIndex, int aToIndex, byte[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of booleans are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(boolean[] a, boolean[] a2);

  /**
   * Returns true if the two specified arrays of booleans, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(boolean[] a, int aFromIndex, int aToIndex, boolean[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of doubles are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(double[] a, double[] a2);

  /**
   * Returns true if the two specified arrays of doubles, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(double[] a, int aFromIndex, int aToIndex, double[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of floats are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(float[] a, float[] a2);

  /**
   * Returns true if the two specified arrays of floats, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(float[] a, int aFromIndex, int aToIndex, float[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of Objects are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean equals(Object[] a, Object[] a2);

  /**
   * Returns true if the two specified arrays of Objects, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static boolean equals(Object[] a, int aFromIndex, int aToIndex, Object[] b, int bFromIndex, int bToIndex);

  /**
   * Returns `true` if the two specified arrays of Objects are equal to one another.
   * @param a one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @param cmp the comparator to compare array elements
   * @return `true` if the two arrays are equal
   * @throws NullPointerException if the comparator is `null`
   */
  public static boolean equals(T[] a, T[] a2, Comparator<? super T> cmp);

  /**
   * Returns true if the two specified arrays of Objects, over the specified ranges, are equal to one another.
   * @param a the first array to be tested for equality
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for equality
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @param cmp the comparator to compare array elements
   * @return `true` if the two arrays, over the specified ranges, are equal
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array or the comparator is `null`
   */
  public static boolean equals(T[] a, int aFromIndex, int aToIndex, T[] b, int bFromIndex, int bToIndex, Comparator<? super T> cmp);

  /**
   * Assigns the specified long value to each element of the specified array of longs.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(long[] a, long val);

  /**
   * Assigns the specified long value to each element of the specified range of the specified array of longs.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(long[] a, int fromIndex, int toIndex, long val);

  /**
   * Assigns the specified int value to each element of the specified array of ints.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(int[] a, int val);

  /**
   * Assigns the specified int value to each element of the specified range of the specified array of ints.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(int[] a, int fromIndex, int toIndex, int val);

  /**
   * Assigns the specified short value to each element of the specified array of shorts.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(short[] a, short val);

  /**
   * Assigns the specified short value to each element of the specified range of the specified array of shorts.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(short[] a, int fromIndex, int toIndex, short val);

  /**
   * Assigns the specified char value to each element of the specified array of chars.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(char[] a, char val);

  /**
   * Assigns the specified char value to each element of the specified range of the specified array of chars.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(char[] a, int fromIndex, int toIndex, char val);

  /**
   * Assigns the specified byte value to each element of the specified array of bytes.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(byte[] a, byte val);

  /**
   * Assigns the specified byte value to each element of the specified range of the specified array of bytes.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(byte[] a, int fromIndex, int toIndex, byte val);

  /**
   * Assigns the specified boolean value to each element of the specified array of booleans.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(boolean[] a, boolean val);

  /**
   * Assigns the specified boolean value to each element of the specified range of the specified array of booleans.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(boolean[] a, int fromIndex, int toIndex, boolean val);

  /**
   * Assigns the specified double value to each element of the specified array of doubles.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(double[] a, double val);

  /**
   * Assigns the specified double value to each element of the specified range of the specified array of doubles.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(double[] a, int fromIndex, int toIndex, double val);

  /**
   * Assigns the specified float value to each element of the specified array of floats.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   */
  public static void fill(float[] a, float val);

  /**
   * Assigns the specified float value to each element of the specified range of the specified array of floats.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   */
  public static void fill(float[] a, int fromIndex, int toIndex, float val);

  /**
   * Assigns the specified Object reference to each element of the specified array of Objects.
   * @param a the array to be filled
   * @param val the value to be stored in all elements of the array
   * @throws ArrayStoreException if the specified value is not of a runtime type that can be stored in the specified array
   */
  public static void fill(Object[] a, Object val);

  /**
   * Assigns the specified Object reference to each element of the specified range of the specified array of Objects.
   * @param a the array to be filled
   * @param fromIndex the index of the first element (inclusive) to be filled with the specified value
   * @param toIndex the index of the last element (exclusive) to be filled with the specified value
   * @param val the value to be stored in all elements of the array
   * @throws IllegalArgumentException if `fromIndex > toIndex`
   * @throws ArrayIndexOutOfBoundsException if `fromIndex < 0` or `toIndex > a.length`
   * @throws ArrayStoreException if the specified value is not of a runtime type that can be stored in the specified array
   */
  public static void fill(Object[] a, int fromIndex, int toIndex, Object val);

  /**
   * Copies the specified array, truncating or padding with nulls (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with nulls to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static T[] copyOf(T[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with nulls (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @param newType the class of the copy to be returned
   * @return a copy of the original array, truncated or padded with nulls to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   * @throws ArrayStoreException if an element copied from `original` is not of a runtime type that can be stored in an array of class `newType`
   */
  public static T[] copyOf(U[] original, int newLength, Class<? extends T[]> newType);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static byte[] copyOf(byte[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static short[] copyOf(short[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static int[] copyOf(int[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static long[] copyOf(long[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with null characters (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with null characters to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static char[] copyOf(char[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static float[] copyOf(float[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with zeros (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with zeros to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static double[] copyOf(double[] original, int newLength);

  /**
   * Copies the specified array, truncating or padding with `false` (if necessary) so the copy has the specified length.
   * @param original the array to be copied
   * @param newLength the length of the copy to be returned
   * @return a copy of the original array, truncated or padded with false elements to obtain the specified length
   * @throws NegativeArraySizeException if `newLength` is negative
   * @throws NullPointerException if `original` is null
   */
  public static boolean[] copyOf(boolean[] original, int newLength);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with nulls to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static T[] copyOfRange(T[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @param newType the class of the copy to be returned
   * @return a new array containing the specified range from the original array, truncated or padded with nulls to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   * @throws ArrayStoreException if an element copied from `original` is not of a runtime type that can be stored in an array of class `newType`.
   */
  public static T[] copyOfRange(U[] original, int from, int to, Class<? extends T[]> newType);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static byte[] copyOfRange(byte[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static short[] copyOfRange(short[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static int[] copyOfRange(int[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static long[] copyOfRange(long[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with null characters to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static char[] copyOfRange(char[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static float[] copyOfRange(float[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with zeros to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static double[] copyOfRange(double[] original, int from, int to);

  /**
   * Copies the specified range of the specified array into a new array.
   * @param original the array from which a range is to be copied
   * @param from the initial index of the range to be copied, inclusive
   * @param to the final index of the range to be copied, exclusive. (This index may lie outside the array.)
   * @return a new array containing the specified range from the original array, truncated or padded with false elements to obtain the required length
   * @throws ArrayIndexOutOfBoundsException if `from < 0` or `from > original.length`
   * @throws IllegalArgumentException if `from > to`
   * @throws NullPointerException if `original` is null
   */
  public static boolean[] copyOfRange(boolean[] original, int from, int to);

  /**
   * Returns a fixed-size list backed by the specified array.
   * @param a the array by which the list will be backed
   * @return a list view of the specified array
   * @throws NullPointerException if the specified array is `null`
   */
  public static List<T> asList(T... a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(long[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(int[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(short[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(char[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(byte[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(boolean[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(float[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose hash value to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(double[] a);

  /**
   * Returns a hash code based on the contents of the specified array.
   * @param a the array whose content-based hash code to compute
   * @return a content-based hash code for `a`
   */
  public static int hashCode(Object[] a);

  /**
   * Returns a hash code based on the "deep contents" of the specified array.
   * @param a the array whose deep-content-based hash code to compute
   * @return a deep-content-based hash code for `a`
   */
  public static int deepHashCode(Object[] a);

  /**
   * Returns `true` if the two specified arrays are deeply equal to one another.
   * @param a1 one array to be tested for equality
   * @param a2 the other array to be tested for equality
   * @return `true` if the two arrays are equal
   */
  public static boolean deepEquals(Object[] a1, Object[] a2);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(long[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(int[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(short[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(char[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(byte[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(boolean[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(float[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(double[] a);

  /**
   * Returns a string representation of the contents of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String toString(Object[] a);

  /**
   * Returns a string representation of the "deep contents" of the specified array.
   * @param a the array whose string representation to return
   * @return a string representation of `a`
   */
  public static String deepToString(Object[] a);

  /**
   * Set all elements of the specified array, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void setAll(T[] array, IntFunction<? extends T> generator);

  /**
   * Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void parallelSetAll(T[] array, IntFunction<? extends T> generator);

  /**
   * Set all elements of the specified array, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void setAll(int[] array, IntUnaryOperator generator);

  /**
   * Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void parallelSetAll(int[] array, IntUnaryOperator generator);

  /**
   * Set all elements of the specified array, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void setAll(long[] array, IntToLongFunction generator);

  /**
   * Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void parallelSetAll(long[] array, IntToLongFunction generator);

  /**
   * Set all elements of the specified array, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void setAll(double[] array, IntToDoubleFunction generator);

  /**
   * Set all elements of the specified array, in parallel, using the provided generator function to compute each element.
   * @param array array to be initialized
   * @param generator a function accepting an index and producing the desired value for that position
   * @throws NullPointerException if the generator is null
   */
  public static void parallelSetAll(double[] array, IntToDoubleFunction generator);

  /**
   * Returns a `Spliterator` covering all of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @return a spliterator for the array elements
   */
  public static Spliterator<T> spliterator(T[] array);

  /**
   * Returns a `Spliterator` covering the specified range of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a spliterator for the array elements
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static Spliterator<T> spliterator(T[] array, int startInclusive, int endExclusive);

  /**
   * Returns a `Spliterator.OfInt` covering all of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @return a spliterator for the array elements
   */
  public static Spliterator.OfInt spliterator(int[] array);

  /**
   * Returns a `Spliterator.OfInt` covering the specified range of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a spliterator for the array elements
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static Spliterator.OfInt spliterator(int[] array, int startInclusive, int endExclusive);

  /**
   * Returns a `Spliterator.OfLong` covering all of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @return the spliterator for the array elements
   */
  public static Spliterator.OfLong spliterator(long[] array);

  /**
   * Returns a `Spliterator.OfLong` covering the specified range of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a spliterator for the array elements
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static Spliterator.OfLong spliterator(long[] array, int startInclusive, int endExclusive);

  /**
   * Returns a `Spliterator.OfDouble` covering all of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @return a spliterator for the array elements
   */
  public static Spliterator.OfDouble spliterator(double[] array);

  /**
   * Returns a `Spliterator.OfDouble` covering the specified range of the specified array.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a spliterator for the array elements
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static Spliterator.OfDouble spliterator(double[] array, int startInclusive, int endExclusive);

  /**
   * Returns a sequential `Stream` with the specified array as its source.
   * @param array The array, assumed to be unmodified during use
   * @return a `Stream` for the array
   */
  public static Stream<T> stream(T[] array);

  /**
   * Returns a sequential `Stream` with the specified range of the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a `Stream` for the array range
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static Stream<T> stream(T[] array, int startInclusive, int endExclusive);

  /**
   * Returns a sequential `IntStream` with the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @return an `IntStream` for the array
   */
  public static IntStream stream(int[] array);

  /**
   * Returns a sequential `IntStream` with the specified range of the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return an `IntStream` for the array range
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static IntStream stream(int[] array, int startInclusive, int endExclusive);

  /**
   * Returns a sequential `LongStream` with the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @return a `LongStream` for the array
   */
  public static LongStream stream(long[] array);

  /**
   * Returns a sequential `LongStream` with the specified range of the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a `LongStream` for the array range
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static LongStream stream(long[] array, int startInclusive, int endExclusive);

  /**
   * Returns a sequential `DoubleStream` with the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @return a `DoubleStream` for the array
   */
  public static DoubleStream stream(double[] array);

  /**
   * Returns a sequential `DoubleStream` with the specified range of the specified array as its source.
   * @param array the array, assumed to be unmodified during use
   * @param startInclusive the first index to cover, inclusive
   * @param endExclusive index immediately past the last index to cover
   * @return a `DoubleStream` for the array range
   * @throws ArrayIndexOutOfBoundsException if `startInclusive` is negative, `endExclusive` is less than `startInclusive`, or `endExclusive` is greater than the array size
   */
  public static DoubleStream stream(double[] array, int startInclusive, int endExclusive);

  /**
   * Compares two `boolean` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(boolean[] a, boolean[] b);

  /**
   * Compares two `boolean` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(boolean[] a, int aFromIndex, int aToIndex, boolean[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `byte` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(byte[] a, byte[] b);

  /**
   * Compares two `byte` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(byte[] a, int aFromIndex, int aToIndex, byte[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `byte` arrays lexicographically, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compareUnsigned(byte[] a, byte[] b);

  /**
   * Compares two `byte` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is null
   */
  public static int compareUnsigned(byte[] a, int aFromIndex, int aToIndex, byte[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `short` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(short[] a, short[] b);

  /**
   * Compares two `short` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(short[] a, int aFromIndex, int aToIndex, short[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `short` arrays lexicographically, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compareUnsigned(short[] a, short[] b);

  /**
   * Compares two `short` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is null
   */
  public static int compareUnsigned(short[] a, int aFromIndex, int aToIndex, short[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `char` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(char[] a, char[] b);

  /**
   * Compares two `char` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(char[] a, int aFromIndex, int aToIndex, char[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `int` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(int[] a, int[] b);

  /**
   * Compares two `int` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(int[] a, int aFromIndex, int aToIndex, int[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `int` arrays lexicographically, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compareUnsigned(int[] a, int[] b);

  /**
   * Compares two `int` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is null
   */
  public static int compareUnsigned(int[] a, int aFromIndex, int aToIndex, int[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `long` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(long[] a, long[] b);

  /**
   * Compares two `long` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(long[] a, int aFromIndex, int aToIndex, long[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `long` arrays lexicographically, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compareUnsigned(long[] a, long[] b);

  /**
   * Compares two `long` arrays lexicographically over the specified ranges, numerically treating elements as unsigned.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is null
   */
  public static int compareUnsigned(long[] a, int aFromIndex, int aToIndex, long[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `float` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(float[] a, float[] b);

  /**
   * Compares two `float` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(float[] a, int aFromIndex, int aToIndex, float[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `double` arrays lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(double[] a, double[] b);

  /**
   * Compares two `double` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(double[] a, int aFromIndex, int aToIndex, double[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `Object` arrays, within comparable elements, lexicographically.
   * @param a the first array to compare
   * @param b the second array to compare
   */
  public static int compare(T[] a, T[] b);

  /**
   * Compares two `Object` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int compare(T[] a, int aFromIndex, int aToIndex, T[] b, int bFromIndex, int bToIndex);

  /**
   * Compares two `Object` arrays lexicographically using a specified comparator.
   * @param a the first array to compare
   * @param b the second array to compare
   * @param cmp the comparator to compare array elements
   * @throws NullPointerException if the comparator is `null`
   */
  public static int compare(T[] a, T[] b, Comparator<? super T> cmp);

  /**
   * Compares two `Object` arrays lexicographically over the specified ranges.
   * @param a the first array to compare
   * @param aFromIndex the index (inclusive) of the first element in the first array to be compared
   * @param aToIndex the index (exclusive) of the last element in the first array to be compared
   * @param b the second array to compare
   * @param bFromIndex the index (inclusive) of the first element in the second array to be compared
   * @param bToIndex the index (exclusive) of the last element in the second array to be compared
   * @param cmp the comparator to compare array elements
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array or the comparator is `null`
   */
  public static int compare(T[] a, int aFromIndex, int aToIndex, T[] b, int bFromIndex, int bToIndex, Comparator<? super T> cmp);

  /**
   * Finds and returns the index of the first mismatch between two `boolean` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(boolean[] a, boolean[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `boolean` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(boolean[] a, int aFromIndex, int aToIndex, boolean[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `byte` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(byte[] a, byte[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `byte` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(byte[] a, int aFromIndex, int aToIndex, byte[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `char` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(char[] a, char[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `char` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(char[] a, int aFromIndex, int aToIndex, char[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `short` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(short[] a, short[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `short` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(short[] a, int aFromIndex, int aToIndex, short[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `int` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(int[] a, int[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `int` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(int[] a, int aFromIndex, int aToIndex, int[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `long` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(long[] a, long[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `long` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(long[] a, int aFromIndex, int aToIndex, long[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `float` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(float[] a, float[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `float` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(float[] a, int aFromIndex, int aToIndex, float[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `double` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(double[] a, double[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `double` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(double[] a, int aFromIndex, int aToIndex, double[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `Object` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(Object[] a, Object[] b);

  /**
   * Finds and returns the relative index of the first mismatch between two `Object` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array is `null`
   */
  public static int mismatch(Object[] a, int aFromIndex, int aToIndex, Object[] b, int bFromIndex, int bToIndex);

  /**
   * Finds and returns the index of the first mismatch between two `Object` arrays, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param b the second array to be tested for a mismatch
   * @param cmp the comparator to compare array elements
   * @return the index of the first mismatch between the two arrays, otherwise `-1`.
   * @throws NullPointerException if either array or the comparator is `null`
   */
  public static int mismatch(T[] a, T[] b, Comparator<? super T> cmp);

  /**
   * Finds and returns the relative index of the first mismatch between two `Object` arrays over the specified ranges, otherwise return -1 if no mismatch is found.
   * @param a the first array to be tested for a mismatch
   * @param aFromIndex the index (inclusive) of the first element in the first array to be tested
   * @param aToIndex the index (exclusive) of the last element in the first array to be tested
   * @param b the second array to be tested for a mismatch
   * @param bFromIndex the index (inclusive) of the first element in the second array to be tested
   * @param bToIndex the index (exclusive) of the last element in the second array to be tested
   * @param cmp the comparator to compare array elements
   * @return the relative index of the first mismatch between the two arrays over the specified ranges, otherwise `-1`.
   * @throws IllegalArgumentException if `aFromIndex > aToIndex` or if `bFromIndex > bToIndex`
   * @throws ArrayIndexOutOfBoundsException if `aFromIndex < 0 or aToIndex > a.length` or if `bFromIndex < 0 or bToIndex > b.length`
   * @throws NullPointerException if either array or the comparator is `null`
   */
  public static int mismatch(T[] a, int aFromIndex, int aToIndex, T[] b, int bFromIndex, int bToIndex, Comparator<? super T> cmp);
}
