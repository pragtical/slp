import java.lang.classfile.attribute.ConstantValueAttribute;

/**
 * Models the `ConstantValue` attribute (JVMS 4.7.2), which indicates this field's value is a constant and that constant value.
 */
public interface ConstantValueAttribute extends Attribute, FieldElement {

  /**
   * Returns the constant value of the field.
   */
  public ConstantValueEntry constant();

  /**
   * Returns a `ConstantValue` attribute.
   * @param value the constant value
   */
  public static ConstantValueAttribute of(ConstantValueEntry value);

  /**
   * Returns a `ConstantValue` attribute.
   * @param value the constant value
   */
  public static ConstantValueAttribute of(ConstantDesc value);
}
