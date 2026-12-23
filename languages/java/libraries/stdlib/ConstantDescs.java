import java.lang.constant.ConstantDescs;

/**
 * Predefined values of nominal descriptor for common constants, including descriptors for primitive class types and other common platform types, and descriptors for method handles for standard bootstrap methods.
 */
public class ConstantDescs {

  /**
   * Invocation name to use when no name is needed, such as the name of a constructor, or the invocation name of a dynamic constant or dynamic callsite when the bootstrap is known to ignore the invocation name.
   */
  public static final String DEFAULT_NAME;

  /**
   * `ClassDesc` representing `Object`
   */
  public static final ClassDesc CD_Object;

  /**
   * `ClassDesc` representing `String`
   */
  public static final ClassDesc CD_String;

  /**
   * `ClassDesc` representing `Class`
   */
  public static final ClassDesc CD_Class;

  /**
   * `ClassDesc` representing `Number`
   */
  public static final ClassDesc CD_Number;

  /**
   * `ClassDesc` representing `Integer`
   */
  public static final ClassDesc CD_Integer;

  /**
   * `ClassDesc` representing `Long`
   */
  public static final ClassDesc CD_Long;

  /**
   * `ClassDesc` representing `Float`
   */
  public static final ClassDesc CD_Float;

  /**
   * `ClassDesc` representing `Double`
   */
  public static final ClassDesc CD_Double;

  /**
   * `ClassDesc` representing `Short`
   */
  public static final ClassDesc CD_Short;

  /**
   * `ClassDesc` representing `Byte`
   */
  public static final ClassDesc CD_Byte;

  /**
   * `ClassDesc` representing `Character`
   */
  public static final ClassDesc CD_Character;

  /**
   * `ClassDesc` representing `Boolean`
   */
  public static final ClassDesc CD_Boolean;

  /**
   * `ClassDesc` representing `Void`
   */
  public static final ClassDesc CD_Void;

  /**
   * `ClassDesc` representing `Throwable`
   */
  public static final ClassDesc CD_Throwable;

  /**
   * `ClassDesc` representing `Exception`
   */
  public static final ClassDesc CD_Exception;

  /**
   * `ClassDesc` representing `Enum`
   */
  public static final ClassDesc CD_Enum;

  /**
   * `ClassDesc` representing `VarHandle`
   */
  public static final ClassDesc CD_VarHandle;

  /**
   * `ClassDesc` representing `MethodHandles`
   */
  public static final ClassDesc CD_MethodHandles;

  /**
   * `ClassDesc` representing `MethodHandles.Lookup`
   */
  public static final ClassDesc CD_MethodHandles_Lookup;

  /**
   * `ClassDesc` representing `MethodHandle`
   */
  public static final ClassDesc CD_MethodHandle;

  /**
   * `ClassDesc` representing `MethodType`
   */
  public static final ClassDesc CD_MethodType;

  /**
   * `ClassDesc` representing `CallSite`
   */
  public static final ClassDesc CD_CallSite;

  /**
   * `ClassDesc` representing `Collection`
   */
  public static final ClassDesc CD_Collection;

  /**
   * `ClassDesc` representing `List`
   */
  public static final ClassDesc CD_List;

  /**
   * `ClassDesc` representing `Set`
   */
  public static final ClassDesc CD_Set;

  /**
   * `ClassDesc` representing `Map`
   */
  public static final ClassDesc CD_Map;

  /**
   * `ClassDesc` representing `ConstantDesc`
   */
  public static final ClassDesc CD_ConstantDesc;

  /**
   * `ClassDesc` representing `ClassDesc`
   */
  public static final ClassDesc CD_ClassDesc;

  /**
   * `ClassDesc` representing `EnumDesc`
   */
  public static final ClassDesc CD_EnumDesc;

  /**
   * `ClassDesc` representing `MethodTypeDesc`
   */
  public static final ClassDesc CD_MethodTypeDesc;

  /**
   * `ClassDesc` representing `MethodHandleDesc`
   */
  public static final ClassDesc CD_MethodHandleDesc;

  /**
   * `ClassDesc` representing `DirectMethodHandleDesc`
   */
  public static final ClassDesc CD_DirectMethodHandleDesc;

  /**
   * `ClassDesc` representing `VarHandleDesc`
   */
  public static final ClassDesc CD_VarHandleDesc;

  /**
   * `ClassDesc` representing `DirectMethodHandleDesc.Kind`
   */
  public static final ClassDesc CD_MethodHandleDesc_Kind;

  /**
   * `ClassDesc` representing `DynamicConstantDesc`
   */
  public static final ClassDesc CD_DynamicConstantDesc;

  /**
   * `ClassDesc` representing `DynamicCallSiteDesc`
   */
  public static final ClassDesc CD_DynamicCallSiteDesc;

  /**
   * `ClassDesc` representing `ConstantBootstraps`
   */
  public static final ClassDesc CD_ConstantBootstraps;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.primitiveClass`
   */
  public static final DirectMethodHandleDesc BSM_PRIMITIVE_CLASS;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.enumConstant`
   */
  public static final DirectMethodHandleDesc BSM_ENUM_CONSTANT;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.getStaticFinal`
   */
  public static final DirectMethodHandleDesc BSM_GET_STATIC_FINAL;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.nullConstant`
   */
  public static final DirectMethodHandleDesc BSM_NULL_CONSTANT;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.fieldVarHandle`
   */
  public static final DirectMethodHandleDesc BSM_VARHANDLE_FIELD;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.staticFieldVarHandle`
   */
  public static final DirectMethodHandleDesc BSM_VARHANDLE_STATIC_FIELD;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.arrayVarHandle`
   */
  public static final DirectMethodHandleDesc BSM_VARHANDLE_ARRAY;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.invoke`
   */
  public static final DirectMethodHandleDesc BSM_INVOKE;

  /**
   * `MethodHandleDesc` representing `ConstantBootstraps.explicitCast`
   */
  public static final DirectMethodHandleDesc BSM_EXPLICIT_CAST;

  /**
   * `ClassDesc` representing the primitive type `int`
   */
  public static final ClassDesc CD_int;

  /**
   * `ClassDesc` representing the primitive type `long`
   */
  public static final ClassDesc CD_long;

  /**
   * `ClassDesc` representing the primitive type `float`
   */
  public static final ClassDesc CD_float;

  /**
   * `ClassDesc` representing the primitive type `double`
   */
  public static final ClassDesc CD_double;

  /**
   * `ClassDesc` representing the primitive type `short`
   */
  public static final ClassDesc CD_short;

  /**
   * `ClassDesc` representing the primitive type `byte`
   */
  public static final ClassDesc CD_byte;

  /**
   * `ClassDesc` representing the primitive type `char`
   */
  public static final ClassDesc CD_char;

  /**
   * `ClassDesc` representing the primitive type `boolean`
   */
  public static final ClassDesc CD_boolean;

  /**
   * `ClassDesc` representing the primitive type `void`
   */
  public static final ClassDesc CD_void;

  /**
   * `MethodHandleDesc` representing `MethodHandles.classData`
   */
  public static final DirectMethodHandleDesc BSM_CLASS_DATA;

  /**
   * `MethodHandleDesc` representing `MethodHandles.classDataAt`
   */
  public static final DirectMethodHandleDesc BSM_CLASS_DATA_AT;

  /**
   * Nominal descriptor representing the constant `null`
   */
  public static final ConstantDesc NULL;

  /**
   * Nominal descriptor representing the constant `Boolean#TRUE`
   */
  public static final DynamicConstantDesc<Boolean> TRUE;

  /**
   * Nominal descriptor representing the constant `Boolean#FALSE`
   */
  public static final DynamicConstantDesc<Boolean> FALSE;

  /**
   * The special name of instance initialization methods, {@value}.
   */
  public static final String INIT_NAME;

  /**
   * The special name of class initialization methods, {@value}.
   */
  public static final String CLASS_INIT_NAME;

  /**
   * Nominal descriptor representing the method descriptor `()V`, taking no argument and returning `void`.
   */
  public static final MethodTypeDesc MTD_void;

  /**
   * Returns a `MethodHandleDesc` corresponding to a bootstrap method for an `invokedynamic` callsite, which is a static method whose leading parameter types are `Lookup`, `String`, and `MethodType`.
   * @param owner the class declaring the method
   * @param name the unqualified name of the method
   * @param returnType the return type of the method
   * @param paramTypes the types of the static bootstrap arguments, if any
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any of the arguments are null
   */
  public static DirectMethodHandleDesc ofCallsiteBootstrap(ClassDesc owner, String name, ClassDesc returnType, ClassDesc... paramTypes);

  /**
   * Returns a `MethodHandleDesc` corresponding to a bootstrap method for a dynamic constant, which is a static method whose leading arguments are `Lookup`, `String`, and `Class`.
   * @param owner the class declaring the method
   * @param name the unqualified name of the method
   * @param returnType the return type of the method
   * @param paramTypes the types of the static bootstrap arguments, if any
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any of the arguments are null
   */
  public static DirectMethodHandleDesc ofConstantBootstrap(ClassDesc owner, String name, ClassDesc returnType, ClassDesc... paramTypes);
}
