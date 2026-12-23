import java.lang.classfile.attribute.SignatureAttribute;

/**
 * Models the `Signature` attribute (JVMS 4.7.9), which indicates the generic signature of this structure.
 */
public interface SignatureAttribute extends Attribute, ClassElement, MethodElement, FieldElement {

  /**
   * {@return the signature string for the class, method, field, or record component}
   */
  public Utf8Entry signature();

  /**
   * Parses the signature string as a class signature.
   * @return the class signature
   * @throws IllegalArgumentException if the signature string is not a valid class signature string
   */
  public ClassSignature asClassSignature();

  /**
   * Parse the signature string as a method signature.
   * @return the method signature
   * @throws IllegalArgumentException if the signature string is not a valid method signature string
   */
  public MethodSignature asMethodSignature();

  /**
   * Parses the signature string as a Java type signature.
   * @return the type signature
   * @throws IllegalArgumentException if the signature string is not a valid Java type signature string
   */
  public Signature asTypeSignature();

  /**
   * Returns a `Signature` attribute for a class.
   * @param classSignature the class signature
   */
  public static SignatureAttribute of(ClassSignature classSignature);

  /**
   * Returns a `Signature` attribute for a method.
   * @param methodSignature the method signature
   */
  public static SignatureAttribute of(MethodSignature methodSignature);

  /**
   * Returns a `Signature` attribute for a field or a record component.
   * @param signature the Java type signature
   */
  public static SignatureAttribute of(Signature signature);

  /**
   * Returns a `Signature` attribute.
   * @param signature the signature string
   */
  public static SignatureAttribute of(Utf8Entry signature);
}
