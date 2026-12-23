import java.lang.classfile.instruction.InvokeInstruction;

/**
 * Models a method invocation instruction in the `code` array of a `Code` attribute, other than `invokedynamic`.
 */
public interface InvokeInstruction extends Instruction {

  /**
   * {@return the `MethodRefEntry` or `InterfaceMethodRefEntry` constant described by this instruction}
   */
  public MemberRefEntry method();

  /**
   * Returns whether the class or interface holding the method is an interface.
   */
  public boolean isInterface();

  /**
   * {@return the `count` value of an `invokeinterface` instruction, or `0` for other instructions}
   */
  public int count();

  /**
   * Returns the class or interface holding the method.
   */
  public ClassEntry owner();

  /**
   * Returns the name of the method.
   */
  public Utf8Entry name();

  /**
   * Returns the method descriptor string of the method.
   */
  public Utf8Entry type();

  /**
   * Returns a symbolic descriptor for the method type.
   */
  public MethodTypeDesc typeSymbol();

  /**
   * Returns an invocation instruction.
   * @param op the opcode for the specific type of invocation instruction, which must be of kind `Opcode.Kind#INVOKE`
   * @param method a constant pool entry describing the method
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#INVOKE`
   */
  public static InvokeInstruction of(Opcode op, MemberRefEntry method);

  /**
   * Returns an invocation instruction.
   * @param op the opcode for the specific type of invocation instruction, which must be of kind `Opcode.Kind#INVOKE`
   * @param owner the class holding the method
   * @param name the name of the method
   * @param type the method descriptor
   * @param isInterface whether the class holding the method is an interface
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#INVOKE`
   */
  public static InvokeInstruction of(Opcode op, ClassEntry owner, Utf8Entry name, Utf8Entry type, boolean isInterface);

  /**
   * Returns an invocation instruction.
   * @param op the opcode for the specific type of invocation instruction, which must be of kind `Opcode.Kind#INVOKE`
   * @param owner the class holding the method
   * @param nameAndType the name and type of the method
   * @param isInterface whether the class holding the method is an interface
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#INVOKE`
   */
  public static InvokeInstruction of(Opcode op, ClassEntry owner, NameAndTypeEntry nameAndType, boolean isInterface);
}
