import java.lang.classfile.attribute.ModulePackagesAttribute;

/**
 * Models the `ModulePackages` attribute (JVMS 4.7.26), which can appear on classes that `represent` module descriptors to indicate packages in the module used by the module descriptor.
 */
public interface ModulePackagesAttribute extends Attribute, ClassElement {

  /**
   * Returns the packages used by the module descriptor.
   */
  public List<PackageEntry> packages();

  /**
   * Returns a `ModulePackages` attribute.
   * @param packages the packages
   * @throws IllegalArgumentException if the number of packages exceeds the limit of `u2`
   */
  public static ModulePackagesAttribute of(List<PackageEntry> packages);

  /**
   * Returns a `ModulePackages` attribute.
   * @param packages the packages
   * @throws IllegalArgumentException if the number of packages exceeds the limit of `u2`
   */
  public static ModulePackagesAttribute of(PackageEntry... packages);

  /**
   * Returns a `ModulePackages` attribute.
   * @param packages the packages
   * @throws IllegalArgumentException if the number of packages exceeds the limit of `u2`
   */
  public static ModulePackagesAttribute ofNames(List<PackageDesc> packages);

  /**
   * Returns a `ModulePackages` attribute.
   * @param packages the packages
   * @throws IllegalArgumentException if the number of packages exceeds the limit of `u2`
   */
  public static ModulePackagesAttribute ofNames(PackageDesc... packages);
}
