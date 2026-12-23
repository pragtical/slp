import java.lang.classfile.BootstrapMethodEntry;

/**
 * Models an entry in the bootstrap method table.
 */
public interface BootstrapMethodEntry {

  /**
   * Returns the constant pool associated with this entry.
   */
  public ConstantPool constantPool();

  /**
   * {@return the index into the bootstrap method table corresponding to this entry}
   */
  public int bsmIndex();

  /**
   * Returns the bootstrap method.
   */
  public MethodHandleEntry bootstrapMethod();

  /**
   * Returns the bootstrap arguments.
   */
  public List<LoadableConstantEntry> arguments();
}
