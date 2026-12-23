import groovy.swing.impl.ListWrapperListModel;

/** Use `groovy.swing.impl.ListWrapperListModel` to access these members. */
class ListWrapperListModel {

  /** Appends the supplied element to the backing list and notifies listeners. */
  boolean add(E e);

  /** Inserts an element at the supplied index and notifies listeners. */
  void add(int i, E e);

  /** Appends every element from the supplied collection and notifies listeners when anything was added. */
  boolean addAll(Collection<? extends E> es);

  /** Inserts every element from the supplied collection at the supplied index. */
  boolean addAll(int i, Collection<? extends E> es);

  /** Removes every element from the backing list and notifies listeners. */
  void clear();

  /** Returns whether the backing list contains the supplied element. */
  boolean contains(Object o);

  /** Returns whether the backing list contains every supplied element. */
  boolean containsAll(Collection<?> objects);

  /** Returns the element at the supplied index. */
  E get(int i);

  /** Returns the live backing list. */
  List<E> getDelegateList();

  /** Returns the element at the supplied index from the backing list. */
  Object getElementAt(int i);

  /** Returns the number of elements currently exposed by the backing list. */
  int getSize();

  /** Returns the first index of the supplied element in the backing list. */
  int indexOf(Object o);

  /** Returns whether the backing list is empty. */
  boolean isEmpty();

  /** Returns an iterator over the backing list. */
  Iterator<E> iterator();

  /** Returns the last index of the supplied element in the backing list. */
  int lastIndexOf(Object o);

  /** Returns a list iterator over the backing list. */
  ListIterator<E> listIterator();

  /** Returns a list iterator that starts at the supplied index. */
  ListIterator<E> listIterator(int i);

  /** Removes the element at the supplied index and notifies listeners. */
  E remove(int i);

  /** Removes the supplied element from the backing list and notifies listeners when it was present. */
  boolean remove(Object o);

  /** Removes the inclusive index range from the backing list and notifies listeners. */
  void removeRange(int fromIndex, int toIndex);

  /** Replaces the element at the supplied index and fires a content-changed event. */
  E set(int i, E e);

  /** Copies the backing list into a new object array. */
  Object[] toArray();

  /** Copies the backing list into the supplied destination array. */
  <T> public T[] toArray(T[] ts);

}
