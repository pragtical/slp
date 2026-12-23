import java.lang.classfile.constantpool.DynamicConstantPoolEntry;

/**
 * Superinterface modeling dynamically-computed constant pool entries, which include `ConstantDynamicEntry` and `InvokeDynamicEntry`, in the constant pool of a `class` file.
 */
public interface DynamicConstantPoolEntry extends PoolEntry {

  /**
   * Returns the entry in the bootstrap method table for this constant.
   */
  public BootstrapMethodEntry bootstrap();

  /**
   * {@return index of the entry in the bootstrap method table for this constant}
   */
  public int bootstrapMethodIndex();

  /**
   * {@return the name and the descriptor string indicated by this symbolic reference}
   */
  public NameAndTypeEntry nameAndType();

  /**
   * Returns the name indicated by this symbolic reference.
   */
  public Utf8Entry name();

  /**
   * Returns the descriptor string indicated by this symbolic reference.
   */
  public Utf8Entry type();
}
