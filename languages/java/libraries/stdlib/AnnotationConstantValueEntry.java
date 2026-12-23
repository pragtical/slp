import java.lang.classfile.constantpool.AnnotationConstantValueEntry;

/**
 * Marker interface for constant pool entries that can represent constant values associated with elements of annotations.
 */
public interface AnnotationConstantValueEntry extends PoolEntry {

  /**
   * Returns the constant value.
   */
  public ConstantDesc constantValue();
}
