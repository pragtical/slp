import java.lang.classfile.constantpool.MethodTypeEntry;

/**
 * Models a `CONSTANT_MethodType_info` structure, or a symbolic reference to a method type, in the constant pool of a `class` file.
 */
public interface MethodTypeEntry extends LoadableConstantEntry {

  /**
   * Returns a symbolic descriptor of this constant.
   */
  public ConstantDesc constantValue();

  /**
   * Returns the `method descriptor` string.
   */
  public Utf8Entry descriptor();

  /**
   * {@return a symbolic descriptor for the `method type`}
   */
  public MethodTypeDesc asSymbol();

  /**
   * Returns whether this entry describes the given method type.
   * @param desc the method type descriptor
   */
  public boolean matches(MethodTypeDesc desc);
}
