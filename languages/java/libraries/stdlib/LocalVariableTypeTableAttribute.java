import java.lang.classfile.attribute.LocalVariableTypeTableAttribute;

/**
 * Models the `LocalVariableTypeTable` attribute (JVMS 4.7.14), which records debug information about local variables with generic types.
 */
public interface LocalVariableTypeTableAttribute extends Attribute {

  /**
   * Returns debug information for the local variables with generic types in this method.
   */
  public List<LocalVariableTypeInfo> localVariableTypes();

  /**
   * Returns a `LocalVariableTypeTable` attribute.
   * @param locals the local variable descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static LocalVariableTypeTableAttribute of(List<LocalVariableTypeInfo> locals);
}
