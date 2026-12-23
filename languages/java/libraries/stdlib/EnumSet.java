import java.util.EnumSet;

/**
 * A specialized `Set` implementation for use with enum types.
 */
public class EnumSet extends AbstractSet, Cloneable, Serializable {

  /**
   * Creates an empty enum set with the specified element type.
   * @param elementType the class object of the element type for this enum set
   * @return An empty enum set of the specified type.
   * @throws NullPointerException if `elementType` is null
   */
  public static EnumSet<E> noneOf(Class<E> elementType);

  /**
   * Creates an enum set containing all of the elements in the specified element type.
   * @param elementType the class object of the element type for this enum set
   * @return An enum set containing all the elements in the specified type.
   * @throws NullPointerException if `elementType` is null
   */
  public static EnumSet<E> allOf(Class<E> elementType);

  /**
   * Creates an enum set with the same element type as the specified enum set, initially containing the same elements (if any).
   * @param s the enum set from which to initialize this enum set
   * @return A copy of the specified enum set.
   * @throws NullPointerException if `s` is null
   */
  public static EnumSet<E> copyOf(EnumSet<E> s);

  /**
   * Creates an enum set initialized from the specified collection.
   * @param c the collection from which to initialize this enum set
   * @return An enum set initialized from the given collection.
   * @throws IllegalArgumentException if `c` is not an `EnumSet` instance and contains no elements
   * @throws NullPointerException if `c` is null
   */
  public static EnumSet<E> copyOf(Collection<E> c);

  /**
   * Creates an enum set with the same element type as the specified enum set, initially containing all the elements of this type that are not contained in the specified set.
   * @param s the enum set from whose complement to initialize this enum set
   * @return The complement of the specified set in this set
   * @throws NullPointerException if `s` is null
   */
  public static EnumSet<E> complementOf(EnumSet<E> s);

  /**
   * Creates an enum set initially containing the specified element.
   * @param e the element that this set is to contain initially
   * @throws NullPointerException if `e` is null
   * @return an enum set initially containing the specified element
   */
  public static EnumSet<E> of(E e);

  /**
   * Creates an enum set initially containing the specified elements.
   * @param e1 an element that this set is to contain initially
   * @param e2 another element that this set is to contain initially
   * @throws NullPointerException if any parameters are null
   * @return an enum set initially containing the specified elements
   */
  public static EnumSet<E> of(E e1, E e2);

  /**
   * Creates an enum set initially containing the specified elements.
   * @param e1 an element that this set is to contain initially
   * @param e2 another element that this set is to contain initially
   * @param e3 another element that this set is to contain initially
   * @throws NullPointerException if any parameters are null
   * @return an enum set initially containing the specified elements
   */
  public static EnumSet<E> of(E e1, E e2, E e3);

  /**
   * Creates an enum set initially containing the specified elements.
   * @param e1 an element that this set is to contain initially
   * @param e2 another element that this set is to contain initially
   * @param e3 another element that this set is to contain initially
   * @param e4 another element that this set is to contain initially
   * @throws NullPointerException if any parameters are null
   * @return an enum set initially containing the specified elements
   */
  public static EnumSet<E> of(E e1, E e2, E e3, E e4);

  /**
   * Creates an enum set initially containing the specified elements.
   * @param e1 an element that this set is to contain initially
   * @param e2 another element that this set is to contain initially
   * @param e3 another element that this set is to contain initially
   * @param e4 another element that this set is to contain initially
   * @param e5 another element that this set is to contain initially
   * @throws NullPointerException if any parameters are null
   * @return an enum set initially containing the specified elements
   */
  public static EnumSet<E> of(E e1, E e2, E e3, E e4, E e5);

  /**
   * Creates an enum set initially containing the specified elements.
   * @param first an element that the set is to contain initially
   * @param rest the remaining elements the set is to contain initially
   * @throws NullPointerException if any of the specified elements are null, or if `rest` is null
   * @return an enum set initially containing the specified elements
   */
  public static EnumSet<E> of(E first, E... rest);

  /**
   * Creates an enum set initially containing all of the elements in the range defined by the two specified endpoints.
   * @param from the first element in the range
   * @param to the last element in the range
   * @throws NullPointerException if `from` or `to` are null
   * @throws IllegalArgumentException if `from.compareTo(to) > 0`
   * @return an enum set initially containing all of the elements in the range defined by the two specified endpoints
   */
  public static EnumSet<E> range(E from, E to);

  /**
   * Returns a copy of this set.
   * @return a copy of this set
   */
  public EnumSet<E> clone();

  /**
   * Creates a `Spliterator` over the elements in this collection.
   * @return a `Spliterator` over the elements in this collection
   */
  public Spliterator<E> spliterator();
}
