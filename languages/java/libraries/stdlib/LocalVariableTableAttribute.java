import java.lang.classfile.attribute.LocalVariableTableAttribute;

/**
 * Models the `LocalVariableTable` attribute (JVMS 4.7.13), which records debug information about local variables.
 */
public interface LocalVariableTableAttribute extends Attribute {

  /**
   * Returns debug information for the local variables in this method.
   */
  public List<LocalVariableInfo> localVariables();

  /**
   * Returns a `LocalVariableTable` attribute.
   * @param locals the local variable descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static LocalVariableTableAttribute of(List<LocalVariableInfo> locals);
}
