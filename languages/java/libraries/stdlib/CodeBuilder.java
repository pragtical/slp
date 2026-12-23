import java.lang.classfile.CodeBuilder;

/**
 * A builder for `Code` attributes (method bodies).
 */
public interface CodeBuilder extends ClassFileBuilder {

  /**
   * Returns a fresh unbound label.
   */
  public Label newLabel();

  /**
   * Returns the label associated with the beginning of the current block.
   */
  public Label startLabel();

  /**
   * Returns the label associated with the end of the current block.
   */
  public Label endLabel();

  /**
   * Returns the local variable slot associated with the receiver.
   * @throws IllegalStateException if this is a static method
   */
  public int receiverSlot();

  /**
   * Returns the local variable slot associated with the specified parameter.
   * @param paramNo the index of the parameter
   * @throws IndexOutOfBoundsException if the parameter index is out of bounds
   */
  public int parameterSlot(int paramNo);

  /**
   * Returns the local variable slot of a fresh local variable.
   * @param typeKind the type of the local variable
   */
  public int allocateLocal(TypeKind typeKind);

  /**
   * Apply a transform to the code built by a handler, directing results to this builder.
   * @param transform the transform to apply to the code built by the handler
   * @param handler the handler that receives a `CodeBuilder` to build the code
   * @return this builder
   */
  public CodeBuilder transforming(CodeTransform transform, Consumer<CodeBuilder> handler);

  /**
   * Adds a lexical block to the method being built.
   * @param handler handler that receives a `BlockCodeBuilder` to generate the body of the lexical block
   * @return this builder
   */
  public CodeBuilder block(Consumer<BlockCodeBuilder> handler);

  /**
   * Adds an "if-then" block that is conditional on the `boolean` value on top of the operand stack.
   * @param thenHandler handler that receives a `BlockCodeBuilder` to generate the body of the `if`
   * @return this builder
   */
  public CodeBuilder ifThen(Consumer<BlockCodeBuilder> thenHandler);

  /**
   * Adds an "if-then" block that is conditional on the value(s) on top of the operand stack in accordance with the given opcode.
   * @param opcode the operation code for a branch instruction that accepts one or two operands on the stack
   * @param thenHandler handler that receives a `BlockCodeBuilder` to generate the body of the `if`
   * @return this builder
   * @throws IllegalArgumentException if the operation code is not for a branch instruction that accepts one or two operands
   */
  public CodeBuilder ifThen(Opcode opcode, Consumer<BlockCodeBuilder> thenHandler);

  /**
   * Adds an "if-then-else" block that is conditional on the `boolean` value on top of the operand stack.
   * @param thenHandler handler that receives a `BlockCodeBuilder` to generate the body of the `if`
   * @param elseHandler handler that receives a `BlockCodeBuilder` to generate the body of the `else`
   * @return this builder
   */
  public CodeBuilder ifThenElse(Consumer<BlockCodeBuilder> thenHandler, Consumer<BlockCodeBuilder> elseHandler);

  /**
   * Adds an "if-then-else" block that is conditional on the value(s) on top of the operand stack in accordance with the given opcode.
   * @param opcode the operation code for a branch instruction that accepts one or two operands on the stack
   * @param thenHandler handler that receives a `BlockCodeBuilder` to generate the body of the `if`
   * @param elseHandler handler that receives a `BlockCodeBuilder` to generate the body of the `else`
   * @return this builder
   * @throws IllegalArgumentException if the operation code is not for a branch instruction that accepts one or two operands
   */
  public CodeBuilder ifThenElse(Opcode opcode, Consumer<BlockCodeBuilder> thenHandler, Consumer<BlockCodeBuilder> elseHandler);

  /**
   * Adds a "try-catch" block comprising one try block and zero or more catch blocks.
   * @param tryHandler handler that receives a `BlockCodeBuilder` to generate the body of the try block.
   * @param catchesHandler a handler that receives a `CatchBuilder` to generate bodies of catch blocks
   * @return this builder
   * @throws IllegalArgumentException if the try block is empty
   */
  public CodeBuilder trying(Consumer<BlockCodeBuilder> tryHandler, Consumer<CatchBuilder> catchesHandler);

  /**
   * Generates an instruction to load a value from a local variable.
   * @param tk the load type
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `tk` is `void` or `slot` is not `u2`
   */
  public CodeBuilder loadLocal(TypeKind tk, int slot);

  /**
   * Generates an instruction to store a value to a local variable.
   * @param tk the store type
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `tk` is `void` or `slot` is not `u2`
   */
  public CodeBuilder storeLocal(TypeKind tk, int slot);

  /**
   * Generates a branch instruction.
   * @param op the branch opcode
   * @param target the branch target
   * @return this builder
   * @throws IllegalArgumentException if `op` is not of `Opcode.Kind#BRANCH`
   */
  public CodeBuilder branch(Opcode op, Label target);

  /**
   * Generates a return instruction.
   * @param tk the return type
   * @return this builder
   */
  public CodeBuilder return_(TypeKind tk);

  /**
   * Generates an instruction to access a field.
   * @param opcode the field access opcode
   * @param ref the field reference
   * @return this builder
   * @throws IllegalArgumentException if `opcode` is not of `Opcode.Kind#FIELD_ACCESS`
   */
  public CodeBuilder fieldAccess(Opcode opcode, FieldRefEntry ref);

  /**
   * Generates an instruction to access a field.
   * @param opcode the field access opcode
   * @param owner the class
   * @param name the field name
   * @param type the field type
   * @return this builder
   * @throws IllegalArgumentException if `opcode` is not of `Opcode.Kind#FIELD_ACCESS`, or `owner` is primitive
   */
  public CodeBuilder fieldAccess(Opcode opcode, ClassDesc owner, String name, ClassDesc type);

  /**
   * Generates an instruction to invoke a method.
   * @param opcode the invoke opcode
   * @param ref the interface method or method reference
   * @return this builder
   * @throws IllegalArgumentException if `opcode` is not of `Opcode.Kind#INVOKE`
   */
  public CodeBuilder invoke(Opcode opcode, MemberRefEntry ref);

  /**
   * Generates an instruction to invoke a method.
   * @param opcode the invoke opcode
   * @param owner the class
   * @param name the method name
   * @param desc the method type
   * @param isInterface whether the owner class is an interface
   * @return this builder
   * @throws IllegalArgumentException if `opcode` is not of `Opcode.Kind#INVOKE`, or `owner` is primitive
   */
  public CodeBuilder invoke(Opcode opcode, ClassDesc owner, String name, MethodTypeDesc desc, boolean isInterface);

  /**
   * Generates an instruction to load from an array.
   * @param tk the array element type
   * @return this builder
   * @throws IllegalArgumentException if `tk` is `void`
   */
  public CodeBuilder arrayLoad(TypeKind tk);

  /**
   * Generates an instruction to store into an array.
   * @param tk the array element type
   * @return this builder
   * @throws IllegalArgumentException if `tk` is `void`
   */
  public CodeBuilder arrayStore(TypeKind tk);

  /**
   * Generates instruction(s) to convert `fromType` to `toType`.
   * @param fromType the source type
   * @param toType the target type
   * @return this builder
   * @throws IllegalArgumentException for conversions of `void` or `reference`
   */
  public CodeBuilder conversion(TypeKind fromType, TypeKind toType);

  /**
   * Generates an instruction pushing a constant onto the operand stack.
   * @param value the constant value, may be `null`
   * @return this builder
   */
  public CodeBuilder loadConstant(ConstantDesc value);

  /**
   * Generates an instruction pushing a constant `int` value onto the operand stack.
   * @param value the int value
   * @return this builder
   */
  public CodeBuilder loadConstant(int value);

  /**
   * Generates an instruction pushing a constant `long` value onto the operand stack.
   * @param value the long value
   * @return this builder
   */
  public CodeBuilder loadConstant(long value);

  /**
   * Generates an instruction pushing a constant `float` value onto the operand stack.
   * @param value the float value
   * @return this builder
   */
  public CodeBuilder loadConstant(float value);

  /**
   * Generates an instruction pushing a constant `double` value onto the operand stack.
   * @param value the double value
   * @return this builder
   */
  public CodeBuilder loadConstant(double value);

  /**
   * Generates a do-nothing instruction.
   * @return this builder
   */
  public CodeBuilder nop();

  /**
   * Creates a new label bound at the current position.
   * @return this builder
   */
  public Label newBoundLabel();

  /**
   * Binds a label to the current position.
   * @param label the label
   * @return this builder
   */
  public CodeBuilder labelBinding(Label label);

  /**
   * Declares a source line number beginning at the current position.
   * @param line the line number
   * @return this builder
   * @throws IllegalArgumentException if `line` is not `u2`
   */
  public CodeBuilder lineNumber(int line);

  /**
   * Declares an exception table entry.
   * @param start the try block start
   * @param end the try block end
   * @param handler the exception handler start
   * @param catchType the catch type, may be `null` to catch all exceptions and errors
   * @return this builder
   */
  public CodeBuilder exceptionCatch(Label start, Label end, Label handler, ClassEntry catchType);

  /**
   * Declares an exception table entry.
   * @param start the try block start
   * @param end the try block end
   * @param handler the exception handler start
   * @param catchType the optional catch type, empty to catch all exceptions and errors
   * @return this builder
   */
  public CodeBuilder exceptionCatch(Label start, Label end, Label handler, Optional<ClassEntry> catchType);

  /**
   * Declares an exception table entry.
   * @param start the try block start
   * @param end the try block end
   * @param handler the exception handler start
   * @param catchType the catch type
   * @return this builder
   * @throws IllegalArgumentException if `catchType` is primitive
   */
  public CodeBuilder exceptionCatch(Label start, Label end, Label handler, ClassDesc catchType);

  /**
   * Declares an exception table entry catching all exceptions and errors.
   * @param start the try block start
   * @param end the try block end
   * @param handler the exception handler start
   * @return this builder
   */
  public CodeBuilder exceptionCatchAll(Label start, Label end, Label handler);

  /**
   * Declares a character range entry.
   * @param startScope the start scope of the character range
   * @param endScope the end scope of the character range
   * @param characterRangeStart the encoded start of the character range region (inclusive)
   * @param characterRangeEnd the encoded end of the character range region (exclusive)
   * @param flags the flags word, indicating the kind of range
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public CodeBuilder characterRange(Label startScope, Label endScope, int characterRangeStart, int characterRangeEnd, int flags);

  /**
   * Declares a local variable entry.
   * @param slot the local variable slot
   * @param nameEntry the variable name
   * @param descriptorEntry the variable descriptor
   * @param startScope the start scope of the variable
   * @param endScope the end scope of the variable
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder localVariable(int slot, Utf8Entry nameEntry, Utf8Entry descriptorEntry, Label startScope, Label endScope);

  /**
   * Declares a local variable entry.
   * @param slot the local variable slot
   * @param name the variable name
   * @param descriptor the variable descriptor
   * @param startScope the start scope of the variable
   * @param endScope the end scope of the variable
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder localVariable(int slot, String name, ClassDesc descriptor, Label startScope, Label endScope);

  /**
   * Declares a local variable type entry.
   * @param slot the local variable slot
   * @param nameEntry the variable name
   * @param signatureEntry the variable signature
   * @param startScope the start scope of the variable
   * @param endScope the end scope of the variable
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder localVariableType(int slot, Utf8Entry nameEntry, Utf8Entry signatureEntry, Label startScope, Label endScope);

  /**
   * Declares a local variable type entry.
   * @param slot the local variable slot
   * @param name the variable name
   * @param signature the variable signature
   * @param startScope the start scope of the variable
   * @param endScope the end scope of the variable
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder localVariableType(int slot, String name, Signature signature, Label startScope, Label endScope);

  /**
   * Generates an instruction pushing the null object `reference` onto the operand stack.
   * @return this builder
   */
  public CodeBuilder aconst_null();

  /**
   * Generates an instruction to load from a `reference` array.
   * @return this builder
   */
  public CodeBuilder aaload();

  /**
   * Generates an instruction to store into a `reference` array.
   * @return this builder
   */
  public CodeBuilder aastore();

  /**
   * Generates an instruction to load a `reference` from a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder aload(int slot);

  /**
   * Generates an instruction to create a new array of `reference`.
   * @param classEntry the component type
   * @return this builder
   */
  public CodeBuilder anewarray(ClassEntry classEntry);

  /**
   * Generates an instruction to create a new array of `reference`.
   * @param className the component type
   * @return this builder
   * @throws IllegalArgumentException if `className` represents a primitive type
   */
  public CodeBuilder anewarray(ClassDesc className);

  /**
   * Generates an instruction to return a `reference` from this method.
   * @return this builder
   */
  public CodeBuilder areturn();

  /**
   * Generates an instruction to get the length of an array.
   * @return this builder
   */
  public CodeBuilder arraylength();

  /**
   * Generates an instruction to store a `reference` into a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder astore(int slot);

  /**
   * Generates an instruction to throw an exception or error.
   * @return this builder
   */
  public CodeBuilder athrow();

  /**
   * Generates an instruction to load from a `byte` or `boolean` array.
   * @return this builder
   */
  public CodeBuilder baload();

  /**
   * Generates an instruction to store into a `byte` or `boolean` array.
   * @return this builder
   */
  public CodeBuilder bastore();

  /**
   * Generates an instruction pushing an `int` in the range of `byte` (`[-128, 127]`) onto the operand stack.
   * @param b the int in the range of byte
   * @return this builder
   * @throws IllegalArgumentException if `b` is out of range of byte
   */
  public CodeBuilder bipush(int b);

  /**
   * Generates an instruction to load from a `char` array.
   * @return this builder
   */
  public CodeBuilder caload();

  /**
   * Generates an instruction to store into a `char` array.
   * @return this builder
   */
  public CodeBuilder castore();

  /**
   * Generates an instruction to check whether an object is of the given type, throwing a `ClassCastException` if the check fails.
   * @param type the object type
   * @return this builder
   */
  public CodeBuilder checkcast(ClassEntry type);

  /**
   * Generates an instruction to check whether an object is of the given type, throwing a `ClassCastException` if the check fails.
   * @param type the object type
   * @return this builder
   * @throws IllegalArgumentException if `type` represents a primitive type
   */
  public CodeBuilder checkcast(ClassDesc type);

  /**
   * Generates an instruction to convert a `double` into a `float`.
   * @return this builder
   */
  public CodeBuilder d2f();

  /**
   * Generates an instruction to convert a `double` into an `int`.
   * @return this builder
   */
  public CodeBuilder d2i();

  /**
   * Generates an instruction to convert a `double` into a `long`.
   * @return this builder
   */
  public CodeBuilder d2l();

  /**
   * Generates an instruction to add two `doubles`.
   * @return this builder
   */
  public CodeBuilder dadd();

  /**
   * Generates an instruction to load from a `double` array.
   * @return this builder
   */
  public CodeBuilder daload();

  /**
   * Generates an instruction to store into a `double` array.
   * @return this builder
   */
  public CodeBuilder dastore();

  /**
   * Generates an instruction to compare two `doubles`, producing `1` if any operand is `NaN`.
   * @return this builder
   */
  public CodeBuilder dcmpg();

  /**
   * Generates an instruction to compare two `doubles`, producing `-1` if any operand is `NaN`.
   * @return this builder
   */
  public CodeBuilder dcmpl();

  /**
   * Generates an instruction pushing `double` constant 0 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder dconst_0();

  /**
   * Generates an instruction pushing `double` constant 1 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder dconst_1();

  /**
   * Generates an instruction to divide `doubles`.
   * @return this builder
   */
  public CodeBuilder ddiv();

  /**
   * Generates an instruction to load a `double` from a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder dload(int slot);

  /**
   * Generates an instruction to multiply `doubles`.
   * @return this builder
   */
  public CodeBuilder dmul();

  /**
   * Generates an instruction to negate a `double`.
   * @return this builder
   */
  public CodeBuilder dneg();

  /**
   * Generates an instruction to calculate `double` remainder.
   * @return this builder
   */
  public CodeBuilder drem();

  /**
   * Generates an instruction to return a `double` from this method.
   * @return this builder
   */
  public CodeBuilder dreturn();

  /**
   * Generates an instruction to store a `double` into a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder dstore(int slot);

  /**
   * Generates an instruction to subtract `doubles`.
   * @return this builder
   */
  public CodeBuilder dsub();

  /**
   * Generates an instruction to duplicate the top operand stack value.
   * @return this builder
   */
  public CodeBuilder dup();

  /**
   * Generates an instruction to duplicate the top one or two operand stack value.
   * @return this builder
   */
  public CodeBuilder dup2();

  /**
   * Generates an instruction to duplicate the top one or two operand stack values and insert two or three values down.
   * @return this builder
   */
  public CodeBuilder dup2_x1();

  /**
   * Generates an instruction to duplicate the top one or two operand stack values and insert two, three, or four values down.
   * @return this builder
   */
  public CodeBuilder dup2_x2();

  /**
   * Generates an instruction to duplicate the top operand stack value and insert two values down.
   * @return this builder
   */
  public CodeBuilder dup_x1();

  /**
   * Generates an instruction to duplicate the top operand stack value and insert two or three values down.
   * @return this builder
   */
  public CodeBuilder dup_x2();

  /**
   * Generates an instruction to convert a `float` into a `double`.
   * @return this builder
   */
  public CodeBuilder f2d();

  /**
   * Generates an instruction to convert a `float` into an `int`.
   * @return this builder
   */
  public CodeBuilder f2i();

  /**
   * Generates an instruction to convert a `float` into a `long`.
   * @return this builder
   */
  public CodeBuilder f2l();

  /**
   * Generates an instruction to add two `floats`.
   * @return this builder
   */
  public CodeBuilder fadd();

  /**
   * Generates an instruction to load from a `float` array.
   * @return this builder
   */
  public CodeBuilder faload();

  /**
   * Generates an instruction to store into a `float` array.
   * @return this builder
   */
  public CodeBuilder fastore();

  /**
   * Generates an instruction to compare `floats`, producing `1` if any operand is `NaN`.
   * @return this builder
   */
  public CodeBuilder fcmpg();

  /**
   * Generates an instruction to compare `floats`, producing `-1` if any operand is `NaN`.
   * @return this builder
   */
  public CodeBuilder fcmpl();

  /**
   * Generates an instruction pushing `float` constant 0 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder fconst_0();

  /**
   * Generates an instruction pushing `float` constant 1 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder fconst_1();

  /**
   * Generates an instruction pushing `float` constant 2 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder fconst_2();

  /**
   * Generates an instruction to divide `floats`.
   * @return this builder
   */
  public CodeBuilder fdiv();

  /**
   * Generates an instruction to load a `float` from a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder fload(int slot);

  /**
   * Generates an instruction to multiply `floats`.
   * @return this builder
   */
  public CodeBuilder fmul();

  /**
   * Generates an instruction to negate a `float`.
   * @return this builder
   */
  public CodeBuilder fneg();

  /**
   * Generates an instruction to calculate `floats` remainder.
   * @return this builder
   */
  public CodeBuilder frem();

  /**
   * Generates an instruction to return a `float` from this method.
   * @return this builder
   */
  public CodeBuilder freturn();

  /**
   * Generates an instruction to store a `float` into a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder fstore(int slot);

  /**
   * Generates an instruction to subtract `floats`.
   * @return this builder
   */
  public CodeBuilder fsub();

  /**
   * Generates an instruction to fetch field from an object.
   * @param ref the field reference
   * @return this builder
   */
  public CodeBuilder getfield(FieldRefEntry ref);

  /**
   * Generates an instruction to fetch field from an object.
   * @param owner the owner class
   * @param name the field name
   * @param type the field type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder getfield(ClassDesc owner, String name, ClassDesc type);

  /**
   * Generates an instruction to get static field from a class or interface.
   * @param ref the field reference
   * @return this builder
   */
  public CodeBuilder getstatic(FieldRefEntry ref);

  /**
   * Generates an instruction to get static field from a class or interface.
   * @param owner the owner class
   * @param name the field name
   * @param type the field type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder getstatic(ClassDesc owner, String name, ClassDesc type);

  /**
   * Generates an instruction to branch always.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder goto_(Label target);

  /**
   * Generates an instruction to branch always with wide index.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder goto_w(Label target);

  /**
   * Generates an instruction to truncate an `int` into the range of `byte` and sign-extend it.
   * @return this builder
   */
  public CodeBuilder i2b();

  /**
   * Generates an instruction to truncate an `int` into the range of `char` and zero-extend it.
   * @return this builder
   */
  public CodeBuilder i2c();

  /**
   * Generates an instruction to convert an `int` into a `double`.
   * @return this builder
   */
  public CodeBuilder i2d();

  /**
   * Generates an instruction to convert an `int` into a `float`.
   * @return this builder
   */
  public CodeBuilder i2f();

  /**
   * Generates an instruction to convert an `int` into a `long`.
   * @return this builder
   */
  public CodeBuilder i2l();

  /**
   * Generates an instruction to truncate an `int` into the range of `short` and sign-extend it.
   * @return this builder
   */
  public CodeBuilder i2s();

  /**
   * Generates an instruction to add two `ints`.
   * @return this builder
   */
  public CodeBuilder iadd();

  /**
   * Generates an instruction to load from an `int` array.
   * @return this builder
   */
  public CodeBuilder iaload();

  /**
   * Generates an instruction to calculate bitwise AND of `ints`, also used for `boolean` AND.
   * @return this builder
   */
  public CodeBuilder iand();

  /**
   * Generates an instruction to store into an `int` array.
   * @return this builder
   */
  public CodeBuilder iastore();

  /**
   * Generates an instruction pushing `int` constant 0 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_0();

  /**
   * Generates an instruction pushing `int` constant 1 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_1();

  /**
   * Generates an instruction pushing `int` constant 2 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_2();

  /**
   * Generates an instruction pushing `int` constant 3 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_3();

  /**
   * Generates an instruction pushing `int` constant 4 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_4();

  /**
   * Generates an instruction pushing `int` constant 5 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_5();

  /**
   * Generates an instruction pushing `int` constant -1 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder iconst_m1();

  /**
   * Generates an instruction to divide `ints`.
   * @return this builder
   */
  public CodeBuilder idiv();

  /**
   * Generates an instruction to branch if `reference` comparison `operand1 == operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_acmpeq(Label target);

  /**
   * Generates an instruction to branch if `reference` comparison `operand1 != operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_acmpne(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 == operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmpeq(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 >= operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmpge(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 > operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmpgt(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 <= operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmple(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 < operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmplt(Label target);

  /**
   * Generates an instruction to branch if `int` comparison `operand1 != operand2` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder if_icmpne(Label target);

  /**
   * Generates an instruction to branch if `reference` is not `null`.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifnonnull(Label target);

  /**
   * Generates an instruction to branch if `reference` is `null`.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifnull(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `== 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifeq(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `>= 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifge(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `> 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifgt(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `<= 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifle(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `< 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder iflt(Label target);

  /**
   * Generates an instruction to branch if `int` comparison with zero `!= 0` succeeds.
   * @param target the branch target
   * @return this builder
   */
  public CodeBuilder ifne(Label target);

  /**
   * Generates an instruction to increment an `int` local variable by a constant.
   * @param slot the local variable slot
   * @param val the increment value
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2` or `val` is out of range of `short`
   */
  public CodeBuilder iinc(int slot, int val);

  /**
   * Generates an instruction to load an `int` from a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder iload(int slot);

  /**
   * Generates an instruction to multiply `ints`.
   * @return this builder
   */
  public CodeBuilder imul();

  /**
   * Generates an instruction to negate an `int`.
   * @return this builder
   */
  public CodeBuilder ineg();

  /**
   * Generates an instruction to determine if an object is of the given type, producing a `boolean` result on the operand stack.
   * @param target the target type
   * @return this builder
   */
  public CodeBuilder instanceOf(ClassEntry target);

  /**
   * Generates an instruction to determine if an object is of the given type, producing a `boolean` result on the operand stack.
   * @param target the target type
   * @return this builder
   * @throws IllegalArgumentException if `target` represents a primitive type
   */
  public CodeBuilder instanceOf(ClassDesc target);

  /**
   * Generates an instruction to invoke a dynamically-computed call site.
   * @param ref the dynamic call site
   * @return this builder
   */
  public CodeBuilder invokedynamic(InvokeDynamicEntry ref);

  /**
   * Generates an instruction to invoke a dynamically-computed call site.
   * @param ref the dynamic call site
   * @return this builder
   */
  public CodeBuilder invokedynamic(DynamicCallSiteDesc ref);

  /**
   * Generates an instruction to invoke an interface method.
   * @param ref the interface method reference
   * @return this builder
   */
  public CodeBuilder invokeinterface(InterfaceMethodRefEntry ref);

  /**
   * Generates an instruction to invoke an interface method.
   * @param owner the owner interface
   * @param name the method name
   * @param type the method type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokeinterface(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * Generates an instruction to invoke an instance method in an interface; direct invocation of methods of the current class and its supertypes.
   * @param ref the interface method reference
   * @return this builder
   */
  public CodeBuilder invokespecial(InterfaceMethodRefEntry ref);

  /**
   * Generates an instruction to invoke an instance method in a class; direct invocation of instance initialization methods and methods of the current class and its supertypes.
   * @param ref the method reference
   * @return this builder
   */
  public CodeBuilder invokespecial(MethodRefEntry ref);

  /**
   * Generates an instruction to invoke an instance method in a class; direct invocation of instance initialization methods and methods of the current class and its supertypes.
   * @param owner the owner class, must not be an interface
   * @param name the method name
   * @param type the method type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokespecial(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * Generates an instruction to invoke an instance method; direct invocation of instance initialization methods and methods of the current class and its supertypes.
   * @param owner the owner class or interface
   * @param name the method name
   * @param type the method type
   * @param isInterface whether the owner is an interface
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokespecial(ClassDesc owner, String name, MethodTypeDesc type, boolean isInterface);

  /**
   * Generates an instruction to invoke a class (static) method of an interface.
   * @param ref the interface method reference
   * @return this builder
   */
  public CodeBuilder invokestatic(InterfaceMethodRefEntry ref);

  /**
   * Generates an instruction to invoke a class (static) method of a class.
   * @param ref the method reference
   * @return this builder
   */
  public CodeBuilder invokestatic(MethodRefEntry ref);

  /**
   * Generates an instruction to invoke a class (static) method of a class.
   * @param owner the owner class, must not be an interface
   * @param name the method name
   * @param type the method type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokestatic(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * Generates an instruction to invoke a class (static) method.
   * @param owner the owner class or interface
   * @param name the method name
   * @param type the method type
   * @param isInterface whether the owner is an interface
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokestatic(ClassDesc owner, String name, MethodTypeDesc type, boolean isInterface);

  /**
   * Generates an instruction to invoke an instance method; dispatch based on class.
   * @param ref the method reference
   * @return this builder
   */
  public CodeBuilder invokevirtual(MethodRefEntry ref);

  /**
   * Generates an instruction to invoke an instance method; dispatch based on class.
   * @param owner the owner class, must not be an interface
   * @param name the method name
   * @param type the method type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder invokevirtual(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * Generates an instruction to calculate bitwise OR of `ints`, also used for `boolean` OR.
   * @return this builder
   */
  public CodeBuilder ior();

  /**
   * Generates an instruction to calculate `ints` remainder.
   * @return this builder
   */
  public CodeBuilder irem();

  /**
   * Generates an instruction to return an `int` from this method.
   * @return this builder
   */
  public CodeBuilder ireturn();

  /**
   * Generates an instruction to shift an `int` left.
   * @return this builder
   */
  public CodeBuilder ishl();

  /**
   * Generates an instruction to shift an `int` right.
   * @return this builder
   */
  public CodeBuilder ishr();

  /**
   * Generates an instruction to store an `int` into a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder istore(int slot);

  /**
   * Generates an instruction to subtract `ints`.
   * @return this builder
   */
  public CodeBuilder isub();

  /**
   * Generates an instruction to logical shift an `int` right.
   * @return this builder
   */
  public CodeBuilder iushr();

  /**
   * Generates an instruction to calculate bitwise XOR of `ints`.
   * @return this builder
   */
  public CodeBuilder ixor();

  /**
   * Generates an instruction to access a jump table by key match and jump.
   * @param defaultTarget the default jump target
   * @param cases the switch cases
   * @return this builder
   */
  public CodeBuilder lookupswitch(Label defaultTarget, List<SwitchCase> cases);

  /**
   * Generates an instruction to convert a `long` into a `double`.
   * @return this builder
   */
  public CodeBuilder l2d();

  /**
   * Generates an instruction to convert a `long` into a `float`.
   * @return this builder
   */
  public CodeBuilder l2f();

  /**
   * Generates an instruction to convert a `long` into an `int`.
   * @return this builder
   */
  public CodeBuilder l2i();

  /**
   * Generates an instruction to add two `longs`.
   * @return this builder
   */
  public CodeBuilder ladd();

  /**
   * Generates an instruction to load from a `long` array.
   * @return this builder
   */
  public CodeBuilder laload();

  /**
   * Generates an instruction to calculate bitwise AND of `longs`.
   * @return this builder
   */
  public CodeBuilder land();

  /**
   * Generates an instruction to store into a `long` array.
   * @return this builder
   */
  public CodeBuilder lastore();

  /**
   * Generates an instruction to compare `longs`.
   * @return this builder
   */
  public CodeBuilder lcmp();

  /**
   * Generates an instruction pushing `long` constant 0 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder lconst_0();

  /**
   * Generates an instruction pushing `long` constant 1 onto the operand stack.
   * @return this builder
   */
  public CodeBuilder lconst_1();

  /**
   * Generates an instruction pushing an item from the run-time constant pool onto the operand stack.
   * @param value the constant value
   * @return this builder
   */
  public CodeBuilder ldc(ConstantDesc value);

  /**
   * Generates an instruction pushing an item from the run-time constant pool onto the operand stack.
   * @param entry the constant value
   * @return this builder
   */
  public CodeBuilder ldc(LoadableConstantEntry entry);

  /**
   * Generates an instruction to divide `longs`.
   * @return this builder
   */
  public CodeBuilder ldiv();

  /**
   * Generates an instruction to load a `long` from a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder lload(int slot);

  /**
   * Generates an instruction to multiply `longs`.
   * @return this builder
   */
  public CodeBuilder lmul();

  /**
   * Generates an instruction to negate a `long`.
   * @return this builder
   */
  public CodeBuilder lneg();

  /**
   * Generates an instruction to calculate bitwise OR of `longs`.
   * @return this builder
   */
  public CodeBuilder lor();

  /**
   * Generates an instruction to calculate `longs` remainder.
   * @return this builder
   */
  public CodeBuilder lrem();

  /**
   * Generates an instruction to return a `long` from this method.
   * @return this builder
   */
  public CodeBuilder lreturn();

  /**
   * Generates an instruction to shift a `long` left.
   * @return this builder
   */
  public CodeBuilder lshl();

  /**
   * Generates an instruction to shift a `long` right.
   * @return this builder
   */
  public CodeBuilder lshr();

  /**
   * Generates an instruction to store a `long` into a local variable.
   * @param slot the local variable slot
   * @return this builder
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public CodeBuilder lstore(int slot);

  /**
   * Generates an instruction to subtract `longs`.
   * @return this builder
   */
  public CodeBuilder lsub();

  /**
   * Generates an instruction to logical shift a `long` right.
   * @return this builder
   */
  public CodeBuilder lushr();

  /**
   * Generates an instruction to calculate bitwise XOR of `longs`.
   * @return this builder
   */
  public CodeBuilder lxor();

  /**
   * Generates an instruction to enter monitor for an object.
   * @return this builder
   */
  public CodeBuilder monitorenter();

  /**
   * Generates an instruction to exit monitor for an object.
   * @return this builder
   */
  public CodeBuilder monitorexit();

  /**
   * Generates an instruction to create a new multidimensional array.
   * @param array the array type
   * @param dims the number of dimensions
   * @return this builder
   * @throws IllegalArgumentException if `dims` is out of range
   */
  public CodeBuilder multianewarray(ClassEntry array, int dims);

  /**
   * Generates an instruction to create a new multidimensional array.
   * @param array the array type
   * @param dims the number of dimensions
   * @return this builder
   * @throws IllegalArgumentException if `array` represents a primitive type or if `dims` is out of range
   */
  public CodeBuilder multianewarray(ClassDesc array, int dims);

  /**
   * Generates an instruction to create a new object.
   * @param clazz the new class type
   * @return this builder
   */
  public CodeBuilder new_(ClassEntry clazz);

  /**
   * Generates an instruction to create a new object.
   * @param clazz the new class type
   * @return this builder
   * @throws IllegalArgumentException if `clazz` represents a primitive type
   */
  public CodeBuilder new_(ClassDesc clazz);

  /**
   * Generates an instruction to create a new array of a primitive type.
   * @param typeKind the primitive array type
   * @return this builder
   * @throws IllegalArgumentException when the `typeKind` is not a legal primitive array component type
   */
  public CodeBuilder newarray(TypeKind typeKind);

  /**
   * Generates an instruction to pop the top operand stack value.
   * @return this builder
   */
  public CodeBuilder pop();

  /**
   * Generates an instruction to pop the top one or two operand stack values.
   * @return this builder
   */
  public CodeBuilder pop2();

  /**
   * Generates an instruction to set field in an object.
   * @param ref the field reference
   * @return this builder
   */
  public CodeBuilder putfield(FieldRefEntry ref);

  /**
   * Generates an instruction to set field in an object.
   * @param owner the owner class
   * @param name the field name
   * @param type the field type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder putfield(ClassDesc owner, String name, ClassDesc type);

  /**
   * Generates an instruction to set static field in a class.
   * @param ref the field reference
   * @return this builder
   */
  public CodeBuilder putstatic(FieldRefEntry ref);

  /**
   * Generates an instruction to set static field in a class.
   * @param owner the owner class or interface
   * @param name the field name
   * @param type the field type
   * @return this builder
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public CodeBuilder putstatic(ClassDesc owner, String name, ClassDesc type);

  /**
   * Generates an instruction to return `void` from this method.
   * @return this builder
   */
  public CodeBuilder return_();

  /**
   * Generates an instruction to load from a `short` array.
   * @return this builder
   */
  public CodeBuilder saload();

  /**
   * Generates an instruction to store into a `short` array.
   * @return this builder
   */
  public CodeBuilder sastore();

  /**
   * Generates an instruction pushing an `int` in the range of `short`, `[-32768, 32767]`, onto the operand stack.
   * @param s the int in the range of short
   * @return this builder
   * @throws IllegalArgumentException if `s` is out of range of short
   */
  public CodeBuilder sipush(int s);

  /**
   * Generates an instruction to swap the top two operand stack values.
   * @return this builder
   */
  public CodeBuilder swap();

  /**
   * Generates an instruction to access a jump table by index and jump.
   * @param low the minimum key, inclusive
   * @param high the maximum key, inclusive
   * @param defaultTarget the default jump target
   * @param cases the switch cases
   * @return this builder
   * @throws IllegalArgumentException if the low value is greater than the high value, or if there are too many targets between the low and high values
   */
  public CodeBuilder tableswitch(int low, int high, Label defaultTarget, List<SwitchCase> cases);

  /**
   * Generates an instruction to access a jump table by index and jump.
   * @param defaultTarget the default jump target
   * @param cases the switch cases
   * @return this builder
   * @throws IllegalArgumentException if `cases` is empty
   */
  public CodeBuilder tableswitch(Label defaultTarget, List<SwitchCase> cases);
}
