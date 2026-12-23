import java.lang.classfile.attribute.LocalVariableTypeInfo;

/**
 * Models a single local variable in the `LocalVariableTypeTableAttribute`.
 */
public interface LocalVariableTypeInfo {

  /**
   * {@return the index into the code array, inclusive at which the scope of this variable begins}
   */
  public int startPc();

  /**
   * {@return the length of the region of the code array in which this variable is in scope}
   */
  public int length();

  /**
   * Returns the name of the local variable.
   */
  public Utf8Entry name();

  /**
   * Returns the field signature string of the local variable.
   */
  public Utf8Entry signature();

  /**
   * {@return the index into the local variable array of the current frame which holds this local variable}
   */
  public int slot();
}
