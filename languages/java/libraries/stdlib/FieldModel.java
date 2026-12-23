import java.lang.classfile.FieldModel;

/**
 * Models a field.
 */
public interface FieldModel extends CompoundElement, AttributedElement, ClassElement {

  /**
   * Returns the access flags.
   */
  public AccessFlags flags();

  /**
   * Returns the class model this field is a member of, if known.
   */
  public Optional<ClassModel> parent();

  /**
   * Returns the name of this field.
   */
  public Utf8Entry fieldName();

  /**
   * Returns the field descriptor string of this field.
   */
  public Utf8Entry fieldType();

  /**
   * Returns the field type, as a symbolic descriptor.
   */
  public ClassDesc fieldTypeSymbol();
}
