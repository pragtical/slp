import java.lang.classfile.CodeModel;

/**
 * Models the body of a method (the `Code` attribute).
 */
public interface CodeModel extends CompoundElement, AttributedElement, MethodElement {

  /**
   * Returns the enclosing method, if known.
   */
  public Optional<MethodModel> parent();

  /**
   * Returns the exception table of the method.
   */
  public List<ExceptionCatch> exceptionHandlers();
}
