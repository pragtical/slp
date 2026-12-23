import java.util.Comparator;

/**
 * A comparison function, which imposes a total ordering on some collection of objects.
 */
public interface Comparator {

  /**
   * Compares its two arguments for order.
   * @param o1 the first object to be compared.
   * @param o2 the second object to be compared.
   * @return a negative integer, zero, or a positive integer as the first argument is less than, equal to, or greater than the second.
   * @throws NullPointerException if an argument is null and this comparator does not permit null arguments
   * @throws ClassCastException if the arguments' types prevent them from being compared by this comparator.
   */
  public int compare(T o1, T o2);

  /**
   * Indicates whether some other object is &quot;equal to&quot; this comparator.
   * @param obj the reference object with which to compare.
   * @return `true` only if the specified object is also a comparator and it imposes the same ordering as this comparator.
   */
  public boolean equals(Object obj);

  /**
   * Returns a comparator that imposes the reverse ordering of this comparator.
   * @return a comparator that imposes the reverse ordering of this comparator.
   */
  public Comparator<T> reversed();

  /**
   * Returns the greater of two values according to this comparator.
   * @param o1 an argument.
   * @param o2 another argument.
   * @return the larger of `o1` and `o2` according to this comparator.
   * @throws NullPointerException if an argument is null and this comparator does not permit null arguments
   * @throws ClassCastException if the arguments' types prevent them from being compared by this comparator.
   */
  public U max(U o1, U o2);

  /**
   * Returns the smaller of two values according to this comparator.
   * @param o1 an argument.
   * @param o2 another argument.
   * @return the smaller of `o1` and `o2` according to this comparator.
   * @throws NullPointerException if an argument is null and this comparator does not permit null arguments
   * @throws ClassCastException if the arguments' types prevent them from being compared by this comparator.
   */
  public U min(U o1, U o2);

  /**
   * Returns a lexicographic-order comparator with another comparator.
   * @param other the other comparator to be used when this comparator compares two objects that are equal.
   * @return a lexicographic-order comparator composed of this and then the other comparator
   * @throws NullPointerException if the argument is null.
   */
  public Comparator<T> thenComparing(Comparator<? super T> other);

  /**
   * Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
   * @param keyExtractor the function used to extract the sort key
   * @param keyComparator the `Comparator` used to compare the sort key
   * @return a lexicographic-order comparator composed of this comparator and then comparing on the key extracted by the keyExtractor function
   * @throws NullPointerException if either argument is null.
   */
  public Comparator<T> thenComparing(Function<? super T, ? extends U> keyExtractor, Comparator<? super U> keyComparator);

  /**
   * Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
   * @param keyExtractor the function used to extract the `Comparable` sort key
   * @return a lexicographic-order comparator composed of this and then the `Comparable` sort key.
   * @throws NullPointerException if the argument is null.
   */
  public Comparator<T> thenComparing(Function<? super T, ? extends U> keyExtractor);

  /**
   * Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
   * @param keyExtractor the function used to extract the integer sort key
   * @return a lexicographic-order comparator composed of this and then the `int` sort key
   * @throws NullPointerException if the argument is null.
   */
  public Comparator<T> thenComparingInt(ToIntFunction<? super T> keyExtractor);

  /**
   * Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
   * @param keyExtractor the function used to extract the long sort key
   * @return a lexicographic-order comparator composed of this and then the `long` sort key
   * @throws NullPointerException if the argument is null.
   */
  public Comparator<T> thenComparingLong(ToLongFunction<? super T> keyExtractor);

  /**
   * Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
   * @param keyExtractor the function used to extract the double sort key
   * @return a lexicographic-order comparator composed of this and then the `double` sort key
   * @throws NullPointerException if the argument is null.
   */
  public Comparator<T> thenComparingDouble(ToDoubleFunction<? super T> keyExtractor);

  /**
   * Returns a comparator that imposes the reverse of the natural ordering.
   * @return a comparator that imposes the reverse of the natural ordering on `Comparable` objects.
   */
  public static Comparator<T> reverseOrder();

  /**
   * Returns a comparator that compares `Comparable` objects in natural order.
   * @return a comparator that imposes the natural ordering on `Comparable` objects.
   */
  public static Comparator<T> naturalOrder();

  /**
   * Returns a null-friendly comparator that considers `null` to be less than non-null.
   * @param comparator a `Comparator` for comparing non-null values
   * @return a comparator that considers `null` to be less than non-null, and compares non-null objects with the supplied `Comparator`.
   */
  public static Comparator<T> nullsFirst(Comparator<? super T> comparator);

  /**
   * Returns a null-friendly comparator that considers `null` to be greater than non-null.
   * @param comparator a `Comparator` for comparing non-null values
   * @return a comparator that considers `null` to be greater than non-null, and compares non-null objects with the supplied `Comparator`.
   */
  public static Comparator<T> nullsLast(Comparator<? super T> comparator);

  /**
   * Accepts a function that extracts a sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key using the specified `Comparator`.
   * @param keyExtractor the function used to extract the sort key
   * @param keyComparator the `Comparator` used to compare the sort key
   * @return a comparator that compares by an extracted key using the specified `Comparator`
   * @throws NullPointerException if either argument is null
   */
  public static Comparator<T> comparing(Function<? super T, ? extends U> keyExtractor, Comparator<? super U> keyComparator);

  /**
   * Accepts a function that extracts a `Comparable` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
   * @param keyExtractor the function used to extract the `Comparable` sort key
   * @return a comparator that compares by an extracted key
   * @throws NullPointerException if the argument is null
   */
  public static Comparator<T> comparing(Function<? super T, ? extends U> keyExtractor);

  /**
   * Accepts a function that extracts an `int` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
   * @param keyExtractor the function used to extract the integer sort key
   * @return a comparator that compares by an extracted key
   * @throws NullPointerException if the argument is null
   */
  public static Comparator<T> comparingInt(ToIntFunction<? super T> keyExtractor);

  /**
   * Accepts a function that extracts a `long` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
   * @param keyExtractor the function used to extract the long sort key
   * @return a comparator that compares by an extracted key
   * @throws NullPointerException if the argument is null
   */
  public static Comparator<T> comparingLong(ToLongFunction<? super T> keyExtractor);

  /**
   * Accepts a function that extracts a `double` sort key from a type `T`, and returns a `Comparator<T>` that compares by that sort key.
   * @param keyExtractor the function used to extract the double sort key
   * @return a comparator that compares by an extracted key
   * @throws NullPointerException if the argument is null
   */
  public static Comparator<T> comparingDouble(ToDoubleFunction<? super T> keyExtractor);
}
