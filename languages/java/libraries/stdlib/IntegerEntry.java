import java.lang.classfile.constantpool.IntegerEntry;

/**
 * Models a `CONSTANT_Integer_info` structure, or an `int` constant, in the constant pool of a `class` file.
 */
public interface IntegerEntry extends AnnotationConstantValueEntry, ConstantValueEntry {

  /**
   * Returns the `int` value.
   */
  public int intValue();

  /**
   * Returns the data type of this constant.
   */
  public TypeKind typeKind();
}
