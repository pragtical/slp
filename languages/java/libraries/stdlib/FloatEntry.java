import java.lang.classfile.constantpool.FloatEntry;

/**
 * Models a `CONSTANT_Float_info` structure, or a `float` constant, in the constant pool of a `class` file.
 */
public interface FloatEntry extends AnnotationConstantValueEntry, ConstantValueEntry {

  /**
   * Returns the `float` value.
   */
  public float floatValue();

  /**
   * Returns the data type of this constant.
   */
  public TypeKind typeKind();
}
