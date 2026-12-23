/**
 * Implementing this interface allows an object to be the target of the enhanced `for` statement (sometimes called the "for-each loop" statement).
 */
public interface Iterable {

  /**
   * Returns an iterator over elements of type `T`.
   * @return an Iterator.
   */
  public Iterator<T> iterator();

  /**
   * Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
   * @param action The action to be performed for each element
   * @throws NullPointerException if the specified action is null
   */
  public void forEach(Consumer<? super T> action);

  /**
   * Creates a `Spliterator` over the elements described by this `Iterable`.
   * @return a `Spliterator` over the elements described by this `Iterable`.
   */
  public Spliterator<T> spliterator();
}
