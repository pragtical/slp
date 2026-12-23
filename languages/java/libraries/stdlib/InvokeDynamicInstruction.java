import java.lang.classfile.instruction.InvokeDynamicInstruction;

/**
 * Models a dynamically-computed call site invocation instruction in the `code` array of a `Code` attribute.
 */
public interface InvokeDynamicInstruction extends Instruction {

  /**
   * Returns an `InvokeDynamicEntry` describing the call site.
   */
  public InvokeDynamicEntry invokedynamic();

  /**
   * Returns the invocation name of the call site.
   */
  public Utf8Entry name();

  /**
   * Returns the invocation type of the call site.
   */
  public Utf8Entry type();

  /**
   * Returns the invocation type of the call site, as a symbolic descriptor.
   */
  public MethodTypeDesc typeSymbol();

  /**
   * Returns the bootstrap method of the call site.
   */
  public DirectMethodHandleDesc bootstrapMethod();

  /**
   * Returns the bootstrap arguments of the call site.
   */
  public List<ConstantDesc> bootstrapArgs();

  /**
   * Returns an invokedynamic instruction.
   * @param invokedynamic the constant pool entry describing the call site
   */
  public static InvokeDynamicInstruction of(InvokeDynamicEntry invokedynamic);
}
