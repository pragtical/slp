import java.lang.classfile.TypeKind;

/**
 * Describes the data types Java Virtual Machine operates on.
 */
public class TypeKind {

  /**
   * Return the TypeKind constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static TypeKind[] values();

  /**
   * Look up a TypeKind constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static TypeKind valueOf(String name);

  /**
   * The primitive type `boolean`.
   */
  public static final TypeKind BOOLEAN;

  /**
   * The primitive type `byte`.
   */
  public static final TypeKind BYTE;

  /**
   * The primitive type `char`.
   */
  public static final TypeKind CHAR;

  /**
   * The primitive type `short`.
   */
  public static final TypeKind SHORT;

  /**
   * The primitive type `int`.
   */
  public static final TypeKind INT;

  /**
   * The primitive type `long`.
   */
  public static final TypeKind LONG;

  /**
   * The primitive type `float`.
   */
  public static final TypeKind FLOAT;

  /**
   * The primitive type `double`.
   */
  public static final TypeKind DOUBLE;

  /**
   * A reference type.
   */
  public static final TypeKind REFERENCE;

  /**
   * The `void` type, for absence of a value.
   */
  public static final TypeKind VOID;

  /**
   * {@return the most specific upper bound field descriptor that can store any value of this type}
   */
  public ClassDesc upperBound();

  /**
   * {@return the code used by the `newarray` instruction to create an array of this component type, or `-1` if this type is not supported by `newarray`}
   */
  public int newarrayCode();

  /**
   * Returns the number of local variable index or operand stack depth consumed by this type.
   */
  public int slotSize();

  /**
   * {@return the `computational type` for this type, or `void` for `void`}
   */
  public TypeKind asLoadable();

  /**
   * Returns the component type described by the array code used as an operand to `newarray`.
   * @param newarrayCode the operand of the `newarray` instruction
   * @throws IllegalArgumentException if the code is invalid
   */
  public static TypeKind fromNewarrayCode(int newarrayCode);

  /**
   * Returns the type associated with the specified field descriptor.
   * @param s the field descriptor
   * @throws IllegalArgumentException only if the descriptor is not valid
   */
  public static TypeKind fromDescriptor(CharSequence s);

  /**
   * Returns the type associated with the specified field descriptor.
   * @param descriptor the field descriptor
   */
  public static TypeKind from(TypeDescriptor.OfField<?> descriptor);
}
