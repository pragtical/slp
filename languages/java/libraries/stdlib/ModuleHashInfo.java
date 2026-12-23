import java.lang.classfile.attribute.ModuleHashInfo;

/**
 * Models hash information for a single module in the `ModuleHashesAttribute`.
 */
public interface ModuleHashInfo {

  /**
   * Returns the name of the related module.
   */
  public ModuleEntry moduleName();

  /**
   * Returns the hash of the related module.
   */
  public byte[] hash();

  /**
   * Returns a module hash description.
   * @param moduleName the module name
   * @param hash the hash value
   */
  public static ModuleHashInfo of(ModuleEntry moduleName, byte[] hash);

  /**
   * Returns a module hash description.
   * @param moduleDesc the module name
   * @param hash the hash value
   */
  public static ModuleHashInfo of(ModuleDesc moduleDesc, byte[] hash);
}
