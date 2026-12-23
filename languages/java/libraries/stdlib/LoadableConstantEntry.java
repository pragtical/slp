import java.lang.classfile.constantpool.LoadableConstantEntry;

/**
 * Marker interface for constant pool entries suitable for loading via the `ldc` instructions.
 */
public interface LoadableConstantEntry extends PoolEntry {

  /**
   * Returns a symbolic descriptor of this constant.
   */
  public ConstantDesc constantValue();

  /**
   * Returns the data type of this constant.
   */
  public TypeKind typeKind();
}
