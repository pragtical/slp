import java.lang.reflect.AnnotatedArrayType;

/**
 * `AnnotatedArrayType` represents the potentially annotated use of an array type, whose component type may itself represent the annotated use of a type.
 */
public interface AnnotatedArrayType extends AnnotatedType {

  /**
   * Returns the potentially annotated generic component type of this array type.
   * @return the potentially annotated generic component type of this array type
   */
  public AnnotatedType getAnnotatedGenericComponentType();

  /**
   * Returns the potentially annotated type that this type is a member of, if this type represents a nested class or interface.
   * @return `null`
   */
  public AnnotatedType getAnnotatedOwnerType();
}
