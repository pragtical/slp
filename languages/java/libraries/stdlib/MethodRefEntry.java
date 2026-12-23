import java.lang.classfile.constantpool.MethodRefEntry;

/**
 * Models a `CONSTANT_MethodRef_info` structure, or a symbolic reference to a class method, in the constant pool of a `class` file.
 */
public interface MethodRefEntry extends MemberRefEntry {

  /**
   * Returns a symbolic descriptor for the `method type`.
   */
  public MethodTypeDesc typeSymbol();
}
