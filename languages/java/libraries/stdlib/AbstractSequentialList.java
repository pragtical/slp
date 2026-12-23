import java.util.AbstractSequentialList;

/**
 * This class provides a skeletal implementation of the `List` interface to minimize the effort required to implement this interface backed by a "sequential access" data store (such as a linked list).
 */
public class AbstractSequentialList extends AbstractList {

  /**
   * Returns the element at the specified position in this list.
   */
  public E get(int index);

  /**
   * Replaces the element at the specified position in this list with the specified element (optional operation).
   */
  public E set(int index, E element);

  /**
   * Inserts the specified element at the specified position in this list (optional operation).
   */
  public void add(int index, E element);

  /**
   * Removes the element at the specified position in this list (optional operation).
   */
  public E remove(int index);

  /**
   * Inserts all of the elements in the specified collection into this list at the specified position (optional operation).
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Returns an iterator over the elements in this list (in proper sequence).
   * @return an iterator over the elements in this list (in proper sequence)
   */
  public Iterator<E> iterator();

  /**
   * Returns a list iterator over the elements in this list (in proper sequence).
   * @param index index of first element to be returned from the list iterator (by a call to the `next` method)
   * @return a list iterator over the elements in this list (in proper sequence)
   */
  public ListIterator<E> listIterator(int index);
}
