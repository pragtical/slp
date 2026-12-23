import groovy.lang.EmptyRange;

/** Use `groovy.lang.EmptyRange` to access these members. */
class EmptyRange {

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean add(T o);

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean addAll(Collection<? extends T> c);

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean addAll(int index, Collection<? extends T> c);

  /** Never true for an empty range. */
  boolean containsWithinBounds(Object o);

  /** Always throws IndexOutOfBoundsException for an empty range. */
  T get(int index);

  /** * The lower value in the range. * * */
  T getFrom();

  /** * The upper value in the range. * * */
  T getTo();

  /** Call `EmptyRange.inspect()`. */
  String inspect();

  /** Never true for an empty range. */
  boolean isReverse();

  /** Always throws UnsupportedOperationException for an empty range. */
  T remove(int index);

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean remove(Object o);

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean removeAll(Collection<?> c);

  /** Always throws UnsupportedOperationException for an empty range. */
  boolean retainAll(Collection<?> c);

  /** Always throws UnsupportedOperationException for an empty range. */
  T set(int index, T element);

  /** Always 0 for an empty range. */
  int size();

  /** Always returns an empty list for an empty range. */
  List<T> step(int step);

  /** Always does nothing for an empty range. */
  void step(int step, Closure closure);

  /** Returns a string representation of this collection. The string representation consists of a list of the collection's elements in the order they are returned by its iterator, enclosed in square brackets ("[]"). Adjacent elements are separated by the characters ", " (comma and space). Elements are converted to strings as by String.valueOf. */
  String toString();

}
