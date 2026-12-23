import java.lang.classfile.MethodBuilder;

/**
 * A builder for methods.
 */
public interface MethodBuilder extends ClassFileBuilder {

  /**
   * Sets the method access flags.
   * @param flags the access flags, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`, or the `ACC_STATIC` flag is modified
   */
  public MethodBuilder withFlags(int flags);

  /**
   * Sets the method access flags.
   * @param flags the access flags, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if the `ACC_STATIC` flag is modified, or if any flag cannot be applied to the `AccessFlag.Location#METHOD` location
   */
  public MethodBuilder withFlags(AccessFlag... flags);

  /**
   * Build the method body for this method.
   * @param code a handler receiving a `CodeBuilder`
   * @return this builder
   */
  public MethodBuilder withCode(Consumer<? super CodeBuilder> code);

  /**
   * Build the method body for this method by transforming the body of another method.
   * @param code the method body to be transformed
   * @param transform the transform to apply to the method body
   * @return this builder
   */
  public MethodBuilder transformCode(CodeModel code, CodeTransform transform);
}
