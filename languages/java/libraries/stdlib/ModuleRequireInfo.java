import java.lang.classfile.attribute.ModuleRequireInfo;

/**
 * Models a single "requires" declaration in the `ModuleAttribute`.
 */
public interface ModuleRequireInfo {

  /**
   * Returns The module on which the current module depends.
   */
  public ModuleEntry requires();

  /**
   * Returns the flags associated with this require declaration, as a bit mask.
   */
  public int requiresFlagsMask();

  /**
   * {@return the flags associated with this require declaration, as a set of flag enums}
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> requiresFlags();

  /**
   * Returns the required version of the required module, if present.
   */
  public Optional<Utf8Entry> requiresVersion();

  /**
   * Returns whether the specific access flag is set.
   * @param flag the access flag
   */
  public boolean has(AccessFlag flag);

  /**
   * Returns a module requirement description.
   * @param requires the required module
   * @param requiresFlags the require-specific flags
   * @param requiresVersion the required version, may be `null`
   * @throws IllegalArgumentException if `requiresFlags` is not `u2`
   */
  public static ModuleRequireInfo of(ModuleEntry requires, int requiresFlags, Utf8Entry requiresVersion);

  /**
   * Returns a module requirement description.
   * @param requires the required module
   * @param requiresFlags the require-specific flags
   * @param requiresVersion the required version, may be `null`
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_REQUIRES` location
   */
  public static ModuleRequireInfo of(ModuleEntry requires, Collection<AccessFlag> requiresFlags, Utf8Entry requiresVersion);

  /**
   * Returns a module requirement description.
   * @param requires the required module
   * @param requiresFlags the require-specific flags
   * @param requiresVersion the required version, may be `null`
   * @throws IllegalArgumentException if `requiresFlags` is not `u2`
   */
  public static ModuleRequireInfo of(ModuleDesc requires, int requiresFlags, String requiresVersion);

  /**
   * Returns a module requirement description.
   * @param requires the required module
   * @param requiresFlags the require-specific flags
   * @param requiresVersion the required version, may be `null`
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_REQUIRES` location
   */
  public static ModuleRequireInfo of(ModuleDesc requires, Collection<AccessFlag> requiresFlags, String requiresVersion);
}
