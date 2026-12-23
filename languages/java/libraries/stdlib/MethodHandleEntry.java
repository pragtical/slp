import java.lang.classfile.constantpool.MethodHandleEntry;

/**
 * Models a `CONSTANT_MethodHandle_info` structure, or a symbolic reference to a `method handle`, in the constant pool of a `class` file.
 */
public interface MethodHandleEntry extends LoadableConstantEntry {

  /**
   * Returns a symbolic descriptor of this constant.
   */
  public ConstantDesc constantValue();

  /**
   * Returns the reference kind of this method handle (JVMS 4.4.8).
   */
  public int kind();

  /**
   * {@return the constant pool entry describing the field or method, according to the `reference kind`}
   */
  public MemberRefEntry reference();

  /**
   * Returns a symbolic descriptor for this method handle.
   */
  public DirectMethodHandleDesc asSymbol();
}
