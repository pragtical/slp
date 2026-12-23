import java.lang.classfile.attribute.SourceIDAttribute;

/**
 * Models the `SourceID` attribute, which records the last modified time of the source file from which this `class` file was compiled.
 */
public interface SourceIDAttribute extends Attribute, ClassElement {

  /**
   * Returns the source id.
   */
  public Utf8Entry sourceId();

  /**
   * Returns a `SourceID` attribute.
   * @param sourceId the source id
   */
  public static SourceIDAttribute of(Utf8Entry sourceId);

  /**
   * Returns a `SourceID` attribute.
   * @param sourceId the source id
   */
  public static SourceIDAttribute of(String sourceId);
}
