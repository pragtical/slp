import java.util.SequencedCollection;

/**
 * A collection that has a well-defined encounter order, that supports operations at both ends, and that is reversible.
 */
public interface SequencedCollection extends Collection {

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public SequencedCollection<E> reversed();

  /**
   * Adds an element as the first element of this collection (optional operation).
   * @param e the element to be added
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public void addFirst(E e);

  /**
   * Adds an element as the last element of this collection (optional operation).
   * @param e the element to be added.
   * @throws NullPointerException if the specified element is null and this collection does not permit null elements
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public void addLast(E e);

  /**
   * Gets the first element of this collection.
   * @return the retrieved element
   * @throws NoSuchElementException if this collection is empty
   */
  public E getFirst();

  /**
   * Gets the last element of this collection.
   * @return the retrieved element
   * @throws NoSuchElementException if this collection is empty
   */
  public E getLast();

  /**
   * Removes and returns the first element of this collection (optional operation).
   * @return the removed element
   * @throws NoSuchElementException if this collection is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public E removeFirst();

  /**
   * Removes and returns the last element of this collection (optional operation).
   * @return the removed element
   * @throws NoSuchElementException if this collection is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public E removeLast();
}
