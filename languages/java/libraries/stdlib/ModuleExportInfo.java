import java.lang.classfile.attribute.ModuleExportInfo;

/**
 * Models a single "exports" declaration in the `ModuleAttribute`.
 */
public interface ModuleExportInfo {

  /**
   * Returns the exported package.
   */
  public PackageEntry exportedPackage();

  /**
   * Returns the flags associated with this export declaration, as a bit mask.
   */
  public int exportsFlagsMask();

  /**
   * {@return the flags associated with this export declaration, as a set of flag enums}
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> exportsFlags();

  /**
   * Returns whether the export declaration has the specified access flag set.
   * @param flag the access flag
   */
  public boolean has(AccessFlag flag);

  /**
   * {@return the list of modules to which this package is exported, or empty if this is an unqualified export}
   */
  public List<ModuleEntry> exportsTo();

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags, as a bitmask
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if `exportFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageEntry exports, int exportFlags, List<ModuleEntry> exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_EXPORTS` location, or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageEntry exports, Collection<AccessFlag> exportFlags, List<ModuleEntry> exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags, as a bitmask
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if `exportFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageEntry exports, int exportFlags, ModuleEntry... exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_EXPORTS` location, or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageEntry exports, Collection<AccessFlag> exportFlags, ModuleEntry... exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags, as a bitmask
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if `exportFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageDesc exports, int exportFlags, List<ModuleDesc> exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_EXPORTS` location, or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageDesc exports, Collection<AccessFlag> exportFlags, List<ModuleDesc> exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags, as a bitmask
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if `exportFlags` is not `u2` or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageDesc exports, int exportFlags, ModuleDesc... exportsTo);

  /**
   * Returns a module export description.
   * @param exports the exported package
   * @param exportFlags the export flags
   * @param exportsTo the modules to which this package is exported, or empty if this is an unqualified export
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#MODULE_EXPORTS` location, or if the number of modules exceeds the limit of `u2`
   */
  public static ModuleExportInfo of(PackageDesc exports, Collection<AccessFlag> exportFlags, ModuleDesc... exportsTo);
}
