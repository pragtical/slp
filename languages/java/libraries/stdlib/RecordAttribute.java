import java.lang.classfile.attribute.RecordAttribute;

/**
 * Models the `Record` attribute (JVMS 4.7.30), which indicates that this class is a record class and the record components.
 */
public interface RecordAttribute extends Attribute, ClassElement {

  /**
   * Returns the components of this record class.
   */
  public List<RecordComponentInfo> components();

  /**
   * Returns a `Record` attribute.
   * @param components the record components
   * @throws IllegalArgumentException if the number of record components exceeds the limit of `u2`
   */
  public static RecordAttribute of(List<RecordComponentInfo> components);

  /**
   * Returns a `Record` attribute.
   * @param components the record components
   * @throws IllegalArgumentException if the number of record components exceeds the limit of `u2`
   */
  public static RecordAttribute of(RecordComponentInfo... components);
}
