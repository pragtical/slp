import java.lang.reflect.AnnotatedTypeVariable;

/**
 * `AnnotatedTypeVariable` represents the potentially annotated use of a type variable, whose declaration may have bounds which themselves represent annotated uses of types.
 */
public interface AnnotatedTypeVariable extends AnnotatedType {

  /**
   * Returns the potentially annotated bounds of this type variable.
   * @return the potentially annotated bounds of this type variable
   */
  public AnnotatedType[] getAnnotatedBounds();

  /**
   * Returns the potentially annotated type that this type is a member of, if this type represents a nested type.
   * @return `null`
   */
  public AnnotatedType getAnnotatedOwnerType();
}
