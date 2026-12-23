import java.lang.classfile.attribute.StackMapTableAttribute;

/**
 * Models the `StackMapTable` attribute (JVMS 4.7.4), which is used for verification by type checking (4.10.1).
 */
public interface StackMapTableAttribute extends Attribute, CodeElement {

  /**
   * Returns the stack map frames.
   */
  public List<StackMapFrameInfo> entries();

  /**
   * Returns a stack map table attribute.
   * @param entries the stack map frames
   * @throws IllegalArgumentException if the number of frames exceeds the limit of `u2`
   */
  public static StackMapTableAttribute of(List<StackMapFrameInfo> entries);
}
