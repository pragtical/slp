import java.lang.classfile.AttributeMapper;

/**
 * Bidirectional mapper between the `class` file representation of an attribute and its API model.
 */
public interface AttributeMapper {

  /**
   * Returns the name of the attribute.
   */
  public String name();

  /**
   * Creates an `Attribute` instance from a `class` file for the Class-File API.
   * @param enclosing the structure in which this attribute appears
   * @param cf provides access to the `class` file to read from
   * @param pos the offset into the `class` file at which the contents of the attribute starts
   * @return the read attribute
   */
  public A readAttribute(AttributedElement enclosing, ClassReader cf, int pos);

  /**
   * Writes an `Attribute` instance to a `class` file for the Class-File API.
   * @param buf the `BufWriter` to which the attribute should be written
   * @param attr the attribute to write
   * @throws IllegalArgumentException if some data in the API model of the attribute is invalid for the `class` file format
   */
  public void writeAttribute(BufWriter buf, A attr);

  /**
   * {@return whether this attribute may appear more than once in one structure}
   */
  public boolean allowMultiple();

  /**
   * Returns the data dependency of this attribute on the `class` file.
   */
  public AttributeStability stability();
}
