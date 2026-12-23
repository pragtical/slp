import java.lang.classfile.constantpool.LongEntry;

/**
 * Models a `CONSTANT_Long_info` structure, or a `long` constant, in the constant pool of a `class` file.
 */
public interface LongEntry extends AnnotationConstantValueEntry, ConstantValueEntry {

  /**
   * Returns the `long` value.
   */
  public long longValue();

  /**
   * Returns the type of the constant.
   */
  public TypeKind typeKind();
}
