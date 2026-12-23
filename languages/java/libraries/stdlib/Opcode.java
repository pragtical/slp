import java.lang.classfile.Opcode;

/**
 * Describes the opcodes of the JVM instruction set, as described in JVMS 6.5.
 */
public class Opcode {

  /**
   * Return the Opcode constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static Opcode[] values();

  /**
   * Look up a Opcode constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static Opcode valueOf(String name);

  /**
   * Do nothing.
   */
  public static final Opcode NOP;

  /**
   * Push `null`.
   */
  public static final Opcode ACONST_NULL;

  /**
   * Push `int` constant `-1`.
   */
  public static final Opcode ICONST_M1;

  /**
   * Push `int` constant `0`.
   */
  public static final Opcode ICONST_0;

  /**
   * Push `int` constant `1`.
   */
  public static final Opcode ICONST_1;

  /**
   * Push `int` constant `2`.
   */
  public static final Opcode ICONST_2;

  /**
   * Push `int` constant `3`.
   */
  public static final Opcode ICONST_3;

  /**
   * Push `int` constant `4`.
   */
  public static final Opcode ICONST_4;

  /**
   * Push `int` constant `5`.
   */
  public static final Opcode ICONST_5;

  /**
   * Push `long` constant `0L`.
   */
  public static final Opcode LCONST_0;

  /**
   * Push `long` constant `1L`.
   */
  public static final Opcode LCONST_1;

  /**
   * Push `float` constant `0.0F`.
   */
  public static final Opcode FCONST_0;

  /**
   * Push `float` constant `1.0F`.
   */
  public static final Opcode FCONST_1;

  /**
   * Push `float` constant `2.0F`.
   */
  public static final Opcode FCONST_2;

  /**
   * Push `double` constant `0.0D`.
   */
  public static final Opcode DCONST_0;

  /**
   * Push `double` constant `1.0D`.
   */
  public static final Opcode DCONST_1;

  /**
   * Push `int` value from sign-extension of immediate `byte` value.
   */
  public static final Opcode BIPUSH;

  /**
   * Push `int` value from sign-extension of immediate `short` value.
   */
  public static final Opcode SIPUSH;

  /**
   * Push item from run-time constant pool.
   */
  public static final Opcode LDC;

  /**
   * Push item from run-time constant pool (wide index).
   */
  public static final Opcode LDC_W;

  /**
   * Push `long` or `double` from run-time constant pool (wide index).
   */
  public static final Opcode LDC2_W;

  /**
   * Load `int` from local variable.
   */
  public static final Opcode ILOAD;

  /**
   * Load `long` from local variable.
   */
  public static final Opcode LLOAD;

  /**
   * Load `float` from local variable.
   */
  public static final Opcode FLOAD;

  /**
   * Load `double` from local variable.
   */
  public static final Opcode DLOAD;

  /**
   * Load `reference` from local variable.
   */
  public static final Opcode ALOAD;

  /**
   * Load `int` from local variable slot `0`.
   */
  public static final Opcode ILOAD_0;

  /**
   * Load `int` from local variable slot `1`.
   */
  public static final Opcode ILOAD_1;

  /**
   * Load `int` from local variable slot `2`.
   */
  public static final Opcode ILOAD_2;

  /**
   * Load `int` from local variable slot `3`.
   */
  public static final Opcode ILOAD_3;

  /**
   * Load `long` from local variable slot `0`.
   */
  public static final Opcode LLOAD_0;

  /**
   * Load `long` from local variable slot `1`.
   */
  public static final Opcode LLOAD_1;

  /**
   * Load `long` from local variable slot `2`.
   */
  public static final Opcode LLOAD_2;

  /**
   * Load `long` from local variable slot `3`.
   */
  public static final Opcode LLOAD_3;

  /**
   * Load `float` from local variable slot `0`.
   */
  public static final Opcode FLOAD_0;

  /**
   * Load `float` from local variable slot `1`.
   */
  public static final Opcode FLOAD_1;

  /**
   * Load `float` from local variable slot `2`.
   */
  public static final Opcode FLOAD_2;

  /**
   * Load `float` from local variable slot `3`.
   */
  public static final Opcode FLOAD_3;

  /**
   * Load `double` from local variable slot `0`.
   */
  public static final Opcode DLOAD_0;

  /**
   * Load `double` from local variable slot `1`.
   */
  public static final Opcode DLOAD_1;

  /**
   * Load `double` from local variable slot `2`.
   */
  public static final Opcode DLOAD_2;

  /**
   * Load `double` from local variable slot `3`.
   */
  public static final Opcode DLOAD_3;

  /**
   * Load `reference` from local variable slot `0`.
   */
  public static final Opcode ALOAD_0;

  /**
   * Load `reference` from local variable slot `1`.
   */
  public static final Opcode ALOAD_1;

  /**
   * Load `reference` from local variable slot `2`.
   */
  public static final Opcode ALOAD_2;

  /**
   * Load `reference` from local variable slot `3`.
   */
  public static final Opcode ALOAD_3;

  /**
   * Load `int` from array.
   */
  public static final Opcode IALOAD;

  /**
   * Load `long` from array.
   */
  public static final Opcode LALOAD;

  /**
   * Load `float` from array.
   */
  public static final Opcode FALOAD;

  /**
   * Load `double` from array.
   */
  public static final Opcode DALOAD;

  /**
   * Load `reference` from array.
   */
  public static final Opcode AALOAD;

  /**
   * Load `byte` or `boolean` from array.
   */
  public static final Opcode BALOAD;

  /**
   * Load `char` from array.
   */
  public static final Opcode CALOAD;

  /**
   * Load `short` from array.
   */
  public static final Opcode SALOAD;

  /**
   * Store `int` into local variable.
   */
  public static final Opcode ISTORE;

  /**
   * Store `long` into local variable.
   */
  public static final Opcode LSTORE;

  /**
   * Store `float` into local variable.
   */
  public static final Opcode FSTORE;

  /**
   * Store `double` into local variable.
   */
  public static final Opcode DSTORE;

  /**
   * Store `reference` into local variable.
   */
  public static final Opcode ASTORE;

  /**
   * Store `int` into local variable slot `0`.
   */
  public static final Opcode ISTORE_0;

  /**
   * Store `int` into local variable slot `1`.
   */
  public static final Opcode ISTORE_1;

  /**
   * Store `int` into local variable slot `2`.
   */
  public static final Opcode ISTORE_2;

  /**
   * Store `int` into local variable slot `3`.
   */
  public static final Opcode ISTORE_3;

  /**
   * Store `long` into local variable slot `0`.
   */
  public static final Opcode LSTORE_0;

  /**
   * Store `long` into local variable slot `1`.
   */
  public static final Opcode LSTORE_1;

  /**
   * Store `long` into local variable slot `2`.
   */
  public static final Opcode LSTORE_2;

  /**
   * Store `long` into local variable slot `3`.
   */
  public static final Opcode LSTORE_3;

  /**
   * Store `float` into local variable slot `0`.
   */
  public static final Opcode FSTORE_0;

  /**
   * Store `float` into local variable slot `1`.
   */
  public static final Opcode FSTORE_1;

  /**
   * Store `float` into local variable slot `2`.
   */
  public static final Opcode FSTORE_2;

  /**
   * Store `float` into local variable slot `3`.
   */
  public static final Opcode FSTORE_3;

  /**
   * Store `double` into local variable slot `0`.
   */
  public static final Opcode DSTORE_0;

  /**
   * Store `double` into local variable slot `1`.
   */
  public static final Opcode DSTORE_1;

  /**
   * Store `double` into local variable slot `2`.
   */
  public static final Opcode DSTORE_2;

  /**
   * Store `double` into local variable slot `3`.
   */
  public static final Opcode DSTORE_3;

  /**
   * Store `reference` into local variable slot `0`.
   */
  public static final Opcode ASTORE_0;

  /**
   * Store `reference` into local variable slot `1`.
   */
  public static final Opcode ASTORE_1;

  /**
   * Store `reference` into local variable slot `2`.
   */
  public static final Opcode ASTORE_2;

  /**
   * Store `reference` into local variable slot `3`.
   */
  public static final Opcode ASTORE_3;

  /**
   * Store into `int` array.
   */
  public static final Opcode IASTORE;

  /**
   * Store into `long` array.
   */
  public static final Opcode LASTORE;

  /**
   * Store into `float` array.
   */
  public static final Opcode FASTORE;

  /**
   * Store into `double` array.
   */
  public static final Opcode DASTORE;

  /**
   * Store into `reference` array.
   */
  public static final Opcode AASTORE;

  /**
   * Store into `byte` or `boolean` array.
   */
  public static final Opcode BASTORE;

  /**
   * Store into `char` array.
   */
  public static final Opcode CASTORE;

  /**
   * Store into `short` array.
   */
  public static final Opcode SASTORE;

  /**
   * Pop the top operand stack value.
   */
  public static final Opcode POP;

  /**
   * Pop the top one or two operand stack values.
   */
  public static final Opcode POP2;

  /**
   * Duplicate the top operand stack value.
   */
  public static final Opcode DUP;

  /**
   * Duplicate the top operand stack value and insert two values down.
   */
  public static final Opcode DUP_X1;

  /**
   * Duplicate the top operand stack value and insert two or three values down.
   */
  public static final Opcode DUP_X2;

  /**
   * Duplicate the top one or two operand stack values.
   */
  public static final Opcode DUP2;

  /**
   * Duplicate the top one or two operand stack values and insert two or three values down.
   */
  public static final Opcode DUP2_X1;

  /**
   * Duplicate the top one or two operand stack values and insert two, three, or four values down.
   */
  public static final Opcode DUP2_X2;

  /**
   * Swap the top two operand stack values.
   */
  public static final Opcode SWAP;

  /**
   * Add `int`.
   */
  public static final Opcode IADD;

  /**
   * Add `long`.
   */
  public static final Opcode LADD;

  /**
   * Add `float`.
   */
  public static final Opcode FADD;

  /**
   * Add `double`.
   */
  public static final Opcode DADD;

  /**
   * Subtract `int`.
   */
  public static final Opcode ISUB;

  /**
   * Subtract `long`.
   */
  public static final Opcode LSUB;

  /**
   * Subtract `float`.
   */
  public static final Opcode FSUB;

  /**
   * Subtract `double`.
   */
  public static final Opcode DSUB;

  /**
   * Multiply `int`.
   */
  public static final Opcode IMUL;

  /**
   * Multiply `long`.
   */
  public static final Opcode LMUL;

  /**
   * Multiply `float`.
   */
  public static final Opcode FMUL;

  /**
   * Multiply `double`.
   */
  public static final Opcode DMUL;

  /**
   * Divide `int`.
   */
  public static final Opcode IDIV;

  /**
   * Divide `long`.
   */
  public static final Opcode LDIV;

  /**
   * Divide `float`.
   */
  public static final Opcode FDIV;

  /**
   * Divide `double`.
   */
  public static final Opcode DDIV;

  /**
   * Remainder `int`.
   */
  public static final Opcode IREM;

  /**
   * Remainder `long`.
   */
  public static final Opcode LREM;

  /**
   * Remainder `float`.
   */
  public static final Opcode FREM;

  /**
   * Remainder `double`.
   */
  public static final Opcode DREM;

  /**
   * Negate `int`.
   */
  public static final Opcode INEG;

  /**
   * Negate `long`.
   */
  public static final Opcode LNEG;

  /**
   * Negate `float`.
   */
  public static final Opcode FNEG;

  /**
   * Negate `double`.
   */
  public static final Opcode DNEG;

  /**
   * Shift left `int`.
   */
  public static final Opcode ISHL;

  /**
   * Shift left `long`.
   */
  public static final Opcode LSHL;

  /**
   * Arithmetic shift right `int`.
   */
  public static final Opcode ISHR;

  /**
   * Arithmetic shift right `long`.
   */
  public static final Opcode LSHR;

  /**
   * Logical shift right `int`.
   */
  public static final Opcode IUSHR;

  /**
   * Logical shift right `long`.
   */
  public static final Opcode LUSHR;

  /**
   * Bitwise AND `int`.
   */
  public static final Opcode IAND;

  /**
   * Bitwise AND `long`.
   */
  public static final Opcode LAND;

  /**
   * Bitwise OR `int`.
   */
  public static final Opcode IOR;

  /**
   * Bitwise OR `long`.
   */
  public static final Opcode LOR;

  /**
   * Bitwise XOR `int`.
   */
  public static final Opcode IXOR;

  /**
   * Bitwise XOR `long`.
   */
  public static final Opcode LXOR;

  /**
   * Increment `int` local variable by constant.
   */
  public static final Opcode IINC;

  /**
   * Convert `int` to `long`.
   */
  public static final Opcode I2L;

  /**
   * Convert `int` to `float`.
   */
  public static final Opcode I2F;

  /**
   * Convert `int` to `double`.
   */
  public static final Opcode I2D;

  /**
   * Convert `long` to `int`.
   */
  public static final Opcode L2I;

  /**
   * Convert `long` to `float`.
   */
  public static final Opcode L2F;

  /**
   * Convert `long` to `double`.
   */
  public static final Opcode L2D;

  /**
   * Convert `float` to `int`.
   */
  public static final Opcode F2I;

  /**
   * Convert `float` to `long`.
   */
  public static final Opcode F2L;

  /**
   * Convert `float` to `double`.
   */
  public static final Opcode F2D;

  /**
   * Convert `double` to `int`.
   */
  public static final Opcode D2I;

  /**
   * Convert `double` to `long`.
   */
  public static final Opcode D2L;

  /**
   * Convert `double` to `float`.
   */
  public static final Opcode D2F;

  /**
   * Convert `int` to `byte`.
   */
  public static final Opcode I2B;

  /**
   * Convert `int` to `char`.
   */
  public static final Opcode I2C;

  /**
   * Convert `int` to `short`.
   */
  public static final Opcode I2S;

  /**
   * Compare `long`.
   */
  public static final Opcode LCMP;

  /**
   * Compare `float`.
   */
  public static final Opcode FCMPL;

  /**
   * Compare `float`.
   */
  public static final Opcode FCMPG;

  /**
   * Compare `double`.
   */
  public static final Opcode DCMPL;

  /**
   * Compare `double`.
   */
  public static final Opcode DCMPG;

  /**
   * Branch if `int` comparison `== 0` succeeds.
   */
  public static final Opcode IFEQ;

  /**
   * Branch if `int` comparison `!= 0` succeeds.
   */
  public static final Opcode IFNE;

  /**
   * Branch if `int` comparison `< 0` succeeds.
   */
  public static final Opcode IFLT;

  /**
   * Branch if `int` comparison `>= 0` succeeds.
   */
  public static final Opcode IFGE;

  /**
   * Branch if `int` comparison `> 0` succeeds.
   */
  public static final Opcode IFGT;

  /**
   * Branch if `int` comparison `<= 0` succeeds.
   */
  public static final Opcode IFLE;

  /**
   * Branch if `int` comparison `operand1 == operand2` succeeds.
   */
  public static final Opcode IF_ICMPEQ;

  /**
   * Branch if `int` comparison `operand1 != operand2` succeeds.
   */
  public static final Opcode IF_ICMPNE;

  /**
   * Branch if `int` comparison `operand1 < operand2` succeeds.
   */
  public static final Opcode IF_ICMPLT;

  /**
   * Branch if `int` comparison `operand1 >= operand2` succeeds.
   */
  public static final Opcode IF_ICMPGE;

  /**
   * Branch if `int` comparison `operand1 > operand2` succeeds.
   */
  public static final Opcode IF_ICMPGT;

  /**
   * Branch if `int` comparison `operand1 <= operand2` succeeds.
   */
  public static final Opcode IF_ICMPLE;

  /**
   * Branch if `reference` comparison `operand1 == operand2` succeeds.
   */
  public static final Opcode IF_ACMPEQ;

  /**
   * Branch if `reference` comparison `operand1 != operand2` succeeds.
   */
  public static final Opcode IF_ACMPNE;

  /**
   * Branch always.
   */
  public static final Opcode GOTO;

  /**
   * (Discontinued) Jump subroutine; last used in major version {@value ClassFile#JAVA_6_VERSION}.
   */
  public static final Opcode JSR;

  /**
   * (Discontinued) Return from subroutine; last used in major version {@value ClassFile#JAVA_6_VERSION}.
   */
  public static final Opcode RET;

  /**
   * Access jump table by index and jump.
   */
  public static final Opcode TABLESWITCH;

  /**
   * Access jump table by key match and jump.
   */
  public static final Opcode LOOKUPSWITCH;

  /**
   * Return `int` from method.
   */
  public static final Opcode IRETURN;

  /**
   * Return `long` from method.
   */
  public static final Opcode LRETURN;

  /**
   * Return `float` from method.
   */
  public static final Opcode FRETURN;

  /**
   * Return `double` from method.
   */
  public static final Opcode DRETURN;

  /**
   * Return `reference` from method.
   */
  public static final Opcode ARETURN;

  /**
   * Return `void` from method.
   */
  public static final Opcode RETURN;

  /**
   * Get `static` field from class.
   */
  public static final Opcode GETSTATIC;

  /**
   * Set `static` field in class.
   */
  public static final Opcode PUTSTATIC;

  /**
   * Fetch field from object.
   */
  public static final Opcode GETFIELD;

  /**
   * Set field in object.
   */
  public static final Opcode PUTFIELD;

  /**
   * Invoke instance method; dispatch based on class.
   */
  public static final Opcode INVOKEVIRTUAL;

  /**
   * Invoke instance method; direct invocation of instance initialization methods and methods of the current class and its supertypes.
   */
  public static final Opcode INVOKESPECIAL;

  /**
   * Invoke a class (`static`) method.
   */
  public static final Opcode INVOKESTATIC;

  /**
   * Invoke interface method.
   */
  public static final Opcode INVOKEINTERFACE;

  /**
   * Invoke a dynamically-computed call site.
   */
  public static final Opcode INVOKEDYNAMIC;

  /**
   * Create new object.
   */
  public static final Opcode NEW;

  /**
   * Create new array.
   */
  public static final Opcode NEWARRAY;

  /**
   * Create new array of `reference`.
   */
  public static final Opcode ANEWARRAY;

  /**
   * Get length of array.
   */
  public static final Opcode ARRAYLENGTH;

  /**
   * Throw exception or error.
   */
  public static final Opcode ATHROW;

  /**
   * Check whether object is of given type.
   */
  public static final Opcode CHECKCAST;

  /**
   * Determine if object is of given type.
   */
  public static final Opcode INSTANCEOF;

  /**
   * Enter monitor for object.
   */
  public static final Opcode MONITORENTER;

  /**
   * Exit monitor for object.
   */
  public static final Opcode MONITOREXIT;

  /**
   * Create new multidimensional array.
   */
  public static final Opcode MULTIANEWARRAY;

  /**
   * Branch if `reference` is `null`.
   */
  public static final Opcode IFNULL;

  /**
   * Branch if `reference` is not `null`.
   */
  public static final Opcode IFNONNULL;

  /**
   * Branch always (wide index).
   */
  public static final Opcode GOTO_W;

  /**
   * (Discontinued) Jump subroutine (wide index); last used in major version {@value ClassFile#JAVA_6_VERSION}.
   */
  public static final Opcode JSR_W;

  /**
   * Load `int` from local variable (wide index).
   */
  public static final Opcode ILOAD_W;

  /**
   * Load `long` from local variable (wide index).
   */
  public static final Opcode LLOAD_W;

  /**
   * Load `float` from local variable (wide index).
   */
  public static final Opcode FLOAD_W;

  /**
   * Load `double` from local variable (wide index).
   */
  public static final Opcode DLOAD_W;

  /**
   * Load `reference` from local variable (wide index).
   */
  public static final Opcode ALOAD_W;

  /**
   * Store `int` into local variable (wide index).
   */
  public static final Opcode ISTORE_W;

  /**
   * Store `long` into local variable (wide index).
   */
  public static final Opcode LSTORE_W;

  /**
   * Store `float` into local variable (wide index).
   */
  public static final Opcode FSTORE_W;

  /**
   * Store `double` into local variable (wide index).
   */
  public static final Opcode DSTORE_W;

  /**
   * Store `reference` into local variable (wide index).
   */
  public static final Opcode ASTORE_W;

  /**
   * (Discontinued) Return from subroutine (wide index); last used in major version {@value ClassFile#JAVA_6_VERSION}.
   */
  public static final Opcode RET_W;

  /**
   * Increment local variable by constant (wide index).
   */
  public static final Opcode IINC_W;

  /**
   * Returns the opcode value.
   */
  public int bytecode();

  /**
   * Returns true if this is a pseudo-opcode modified by wide opcode.
   */
  public boolean isWide();

  /**
   * Returns size of the instruction in bytes if fixed, or -1 otherwise.
   */
  public int sizeIfFixed();

  /**
   * Returns operation kind.
   */
  public Kind kind();
}
