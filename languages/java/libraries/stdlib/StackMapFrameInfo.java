import java.lang.classfile.attribute.StackMapFrameInfo;

/**
 * Models a stack map frame in a `StackMapTable` attribute (JVMS 4.7.4).
 */
public interface StackMapFrameInfo {

  /**
   * Returns the raw `u1 frame_type`.
   */
  public int frameType();

  /**
   * Returns the frame target label.
   */
  public Label target();

  /**
   * Returns the expanded local variable types.
   */
  public List<VerificationTypeInfo> locals();

  /**
   * Returns the expanded operand stack types.
   */
  public List<VerificationTypeInfo> stack();

  /**
   * Returns a new stack map frame.
   * @param target the location of the frame
   * @param locals the complete list of frame locals
   * @param stack the complete frame stack
   * @throws IllegalArgumentException if the number of types in `locals` or `stack` exceeds the limit of `u2`
   */
  public static StackMapFrameInfo of(Label target, List<VerificationTypeInfo> locals, List<VerificationTypeInfo> stack);
}
