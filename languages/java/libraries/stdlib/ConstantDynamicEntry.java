import java.lang.classfile.constantpool.ConstantDynamicEntry;

/**
 * Models a `CONSTANT_Dynamic_info` structure, representing a <dfn>"dynamically-computed constant"</dfn>, in the constant pool of a `class` file.
 */
public interface ConstantDynamicEntry extends DynamicConstantPoolEntry, LoadableConstantEntry {

  /**
   * {@return a symbolic descriptor for the `field type` of this dynamically-computed constant}
   */
  public ClassDesc typeSymbol();

  /**
   * Returns a symbolic descriptor of this constant.
   */
  public ConstantDesc constantValue();

  /**
   * Returns a symbolic descriptor for this dynamically-computed constant.
   */
  public DynamicConstantDesc<?> asSymbol();

  /**
   * Returns the data type of this constant.
   */
  public TypeKind typeKind();
}
