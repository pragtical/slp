import java.util.Objects;

/**
 * This class consists of `static` utility methods for operating on objects, or checking certain conditions before operation.
 */
public class Objects {

  /**
   * {@return `true` if the arguments are equal to each other and `false` otherwise}
   * @param a an object
   * @param b an object to be compared with `a` for equality
   */
  public static boolean equals(Object a, Object b);

  /**
   * {@return `true` if the arguments are deeply equal to each other and `false` otherwise}
   * @param a an object
   * @param b an object to be compared with `a` for deep equality
   */
  public static boolean deepEquals(Object a, Object b);

  /**
   * {@return the hash code of a non-`null` argument and 0 for a `null` argument}
   * @param o an object
   */
  public static int hashCode(Object o);

  /**
   * Returns a hash code for a sequence of input values.
   * @param values the values to be hashed
   */
  public static int hash(Object... values);

  /**
   * {@return the result of calling `toString` for a non-`null` argument and `"null"` for a `null` argument}
   * @param o an object
   */
  public static String toString(Object o);

  /**
   * {@return the result of calling `toString` on the first argument if the first argument is not `null` and the second argument otherwise}
   * @param o an object
   * @param nullDefault string to return if the first argument is `null`
   */
  public static String toString(Object o, String nullDefault);

  /**
   * {@return a string equivalent to the string returned by `Object.toString` if that method and `hashCode` are not overridden}
   * @param o an object
   * @throws NullPointerException if the argument is null
   */
  public static String toIdentityString(Object o);

  /**
   * Returns 0 if the arguments are identical and `c.compare(a, b)` otherwise.
   * @param a an object
   * @param b an object to be compared with `a`
   * @param c the `Comparator` to compare the first two arguments
   */
  public static int compare(T a, T b, Comparator<? super T> c);

  /**
   * Checks that the specified object reference is not `null`.
   * @param obj the object reference to check for nullity
   * @return `obj` if not `null`
   * @throws NullPointerException if `obj` is `null`
   */
  public static T requireNonNull(T obj);

  /**
   * Checks that the specified object reference is not `null` and throws a customized `NullPointerException` if it is.
   * @param obj the object reference to check for nullity
   * @param message detail message to be used in the event that a `NullPointerException` is thrown
   * @return `obj` if not `null`
   * @throws NullPointerException if `obj` is `null`
   */
  public static T requireNonNull(T obj, String message);

  /**
   * Returns `true` if the provided reference is `null`; `false` otherwise.
   * @param obj a reference to be checked against `null`
   */
  public static boolean isNull(Object obj);

  /**
   * {@return `true` if the provided reference is non-`null`; `false` otherwise}
   * @param obj a reference to be checked against `null`
   */
  public static boolean nonNull(Object obj);

  /**
   * {@return the first argument if it is non-`null` and otherwise the second argument if it is non-`null`}
   * @param obj an object
   * @param defaultObj a non-`null` object to return if the first argument is `null`
   * @throws NullPointerException if both `obj` is null and `defaultObj` is `null`
   */
  public static T requireNonNullElse(T obj, T defaultObj);

  /**
   * {@return the first argument if it is non-`null` and otherwise the value from `supplier.get()` if it is non-`null`}
   * @param obj an object
   * @param supplier of a non-`null` object to return if the first argument is `null`
   * @throws NullPointerException if both `obj` is null and either the `supplier` is `null` or the `supplier.get()` value is `null`
   */
  public static T requireNonNullElseGet(T obj, Supplier<? extends T> supplier);

  /**
   * Checks that the specified object reference is not `null` and throws a customized `NullPointerException` if it is.
   * @param obj the object reference to check for nullity
   * @param messageSupplier supplier of the detail message to be used in the event that a `NullPointerException` is thrown
   * @return `obj` if not `null`
   * @throws NullPointerException if `obj` is `null`
   */
  public static T requireNonNull(T obj, Supplier<String> messageSupplier);

  /**
   * Checks if the `index` is within the bounds of the range from `0` (inclusive) to `length` (exclusive).
   * @param index the index
   * @param length the upper-bound (exclusive) of the range
   * @return `index` if it is within bounds of the range
   * @throws IndexOutOfBoundsException if the `index` is out of bounds
   */
  public static int checkIndex(int index, int length);

  /**
   * Checks if the sub-range from `fromIndex` (inclusive) to `toIndex` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
   * @param fromIndex the lower-bound (inclusive) of the sub-range
   * @param toIndex the upper-bound (exclusive) of the sub-range
   * @param length the upper-bound (exclusive) the range
   * @return `fromIndex` if the sub-range within bounds of the range
   * @throws IndexOutOfBoundsException if the sub-range is out of bounds
   */
  public static int checkFromToIndex(int fromIndex, int toIndex, int length);

  /**
   * Checks if the sub-range from `fromIndex` (inclusive) to `fromIndex + size` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
   * @param fromIndex the lower-bound (inclusive) of the sub-interval
   * @param size the size of the sub-range
   * @param length the upper-bound (exclusive) of the range
   * @return `fromIndex` if the sub-range within bounds of the range
   * @throws IndexOutOfBoundsException if the sub-range is out of bounds
   */
  public static int checkFromIndexSize(int fromIndex, int size, int length);

  /**
   * Checks if the `index` is within the bounds of the range from `0` (inclusive) to `length` (exclusive).
   * @param index the index
   * @param length the upper-bound (exclusive) of the range
   * @return `index` if it is within bounds of the range
   * @throws IndexOutOfBoundsException if the `index` is out of bounds
   */
  public static long checkIndex(long index, long length);

  /**
   * Checks if the sub-range from `fromIndex` (inclusive) to `toIndex` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
   * @param fromIndex the lower-bound (inclusive) of the sub-range
   * @param toIndex the upper-bound (exclusive) of the sub-range
   * @param length the upper-bound (exclusive) the range
   * @return `fromIndex` if the sub-range within bounds of the range
   * @throws IndexOutOfBoundsException if the sub-range is out of bounds
   */
  public static long checkFromToIndex(long fromIndex, long toIndex, long length);

  /**
   * Checks if the sub-range from `fromIndex` (inclusive) to `fromIndex + size` (exclusive) is within the bounds of range from `0` (inclusive) to `length` (exclusive).
   * @param fromIndex the lower-bound (inclusive) of the sub-interval
   * @param size the size of the sub-range
   * @param length the upper-bound (exclusive) of the range
   * @return `fromIndex` if the sub-range within bounds of the range
   * @throws IndexOutOfBoundsException if the sub-range is out of bounds
   */
  public static long checkFromIndexSize(long fromIndex, long size, long length);
}
