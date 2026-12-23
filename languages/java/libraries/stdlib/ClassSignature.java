import java.lang.classfile.ClassSignature;

/**
 * Models the generic signature of a class or interface, as defined by JVMS 4.7.9.1.
 */
public interface ClassSignature {

  /**
   * Returns the type parameters of this class or interface, may be empty.
   */
  public List<Signature.TypeParam> typeParameters();

  /**
   * Returns the instantiation of the superclass in this signature.
   */
  public Signature.ClassTypeSig superclassSignature();

  /**
   * {@return the instantiation of the interfaces in this signature, may be empty}
   */
  public List<Signature.ClassTypeSig> superinterfaceSignatures();

  /**
   * Returns the raw signature string.
   */
  public String signatureString();

  /**
   * Returns a class signature with no type parameter declaration.
   * @param superclassSignature the superclass
   * @param superinterfaceSignatures the interfaces
   */
  public static ClassSignature of(Signature.ClassTypeSig superclassSignature, Signature.ClassTypeSig... superinterfaceSignatures);

  /**
   * Returns a class signature.
   * @param typeParameters the type parameters, may be empty
   * @param superclassSignature the superclass
   * @param superinterfaceSignatures the interfaces
   */
  public static ClassSignature of(List<Signature.TypeParam> typeParameters, Signature.ClassTypeSig superclassSignature, Signature.ClassTypeSig... superinterfaceSignatures);

  /**
   * Parses a raw class signature string into a `Signature`.
   * @param classSignature the raw class signature string
   * @return class signature
   * @throws IllegalArgumentException if the string is not a valid class signature string
   */
  public static ClassSignature parseFrom(String classSignature);
}
