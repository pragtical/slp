import java.lang.classfile.constantpool.ClassEntry;

/**
 * Models a `CONSTANT_Class_info` structure, representing a reference type, in the constant pool of a `class` file.
 */
public interface ClassEntry extends LoadableConstantEntry {

  /**
   * Returns a symbolic descriptor of this constant.
   */
  public ConstantDesc constantValue();

  /**
   * Returns the `Utf8Entry` referred by this structure.
   */
  public Utf8Entry name();

  /**
   * {@return the represented reference type, as the `internal form` of a binary name or an array descriptor string}
   */
  public String asInternalName();

  /**
   * Returns the represented reference type, as a symbolic descriptor.
   */
  public ClassDesc asSymbol();

  /**
   * Returns whether this entry describes the given reference type.
   * @param desc the reference type
   */
  public boolean matches(ClassDesc desc);
}
