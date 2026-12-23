import java.lang.classfile.CompoundElement;

/**
 * A `class` file structure that can be viewed as a composition of its member structures.
 */
public interface CompoundElement extends ClassFileElement, Iterable {

  /**
   * Invokes the provided handler with each member element in this compound element.
   * @param consumer the handler
   */
  public void forEach(Consumer<? super E> consumer);

  /**
   * {@return an `Iterator` describing all member elements in this compound element}
   */
  public Iterator<E> iterator();

  /**
   * {@return a `Stream` containing all member elements in this compound element}
   */
  public Stream<E> elementStream();

  /**
   * {@return a `List` containing all member elements in this compound element}
   */
  public List<E> elementList();

  /**
   * {@return a text representation of the compound element and its contents for debugging purposes}
   */
  public String toDebugString();
}
