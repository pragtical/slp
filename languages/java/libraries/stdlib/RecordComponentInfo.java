import java.lang.classfile.attribute.RecordComponentInfo;

/**
 * Models a single record component in the `RecordAttribute`.
 */
public interface RecordComponentInfo extends AttributedElement {

  /**
   * Returns the name of this component.
   */
  public Utf8Entry name();

  /**
   * Returns the field descriptor string of this component.
   */
  public Utf8Entry descriptor();

  /**
   * Returns the symbolic field descriptor of this component.
   */
  public ClassDesc descriptorSymbol();

  /**
   * Returns a record component description.
   * @param name the component name
   * @param descriptor the component field descriptor string
   * @param attributes the component attributes
   * @throws IllegalArgumentException if the number of attributes exceeds the limit of `u2`
   */
  public static RecordComponentInfo of(Utf8Entry name, Utf8Entry descriptor, List<Attribute<?>> attributes);

  /**
   * Returns a record component description.
   * @param name the component name
   * @param descriptor the component field descriptor sting
   * @param attributes the component attributes
   * @throws IllegalArgumentException if the number of attributes exceeds the limit of `u2`
   */
  public static RecordComponentInfo of(Utf8Entry name, Utf8Entry descriptor, Attribute<?>... attributes);

  /**
   * Returns a record component description.
   * @param name the component name
   * @param descriptor the component symbolic field descriptor
   * @param attributes the component attributes
   * @throws IllegalArgumentException if the number of attributes exceeds the limit of `u2`
   */
  public static RecordComponentInfo of(String name, ClassDesc descriptor, List<Attribute<?>> attributes);

  /**
   * Returns a record component description.
   * @param name the component name
   * @param descriptor the component symbolic field descriptor
   * @param attributes the component attributes
   * @throws IllegalArgumentException if the number of attributes exceeds the limit of `u2`
   */
  public static RecordComponentInfo of(String name, ClassDesc descriptor, Attribute<?>... attributes);
}
