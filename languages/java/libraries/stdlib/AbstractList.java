import java.util.AbstractList;

/**
 * This class provides a skeletal implementation of the `List` interface to minimize the effort required to implement this interface backed by a "random access" data store (such as an array).
 */
public class AbstractList extends AbstractCollection, List {

  /**
   * Appends the specified element to the end of this list (optional operation).
   * @param e element to be appended to this list
   * @return `true` (as specified by `Collection#add`)
   * @throws UnsupportedOperationException if the `add` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of this element prevents it from being added to this list
   */
  public boolean add(E e);

  /**
   * Returns the element at the specified position in this list.
   * @param index index of the element to return
   * @return the element at the specified position in this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E get(int index);

  /**
   * Replaces the element at the specified position in this list with the specified element (optional operation).
   * @param index index of the element to replace
   * @param element element to be stored at the specified position
   * @return the element previously at the specified position
   * @throws UnsupportedOperationException if the `set` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E set(int index, E element);

  /**
   * Inserts the specified element at the specified position in this list (optional operation).
   * @param index index at which the specified element is to be inserted
   * @param element element to be inserted
   * @throws UnsupportedOperationException if the `add` operation is not supported by this list
   * @throws ClassCastException if the class of the specified element prevents it from being added to this list
   * @throws NullPointerException if the specified element is null and this list does not permit null elements
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public void add(int index, E element);

  /**
   * Removes the element at the specified position in this list (optional operation).
   * @param index the index of the element to be removed
   * @return the element previously at the specified position
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index >= size()`)
   */
  public E remove(int index);

  /**
   * Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int indexOf(Object o);

  /**
   * Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element
   * @throws ClassCastException if the type of the specified element is incompatible with this list (optional)
   * @throws NullPointerException if the specified element is null and this list does not permit null elements (optional)
   */
  public int lastIndexOf(Object o);

  /**
   * Removes all of the elements from this list (optional operation).
   * @throws UnsupportedOperationException if the `clear` operation is not supported by this list
   */
  public void clear();

  /**
   * Inserts all of the elements in the specified collection into this list at the specified position (optional operation).
   * @param index index at which to insert the first element from the specified collection
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws UnsupportedOperationException if the `addAll` operation is not supported by this list
   * @throws ClassCastException if the class of an element of the specified collection prevents it from being added to this list
   * @throws NullPointerException if the specified collection contains one or more null elements and this list does not permit null elements, or if the specified collection is null
   * @throws IllegalArgumentException if some property of an element of the specified collection prevents it from being added to this list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Returns an iterator over the elements in this list in proper sequence.
   * @return an iterator over the elements in this list in proper sequence
   */
  public Iterator<E> iterator();

  /**
   * Returns a list iterator over the elements in this list (in proper sequence).
   * @return a list iterator over the elements in this list (in proper sequence)
   */
  public ListIterator<E> listIterator();

  /**
   * Returns a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list.
   * @param index index of the first element to be returned from the list iterator (by a call to `next`)
   * @return a list iterator over the elements in this list (in proper sequence), starting at the specified position in the list
   * @throws IndexOutOfBoundsException if the index is out of range (`index < 0 || index > size()`)
   */
  public ListIterator<E> listIterator(int index);

  /**
   * Returns a view of the portion of this list between the specified `fromIndex`, inclusive, and `toIndex`, exclusive.
   * @param fromIndex low endpoint (inclusive) of the subList
   * @param toIndex high endpoint (exclusive) of the subList
   * @return a view of the specified range within this list
   * @throws IndexOutOfBoundsException for an illegal endpoint index value (`fromIndex < 0 || toIndex > size || fromIndex > toIndex`)
   */
  public List<E> subList(int fromIndex, int toIndex);

  /**
   * Compares the specified object with this list for equality.
   * @param o the object to be compared for equality with this list
   * @return `true` if the specified object is equal to this list
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this list.
   * @return the hash code value for this list
   */
  public int hashCode();
}
