import java.lang.classfile.attribute.ModuleResolutionAttribute;

/**
 * Models the `ModuleResolution` attribute, which can appear on classes that `represent` module descriptors, to capture resolution metadata for modules.
 */
public interface ModuleResolutionAttribute extends Attribute, ClassElement {

  /**
   * Returns the module resolution flags.
   */
  public int resolutionFlags();

  /**
   * Returns a `ModuleResolution` attribute.
   * @param resolutionFlags the resolution flags
   * @throws IllegalArgumentException if `resolutionFlags` is not `u2`
   */
  public static ModuleResolutionAttribute of(int resolutionFlags);
}
