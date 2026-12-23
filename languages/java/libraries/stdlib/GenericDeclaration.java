import java.lang.reflect.GenericDeclaration;

/**
 * A common interface for all entities that declare type variables.
 */
public interface GenericDeclaration extends AnnotatedElement {

  /**
   * Returns an array of `TypeVariable` objects that represent the type variables declared by the generic declaration represented by this `GenericDeclaration` object, in declaration order.
   * @return an array of `TypeVariable` objects that represent the type variables declared by this generic declaration
   * @throws GenericSignatureFormatError if the generic signature of this generic declaration does not conform to the format specified in The Java Virtual Machine Specification
   */
  public TypeVariable<?>[] getTypeParameters();
}
