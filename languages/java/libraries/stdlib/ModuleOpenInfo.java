import java.lang.classfile.attribute.ModuleOpenInfo;

/**
 * Models a single "opens" declaration in the `ModuleAttribute`.
 */
public interface ModuleOpenInfo {

  /**
   * Returns the package being opened.
   */
  public PackageEntry openedPackage();

  /**
   * Returns the flags associated with this open declaration, as a bit mask.
   */
  public int opensFlagsMask();

  /**
   * {@return the flags associated with this open declaration, as a set of flag enums}
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> opensFlags();

  /**
   * Returns whether the open declaration has the specified access flag set.
   * @param flag the access flag
   */
  public boolean has(AccessFlag flag);

  /**
   * {@return the modules to which this package is opened, or empty if this is an unqualified open}
   */
  public List<ModuleEntry> opensTo();

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if `opensFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageEntry opens, int opensFlags, List<ModuleEntry> opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_OPENS` location, or the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageEntry opens, Collection<AccessFlag> opensFlags, List<ModuleEntry> opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if `opensFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageEntry opens, int opensFlags, ModuleEntry... opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_OPENS` location, or the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageEntry opens, Collection<AccessFlag> opensFlags, ModuleEntry... opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, if it is a qualified open, or empty
   * @throws IllegalArgumentException if `opensFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageDesc opens, int opensFlags, List<ModuleDesc> opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the modules to which this package is opened, if it is a qualified open, or empty
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_OPENS` location, or the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageDesc opens, Collection<AccessFlag> opensFlags, List<ModuleDesc> opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the packages to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if `opensFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageDesc opens, int opensFlags, ModuleDesc... opensTo);

  /**
   * Returns a module open description.
   * @param opens the package to open
   * @param opensFlags the open flags
   * @param opensTo the packages to which this package is opened, or empty if this is an unqualified open
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_OPENS` location, or the number of modules exceeds the limit of `u2`
   */
  public static ModuleOpenInfo of(PackageDesc opens, Collection<AccessFlag> opensFlags, ModuleDesc... opensTo);
}
