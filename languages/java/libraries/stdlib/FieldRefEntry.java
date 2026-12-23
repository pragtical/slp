import java.lang.classfile.constantpool.FieldRefEntry;

/**
 * Models a `CONSTANT_Fieldref_info` structure, or a symbolic reference to a field, in the constant pool of a `class` file.
 */
public interface FieldRefEntry extends MemberRefEntry {

  /**
   * Returns a symbolic descriptor for the `field type`.
   */
  public ClassDesc typeSymbol();
}
