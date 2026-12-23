import java.lang.classfile.attribute.CompilationIDAttribute;

/**
 * Models the `CompilationID` attribute, which records the compilation time of the `class` file.
 */
public interface CompilationIDAttribute extends Attribute, ClassElement {

  /**
   * Returns the compilation ID.
   */
  public Utf8Entry compilationId();

  /**
   * Returns a `CompilationID` attribute.
   * @param id the compilation ID
   */
  public static CompilationIDAttribute of(Utf8Entry id);

  /**
   * Returns a `CompilationID` attribute.
   * @param id the compilation ID
   */
  public static CompilationIDAttribute of(String id);
}
