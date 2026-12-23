import java.util.ListIterator;

/**
 * An iterator for lists that allows the programmer to traverse the list in either direction, modify the list during iteration, and obtain the iterator's current position in the list.
 */
public interface ListIterator extends Iterator {

  /**
   * Returns `true` if this list iterator has more elements when traversing the list in the forward direction.
   * @return `true` if the list iterator has more elements when traversing the list in the forward direction
   */
  public boolean hasNext();

  /**
   * Returns the next element in the list and advances the cursor position.
   * @return the next element in the list
   * @throws NoSuchElementException if the iteration has no next element
   */
  public E next();

  /**
   * Returns `true` if this list iterator has more elements when traversing the list in the reverse direction.
   * @return `true` if the list iterator has more elements when traversing the list in the reverse direction
   */
  public boolean hasPrevious();

  /**
   * Returns the previous element in the list and moves the cursor position backwards.
   * @return the previous element in the list
   * @throws NoSuchElementException if the iteration has no previous element
   */
  public E previous();

  /**
   * Returns the index of the element that would be returned by a subsequent call to `#next`.
   * @return the index of the element that would be returned by a subsequent call to `next`, or list size if the list iterator is at the end of the list
   */
  public int nextIndex();

  /**
   * Returns the index of the element that would be returned by a subsequent call to `#previous`.
   * @return the index of the element that would be returned by a subsequent call to `previous`, or -1 if the list iterator is at the beginning of the list
   */
  public int previousIndex();

  /**
   * Removes from the list the last element that was returned by `#next` or `#previous` (optional operation).
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this list iterator
   * @throws IllegalStateException if neither `next` nor `previous` have been called, or `remove` or `add` have been called after the last call to `next` or `previous`
   */
  public void remove();

  /**
   * Replaces the last element returned by `#next` or `#previous` with the specified element (optional operation).
   * @param e the element with which to replace the last element returned by `next` or `previous`
   * @throws UnsupportedOperationException if the `set` operation is not supported by this list iterator
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws IllegalArgumentException if some aspect of the specified element prevents it from being added to this list
   * @throws IllegalStateException if neither `next` nor `previous` have been called, or `remove` or `add` have been called after the last call to `next` or `previous`
   */
  public void set(E e);

  /**
   * Inserts the specified element into the list (optional operation).
   * @param e the element to insert
   * @throws UnsupportedOperationException if the `add` method is not supported by this list iterator
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws IllegalArgumentException if some aspect of this element prevents it from being added to this list
   */
  public void add(E e);
}
