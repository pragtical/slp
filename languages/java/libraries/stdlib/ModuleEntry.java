import java.lang.classfile.constantpool.ModuleEntry;

/**
 * Models a `CONSTANT_Module_info` structure, denoting a module, in the constant pool of a `class` file.
 */
public interface ModuleEntry extends PoolEntry {

  /**
   * Returns the name of the `module`.
   */
  public Utf8Entry name();

  /**
   * Returns a symbolic descriptor for the `module name`.
   */
  public ModuleDesc asSymbol();

  /**
   * Returns whether this entry describes the given module.
   * @param desc the module descriptor
   */
  public boolean matches(ModuleDesc desc);
}
