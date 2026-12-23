import java.lang.classfile.constantpool.DoubleEntry;

/**
 * Models a `CONSTANT_Double_info` structure, representing a `double` constant, in the constant pool of a `class` file.
 */
public interface DoubleEntry extends AnnotationConstantValueEntry, ConstantValueEntry {

  /**
   * Returns the `double` value.
   */
  public double doubleValue();

  /**
   * Returns the data type of this constant.
   */
  public TypeKind typeKind();
}
