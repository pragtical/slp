import java.lang.classfile.attribute.MethodParameterInfo;

/**
 * Models a single method parameter in the `MethodParametersAttribute`.
 */
public interface MethodParameterInfo {

  /**
   * Returns the parameter name, if it has one.
   */
  public Optional<Utf8Entry> name();

  /**
   * Returns the access flags, as a bit mask.
   */
  public int flagsMask();

  /**
   * Returns the access flags, as a set of flag enums.
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> flags();

  /**
   * Returns whether the method parameter has a specific flag set.
   * @param flag the method parameter flag
   */
  public boolean has(AccessFlag flag);

  /**
   * Returns a method parameter description.
   * @param name the method parameter name, may be empty
   * @param flags the method parameter access flags
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public static MethodParameterInfo of(Optional<Utf8Entry> name, int flags);

  /**
   * Returns a method parameter description.
   * @param name the method parameter name, may be empty
   * @param flags the method parameter access flags
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#METHOD_PARAMETER` location
   */
  public static MethodParameterInfo of(Optional<String> name, AccessFlag... flags);

  /**
   * Returns a method parameter description.
   * @param name the method parameter name, may be empty
   * @param flags the method parameter access flags
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public static MethodParameterInfo ofParameter(Optional<String> name, int flags);
}
