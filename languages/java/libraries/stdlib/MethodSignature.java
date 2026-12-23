import java.lang.classfile.MethodSignature;

/**
 * Models the generic signature of a method or constructor, as defined by JVMS 4.7.9.1.
 */
public interface MethodSignature {

  /**
   * Returns the type parameters of this method or constructor, may be empty.
   */
  public List<Signature.TypeParam> typeParameters();

  /**
   * {@return the signatures of the parameters of this method or constructor, may be empty}
   */
  public List<Signature> arguments();

  /**
   * Returns the signatures of the return value of this method.
   */
  public Signature result();

  /**
   * {@return the signatures of the exceptions thrown by this method or constructor}
   */
  public List<Signature.ThrowableSig> throwableSignatures();

  /**
   * Returns the raw signature string.
   */
  public String signatureString();

  /**
   * Returns a method signature for a raw method descriptor.
   * @param methodDescriptor the method descriptor
   */
  public static MethodSignature of(MethodTypeDesc methodDescriptor);

  /**
   * Returns a method signature with no type parameter or exception type.
   * @param result signature for the return type
   * @param arguments signatures for the method parameters
   * @throws IllegalArgumentException if any of `arguments` is void
   */
  public static MethodSignature of(Signature result, Signature... arguments);

  /**
   * Returns a method signature.
   * @param typeParameters signatures for the type parameters
   * @param exceptions signatures for the exceptions
   * @param result signature for the return type
   * @param arguments signatures for the method parameters
   * @throws IllegalArgumentException if any of `arguments` is void
   */
  public static MethodSignature of(List<Signature.TypeParam> typeParameters, List<Signature.ThrowableSig> exceptions, Signature result, Signature... arguments);

  /**
   * Parses a raw method signature string into a `MethodSignature`.
   * @param methodSignature the raw method signature string
   * @return the parsed method signature
   * @throws IllegalArgumentException if the string is not a valid method signature string
   */
  public static MethodSignature parseFrom(String methodSignature);
}
