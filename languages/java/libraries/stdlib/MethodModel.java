import java.lang.classfile.MethodModel;

/**
 * Models a method.
 */
public interface MethodModel extends CompoundElement, AttributedElement, ClassElement {

  /**
   * Returns the access flags.
   */
  public AccessFlags flags();

  /**
   * Returns the class model this method is a member of, if known.
   */
  public Optional<ClassModel> parent();

  /**
   * Returns the name of this method.
   */
  public Utf8Entry methodName();

  /**
   * Returns the method descriptor string of this method.
   */
  public Utf8Entry methodType();

  /**
   * Returns the method type, as a symbolic descriptor.
   */
  public MethodTypeDesc methodTypeSymbol();

  /**
   * Returns the body of this method, if there is one.
   */
  public Optional<CodeModel> code();
}
