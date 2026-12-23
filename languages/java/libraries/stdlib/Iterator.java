import java.util.Iterator;

/**
 * An iterator over a collection.
 */
public interface Iterator {

  /**
   * Returns `true` if the iteration has more elements.
   * @return `true` if the iteration has more elements
   */
  public boolean hasNext();

  /**
   * Returns the next element in the iteration.
   * @return the next element in the iteration
   * @throws NoSuchElementException if the iteration has no more elements
   */
  public E next();

  /**
   * Removes from the underlying collection the last element returned by this iterator (optional operation).
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this iterator
   * @throws IllegalStateException if the `next` method has not yet been called, or the `remove` method has already been called after the last call to the `next` method
   */
  public void remove();

  /**
   * Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
   * @param action The action to be performed for each element
   * @throws NullPointerException if the specified action is null
   */
  public void forEachRemaining(Consumer<? super E> action);
}
