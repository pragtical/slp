import java.lang.classfile.FieldBuilder;

/**
 * A builder for fields.
 */
public interface FieldBuilder extends ClassFileBuilder {

  /**
   * Sets the field access flags.
   * @param flags the access flags, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public FieldBuilder withFlags(int flags);

  /**
   * Sets the field access flags.
   * @param flags the access flags, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#FIELD` location
   */
  public FieldBuilder withFlags(AccessFlag... flags);
}
