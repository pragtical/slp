import java.lang.classfile.attribute.ModuleTargetAttribute;

/**
 * Models the `ModuleTarget` attribute, which can appear on classes that `represent` module descriptors, to represent constraints on the target platform.
 */
public interface ModuleTargetAttribute extends Attribute, ClassElement {

  /**
   * Returns the target platform.
   */
  public Utf8Entry targetPlatform();

  /**
   * Returns a `ModuleTarget` attribute.
   * @param targetPlatform the target platform
   */
  public static ModuleTargetAttribute of(String targetPlatform);

  /**
   * Returns a `ModuleTarget` attribute.
   * @param targetPlatform the target platform
   */
  public static ModuleTargetAttribute of(Utf8Entry targetPlatform);
}
