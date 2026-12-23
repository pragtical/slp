import java.lang.classfile.attribute.SourceFileAttribute;

/**
 * Models the `SourceFile` attribute (JVMS 4.7.10), which indicates the name of the source file from which this `class` file was compiled.
 */
public interface SourceFileAttribute extends Attribute, ClassElement {

  /**
   * Returns the name of the source file from which this class was compiled.
   */
  public Utf8Entry sourceFile();

  /**
   * Returns a source file attribute.
   * @param sourceFile the source file name
   */
  public static SourceFileAttribute of(String sourceFile);

  /**
   * Returns a source file attribute.
   * @param sourceFile the source file name
   */
  public static SourceFileAttribute of(Utf8Entry sourceFile);
}
