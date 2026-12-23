import java.lang.classfile.attribute.EnclosingMethodAttribute;

/**
 * Models the `EnclosingMethod` attribute (JVMS 4.7.7), which indicates that this class is a local or anonymous class, and indicates the enclosing method or constructor of this class if this class is enclosed in exactly one method or constructor.
 */
public interface EnclosingMethodAttribute extends Attribute, ClassElement {

  /**
   * {@return the class that encloses the declaration of the current class}
   */
  public ClassEntry enclosingClass();

  /**
   * {@return the name and type of the enclosing method, if the class is immediately enclosed by exactly one method or constructor}
   */
  public Optional<NameAndTypeEntry> enclosingMethod();

  /**
   * {@return the name of the enclosing method, if the class is immediately enclosed by exactly one method or constructor}
   */
  public Optional<Utf8Entry> enclosingMethodName();

  /**
   * {@return the name of the enclosing method, if the class is immediately enclosed by exactly one method or constructor}
   */
  public Optional<Utf8Entry> enclosingMethodType();

  /**
   * {@return the name of the enclosing method, if the class is immediately enclosed by exactly one method or constructor}
   */
  public Optional<MethodTypeDesc> enclosingMethodTypeSymbol();

  /**
   * Returns an `EnclosingMethod` attribute.
   * @param className the class name
   * @param method the name and type of the enclosing method or `Optional.empty()` if the class is not immediately enclosed by exactly one method or constructor
   */
  public static EnclosingMethodAttribute of(ClassEntry className, Optional<NameAndTypeEntry> method);

  /**
   * Returns an `EnclosingMethod` attribute.
   * @param className the class name
   * @param methodName the name of the enclosing method or `Optional.empty()` if the class is not immediately enclosed by exactly one method or constructor
   * @param methodType the type of the enclosing method or `Optional.empty()` if the class is not immediately enclosed by exactly one method or constructor
   * @throws IllegalArgumentException if `className` represents a primitive type
   */
  public static EnclosingMethodAttribute of(ClassDesc className, Optional<String> methodName, Optional<MethodTypeDesc> methodType);
}
