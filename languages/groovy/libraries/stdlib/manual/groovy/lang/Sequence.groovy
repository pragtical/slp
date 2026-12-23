import groovy.lang.Sequence;

/** Use `groovy.lang.Sequence` to access these members. */
class Sequence {

  /** Inserts the specified element at the specified position in this list. Shifts the element currently at that position (if any) and any subsequent elements to the right (adds one to their indices). */
  void add(int index, Object element);

  /** Appends the specified element to the end of this list. */
  boolean add(Object element);

  /** Inserts all of the elements in the specified collection into this list, starting at the specified position. Shifts the element currently at that position (if any) and any subsequent elements to the right (increases their indices). The new elements will appear in the list in the order that they are returned by the specified collection's iterator. */
  boolean addAll(int index, Collection c);

  /** Appends all of the elements in the specified collection to the end of this list, in the order that they are returned by the specified collection's Iterator. The behavior of this operation is undefined if the specified collection is modified while the operation is in progress. (This implies that the behavior of this call is undefined if the specified collection is this list, and this list is nonempty.) */
  boolean addAll(Collection c);

  /** Removes all of the elements from this list. The list will be empty after this call returns. */
  void clear();

  /** Compares this sequence with another sequence using Groovy equality. */
  boolean equals(Sequence that);

  /** Compares the specified object with this list for equality. Returns true if and only if the specified object is also a list, both lists have the same size, and all corresponding pairs of elements in the two lists are equal. (Two elements e1 and e2 are equal if (e1==null ? e2==null : e1.equals(e2)).) In other words, two lists are defined to be equal if they contain the same elements in the same order. */
  boolean equals(Object that);

  /** * Returns the metaclass for a given class. * * */
  MetaClass getMetaClass();

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Returns the hash code value for this list. */
  int hashCode();

  /** * Invokes the given method. * * */
  Object invokeMethod(String name, Object args);

  /** Returns the minimum allowed size for this sequence. */
  int minimumSize();

  /** Removes the element at the specified position in this list. Shifts any subsequent elements to the left (subtracts one from their indices). */
  Object remove(int index);

  /** Replaces the element at the specified position in this list with the specified element. */
  Object set(int index, Object element);

  /** Sets the contents of this sequence to that of the given collection. */
  void set(Collection collection);

  /** * Allows the MetaClass to be replaced with a derived implementation. * * */
  void setMetaClass(MetaClass metaClass);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/Sequence.html */
  Class type();

}
