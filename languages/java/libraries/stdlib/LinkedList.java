import java.util.LinkedList;

/**
 * Doubly-linked list implementation of the `List` and `Deque` interfaces.
 */
public class LinkedList extends AbstractSequentialList, List, Deque, Cloneable, Serializable {

  /**
   * Constructs an empty list.
   */
  public LinkedList();

  /**
   * Constructs a list containing the elements of the specified collection, in the order they are returned by the collection's iterator.
   * @param c the collection whose elements are to be placed into this list
   * @throws NullPointerException if the specified collection is null
   */
  public LinkedList(Collection<? extends E> c);

  /**
   * Returns the first element in this list.
   * @return the first element in this list
   * @throws NoSuchElementException if this list is empty
   */
  public E getFirst();

  /**
   * Returns the last element in this list.
   * @return the last element in this list
   * @throws NoSuchElementException if this list is empty
   */
  public E getLast();

  /**
   * Removes and returns the first element from this list.
   * @return the first element from this list
   * @throws NoSuchElementException if this list is empty
   */
  public E removeFirst();

  /**
   * Removes and returns the last element from this list.
   * @return the last element from this list
   * @throws NoSuchElementException if this list is empty
   */
  public E removeLast();

  /**
   * Inserts the specified element at the beginning of this list.
   * @param e the element to add
   */
  public void addFirst(E e);

  /**
   * Appends the specified element to the end of this list.
   * @param e the element to add
   */
  public void addLast(E e);

  /**
   * Returns `true` if this list contains the specified element.
   * @param o element whose presence in this list is to be tested
   * @return `true` if this list contains the specified element
   */
  public boolean contains(Object o);

  /**
   * Returns the number of elements in this list.
   * @return the number of elements in this list
   */
  public int size();

  /**
   * Appends the specified element to the end of this list.
   * @param e element to be appended to this list
   * @return `true` (as specified by `Collection#add`)
   */
  public boolean add(E e);

  /**
   * Removes the first occurrence of the specified element from this list, if it is present.
   * @param o element to be removed from this list, if present
   * @return `true` if this list contained the specified element
   */
  public boolean remove(Object o);

  /**
   * Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's iterator.
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(Collection<? extends E> c);

  /**
   * Inserts all of the elements in the specified collection into this list, starting at the specified position.
   * @param index index at which to insert the first element from the specified collection
   * @param c collection containing elements to be added to this list
   * @return `true` if this list changed as a result of the call
   * @throws NullPointerException if the specified collection is null
   */
  public boolean addAll(int index, Collection<? extends E> c);

  /**
   * Removes all of the elements from this list.
   */
  public void clear();

  /**
   * Returns the element at the specified position in this list.
   * @param index index of the element to return
   * @return the element at the specified position in this list
   */
  public E get(int index);

  /**
   * Replaces the element at the specified position in this list with the specified element.
   * @param index index of the element to replace
   * @param element element to be stored at the specified position
   * @return the element previously at the specified position
   */
  public E set(int index, E element);

  /**
   * Inserts the specified element at the specified position in this list.
   * @param index index at which the specified element is to be inserted
   * @param element element to be inserted
   */
  public void add(int index, E element);

  /**
   * Removes the element at the specified position in this list.
   * @param index the index of the element to be removed
   * @return the element previously at the specified position
   */
  public E remove(int index);

  /**
   * Returns the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the first occurrence of the specified element in this list, or -1 if this list does not contain the element
   */
  public int indexOf(Object o);

  /**
   * Returns the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element.
   * @param o element to search for
   * @return the index of the last occurrence of the specified element in this list, or -1 if this list does not contain the element
   */
  public int lastIndexOf(Object o);

  /**
   * Retrieves, but does not remove, the head (first element) of this list.
   * @return the head of this list, or `null` if this list is empty
   */
  public E peek();

  /**
   * Retrieves, but does not remove, the head (first element) of this list.
   * @return the head of this list
   * @throws NoSuchElementException if this list is empty
   */
  public E element();

  /**
   * Retrieves and removes the head (first element) of this list.
   * @return the head of this list, or `null` if this list is empty
   */
  public E poll();

  /**
   * Retrieves and removes the head (first element) of this list.
   * @return the head of this list
   * @throws NoSuchElementException if this list is empty
   */
  public E remove();

  /**
   * Adds the specified element as the tail (last element) of this list.
   * @param e the element to add
   * @return `true` (as specified by `Queue#offer`)
   */
  public boolean offer(E e);

  /**
   * Inserts the specified element at the front of this list.
   * @param e the element to insert
   * @return `true` (as specified by `Deque#offerFirst`)
   */
  public boolean offerFirst(E e);

  /**
   * Inserts the specified element at the end of this list.
   * @param e the element to insert
   * @return `true` (as specified by `Deque#offerLast`)
   */
  public boolean offerLast(E e);

  /**
   * Retrieves, but does not remove, the first element of this list, or returns `null` if this list is empty.
   * @return the first element of this list, or `null` if this list is empty
   */
  public E peekFirst();

  /**
   * Retrieves, but does not remove, the last element of this list, or returns `null` if this list is empty.
   * @return the last element of this list, or `null` if this list is empty
   */
  public E peekLast();

  /**
   * Retrieves and removes the first element of this list, or returns `null` if this list is empty.
   * @return the first element of this list, or `null` if this list is empty
   */
  public E pollFirst();

  /**
   * Retrieves and removes the last element of this list, or returns `null` if this list is empty.
   * @return the last element of this list, or `null` if this list is empty
   */
  public E pollLast();

  /**
   * Pushes an element onto the stack represented by this list.
   * @param e the element to push
   */
  public void push(E e);

  /**
   * Pops an element from the stack represented by this list.
   * @return the element at the front of this list (which is the top of the stack represented by this list)
   * @throws NoSuchElementException if this list is empty
   */
  public E pop();

  /**
   * Removes the first occurrence of the specified element in this list (when traversing the list from head to tail).
   * @param o element to be removed from this list, if present
   * @return `true` if the list contained the specified element
   */
  public boolean removeFirstOccurrence(Object o);

  /**
   * Removes the last occurrence of the specified element in this list (when traversing the list from head to tail).
   * @param o element to be removed from this list, if present
   * @return `true` if the list contained the specified element
   */
  public boolean removeLastOccurrence(Object o);

  /**
   * Returns a list-iterator of the elements in this list (in proper sequence), starting at the specified position in the list.
   * @param index index of the first element to be returned from the list-iterator (by a call to `next`)
   * @return a ListIterator of the elements in this list (in proper sequence), starting at the specified position in the list
   */
  public ListIterator<E> listIterator(int index);

  /**
   * Returns an iterator over the elements in this deque in reverse sequential order.
   * @return an iterator over the elements in this deque in reverse sequence
   */
  public Iterator<E> descendingIterator();

  /**
   * Returns a shallow copy of this `LinkedList`.
   * @return a shallow copy of this `LinkedList` instance
   */
  public Object clone();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element).
   * @return an array containing all of the elements in this list in proper sequence
   */
  public Object[] toArray();

  /**
   * Returns an array containing all of the elements in this list in proper sequence (from first to last element); the runtime type of the returned array is that of the specified array.
   * @param a the array into which the elements of the list are to be stored, if it is big enough; otherwise, a new array of the same runtime type is allocated for this purpose.
   * @return an array containing the elements of the list
   * @throws ArrayStoreException if the runtime type of the specified array is not a supertype of the runtime type of every element in this list
   * @throws NullPointerException if the specified array is null
   */
  public T[] toArray(T[] a);

  /**
   * Creates a late-binding and fail-fast `Spliterator` over the elements in this list.
   * @return a `Spliterator` over the elements in this list
   */
  public Spliterator<E> spliterator();

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public LinkedList<E> reversed();
}
