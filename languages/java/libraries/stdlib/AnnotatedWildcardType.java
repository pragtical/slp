import java.lang.reflect.AnnotatedWildcardType;

/**
 * `AnnotatedWildcardType` represents the potentially annotated use of a wildcard type argument, whose upper or lower bounds may themselves represent annotated uses of types.
 */
public interface AnnotatedWildcardType extends AnnotatedType {

  /**
   * Returns the potentially annotated lower bounds of this wildcard type.
   * @return the potentially annotated lower bounds of this wildcard type or an empty array if no lower bound is explicitly declared.
   */
  public AnnotatedType[] getAnnotatedLowerBounds();

  /**
   * Returns the potentially annotated upper bounds of this wildcard type.
   * @return the potentially annotated upper bounds of this wildcard type
   */
  public AnnotatedType[] getAnnotatedUpperBounds();

  /**
   * Returns the potentially annotated type that this type is a member of, if this type represents a nested type.
   * @return `null`
   */
  public AnnotatedType getAnnotatedOwnerType();
}
