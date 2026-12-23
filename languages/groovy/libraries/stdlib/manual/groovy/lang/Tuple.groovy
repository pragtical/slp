import groovy.lang.Tuple;

/** Use `groovy.lang.Tuple` to access these members. */
class Tuple {

  /** Creates and returns a copy of this object. The precise meaning of "copy" may depend on the class of the object. The general intent is that, for any object x, the expression: */
  Tuple<E> clone();

  /** Compares this object with the specified object for order. Returns a negative integer, zero, or a positive integer as this object is less than, equal to, or greater than the specified object. */
  int compareTo(Tuple<E> other);

  /** Compares the specified object with this list for equality. Returns true if and only if the specified object is also a list, both lists have the same size, and all corresponding pairs of elements in the two lists are equal. (Two elements e1 and e2 are equal if (e1==null ? e2==null : e1.equals(e2)).) In other words, two lists are defined to be equal if they contain the same elements in the same order. */
  boolean equals(Object o);

  /** Returns the element at the specified position in this list. */
  E get(int index);

  /** Returns the hash code value for this list. */
  int hashCode();

  /** Call `Tuple.size()`. */
  int size();

  /** Returns a view of the portion of this list between the specified fromIndex, inclusive, and toIndex, exclusive. (If fromIndex and toIndex are equal, the returned list is empty.) The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice-versa. The returned list supports all of the optional list operations supported by this list. */
  List<E> subList(int fromIndex, int toIndex);

  /** Returns a tuple containing the specified range of elements. */
  Tuple<E> subTuple(int fromIndex, int toIndex);

  /** Returns an array containing all of the elements in this collection. If this collection makes any guarantees as to what order its elements are returned by its iterator, this method must return the elements in the same order. The returned array's runtime component type is Object. */
  E[] toArray();

  /** Returns an array containing all of the elements in this collection; the runtime type of the returned array is that of the specified array. If the collection fits in the specified array, it is returned therein. Otherwise, a new array is allocated with the runtime type of the specified array and the size of this collection. */
  <T> public T[] toArray(T[] a);

  /** Construct a tuple of degree 0. */
  static Tuple0 tuple();

  /** Construct a tuple of degree 1. */
  <T1> public static Tuple1<T1> tuple(T1 v1);

  /** Construct a tuple of degree 2. */
  <T1, T2> public static Tuple2<T1, T2> tuple(T1 v1, T2 v2);

  /** Construct a tuple of degree 3. */
  <T1, T2, T3> public static Tuple3<T1, T2, T3> tuple(T1 v1, T2 v2, T3 v3);

  /** Construct a tuple of degree 4. */
  <T1, T2, T3, T4> public static Tuple4<T1, T2, T3, T4> tuple(T1 v1, T2 v2, T3 v3, T4 v4);

  /** Construct a tuple of degree 5. */
  <T1, T2, T3, T4, T5> public static Tuple5<T1, T2, T3, T4, T5> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5);

  /** Construct a tuple of degree 6. */
  <T1, T2, T3, T4, T5, T6> public static Tuple6<T1, T2, T3, T4, T5, T6> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6);

  /** Construct a tuple of degree 7. */
  <T1, T2, T3, T4, T5, T6, T7> public static Tuple7<T1, T2, T3, T4, T5, T6, T7> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7);

  /** Construct a tuple of degree 8. */
  <T1, T2, T3, T4, T5, T6, T7, T8> public static Tuple8<T1, T2, T3, T4, T5, T6, T7, T8> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8);

  /** Construct a tuple of degree 9. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9> public static Tuple9<T1, T2, T3, T4, T5, T6, T7, T8, T9> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9);

  /** Construct a tuple of degree 10. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10> public static Tuple10<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10);

  /** Construct a tuple of degree 11. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11> public static Tuple11<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11);

  /** Construct a tuple of degree 12. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12> public static Tuple12<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11, T12 v12);

  /** Construct a tuple of degree 13. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13> public static Tuple13<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11, T12 v12, T13 v13);

  /** Construct a tuple of degree 14. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14> public static Tuple14<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11, T12 v12, T13 v13, T14 v14);

  /** Construct a tuple of degree 15. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15> public static Tuple15<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11, T12 v12, T13 v13, T14 v14, T15 v15);

  /** Construct a tuple of degree 16. */
  <T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16> public static Tuple16<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16> tuple(T1 v1, T2 v2, T3 v3, T4 v4, T5 v5, T6 v6, T7 v7, T8 v8, T9 v9, T10 v10, T11 v11, T12 v12, T13 v13, T14 v14, T15 v15, T16 v16);

}
