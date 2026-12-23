import java.lang.classfile.attribute.ModuleAttribute;

/**
 * Models the `Module` attribute (JVMS 4.7.25), which always appears on classes that `represent` module descriptors.
 */
public interface ModuleAttribute extends Attribute, ClassElement {

  /**
   * Returns the name of the module.
   */
  public ModuleEntry moduleName();

  /**
   * Returns the module flags of the module, as a bit mask.
   */
  public int moduleFlagsMask();

  /**
   * Returns the module flags of the module, as a set of enum constants.
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> moduleFlags();

  /**
   * Tests presence of module flag.
   * @param flag the module flag
   * @return true if the flag is set
   */
  public boolean has(AccessFlag flag);

  /**
   * Returns the version of the module, if present.
   */
  public Optional<Utf8Entry> moduleVersion();

  /**
   * Returns the modules required by this module.
   */
  public List<ModuleRequireInfo> requires();

  /**
   * Returns the packages exported by this module.
   */
  public List<ModuleExportInfo> exports();

  /**
   * Returns the packages opened by this module.
   */
  public List<ModuleOpenInfo> opens();

  /**
   * Returns the services used by this module.
   */
  public List<ClassEntry> uses();

  /**
   * Returns the service implementations provided by this module.
   */
  public List<ModuleProvideInfo> provides();

  /**
   * Returns a `Module` attribute.
   * @param moduleName the module name
   * @param moduleFlags the module flags
   * @param moduleVersion the module version, may be `null`
   * @param requires the required packages
   * @param exports the exported packages
   * @param opens the opened packages
   * @param uses the consumed services
   * @param provides the provided services
   * @throws IllegalArgumentException if `moduleFlags` is not `u2` or any of the collections has a size over the limit of `u2`
   */
  public static ModuleAttribute of(ModuleEntry moduleName, int moduleFlags, Utf8Entry moduleVersion, Collection<ModuleRequireInfo> requires, Collection<ModuleExportInfo> exports, Collection<ModuleOpenInfo> opens, Collection<ClassEntry> uses, Collection<ModuleProvideInfo> provides);

  /**
   * Returns a `Module` attribute.
   * @param moduleName the module name
   * @param attrHandler a handler that receives a `ModuleAttributeBuilder`
   * @throws IllegalArgumentException if the information from the handler exceeds the `class` file format limit, such as a list with size over the limit of `u2`
   */
  public static ModuleAttribute of(ModuleDesc moduleName, Consumer<ModuleAttributeBuilder> attrHandler);

  /**
   * Returns a `Module` attribute.
   * @param moduleName the module name
   * @param attrHandler a handler that receives a `ModuleAttributeBuilder`
   */
  public static ModuleAttribute of(ModuleEntry moduleName, Consumer<ModuleAttributeBuilder> attrHandler);
}
