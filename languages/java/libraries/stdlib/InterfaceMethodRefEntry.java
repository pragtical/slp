import java.lang.classfile.constantpool.InterfaceMethodRefEntry;

/**
 * Models a `CONSTANT_InterfaceMethodRef_info` structure, or a symbolic reference to an interface method, in the constant pool of a `class` file.
 */
public interface InterfaceMethodRefEntry extends MemberRefEntry {

  /**
   * Returns a symbolic descriptor for the `method type`.
   */
  public MethodTypeDesc typeSymbol();
}
