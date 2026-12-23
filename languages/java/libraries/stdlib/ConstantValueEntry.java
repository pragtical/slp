import java.lang.classfile.constantpool.ConstantValueEntry;

/**
 * Marker interface for constant pool entries that can represent constant values in the `ConstantValue` attribute.
 */
public interface ConstantValueEntry extends LoadableConstantEntry {

  /**
   * Returns the constant value.
   */
  public ConstantDesc constantValue();
}
