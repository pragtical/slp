import java.lang.invoke.MethodHandleInfo;

/**
 * A symbolic reference obtained by cracking a direct method handle into its constituent symbolic parts.
 */
public interface MethodHandleInfo {

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_getField;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_getStatic;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_putField;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_putStatic;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_invokeVirtual;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_invokeStatic;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_invokeSpecial;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_newInvokeSpecial;

  /**
   * A direct method handle reference kind, as defined in the table above.
   */
  public static final int REF_invokeInterface;

  /**
   * Returns the reference kind of the cracked method handle, which in turn determines whether the method handle's underlying member was a constructor, method, or field.
   * @return the integer code for the kind of reference used to access the underlying member
   */
  public int getReferenceKind();

  /**
   * Returns the class in which the cracked method handle's underlying member was defined.
   * @return the declaring class of the underlying member
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the name of the cracked method handle's underlying member.
   * @return the simple name of the underlying member
   */
  public String getName();

  /**
   * Returns the nominal type of the cracked symbolic reference, expressed as a method type.
   * @return the type of the underlying member, expressed as a method type
   */
  public MethodType getMethodType();

  /**
   * Reflects the underlying member as a method, constructor, or field object.
   * @param expected a class object representing the desired result type `T`
   * @param lookup the lookup object that created this MethodHandleInfo, or one with equivalent access privileges
   * @return a reference to the method, constructor, or field object
   * @throws ClassCastException if the member is not of the expected type
   * @throws NullPointerException if either argument is `null`
   * @throws IllegalArgumentException if the underlying member is not accessible to the given lookup object
   */
  public T reflectAs(Class<T> expected, Lookup lookup);

  /**
   * Returns the access modifiers of the underlying member.
   * @return the Java language modifiers for underlying member, or -1 if the member cannot be accessed
   */
  public int getModifiers();

  /**
   * Determines if the underlying member was a variable arity method or constructor.
   * @return `true` if and only if the underlying member was declared with variable arity.
   */
  public boolean isVarArgs();

  /**
   * Returns the descriptive name of the given reference kind, as defined in the table above.
   * @param referenceKind an integer code for a kind of reference used to access a class member
   * @return a mixed-case string such as `"getField"`
   * @throws IllegalArgumentException if the argument is not a valid reference kind number
   */
  public static String referenceKindToString(int referenceKind);

  /**
   * Returns a string representation for a `MethodHandleInfo`, given the four parts of its symbolic reference.
   * @param kind the `reference kind` part of the symbolic reference
   * @param defc the `declaring class` part of the symbolic reference
   * @param name the `member name` part of the symbolic reference
   * @param type the `method type` part of the symbolic reference
   * @return a string of the form `"RK C.N:MT"`
   * @throws IllegalArgumentException if the first argument is not a valid reference kind number
   * @throws NullPointerException if any reference argument is `null`
   */
  public static String toString(int kind, Class<?> defc, String name, MethodType type);
}
