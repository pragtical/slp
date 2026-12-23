import java.lang.classfile.constantpool.ConstantPoolBuilder;

/**
 * Builder for the constant pool of a `class` file.
 */
public interface ConstantPoolBuilder extends ConstantPool {

  /**
   * Returns a new constant pool builder.
   * @param classModel the class to copy from
   */
  public static ConstantPoolBuilder of(ClassModel classModel);

  /**
   * Returns a new constant pool builder.
   */
  public static ConstantPoolBuilder of();

  /**
   * {@return `true` if the index of any entry in the given constant pool refers to the same entry in this builder}
   * @param constantPool the given constant pool
   */
  public boolean canWriteDirect(ConstantPool constantPool);

  /**
   * Returns a `Utf8Entry` describing the provided `String`.
   * @param s the string
   */
  public Utf8Entry utf8Entry(String s);

  /**
   * {@return a `Utf8Entry` describing the `field descriptor string` of the provided `ClassDesc`}
   * @param desc the symbolic descriptor for the class
   */
  public Utf8Entry utf8Entry(ClassDesc desc);

  /**
   * {@return a `Utf8Entry` describing the `method descriptor string` of the provided `MethodTypeDesc`}
   * @param desc the symbolic descriptor for the method type
   */
  public Utf8Entry utf8Entry(MethodTypeDesc desc);

  /**
   * Returns a `ClassEntry` referring to the provided `Utf8Entry`.
   * @param ne the `Utf8Entry`
   */
  public ClassEntry classEntry(Utf8Entry ne);

  /**
   * {@return a `ClassEntry` describing the same reference type as the provided `ClassDesc`}
   * @param classDesc the symbolic descriptor for the reference type
   * @throws IllegalArgumentException if `classDesc` represents a primitive type
   */
  public ClassEntry classEntry(ClassDesc classDesc);

  /**
   * Returns a `PackageEntry` referring to the provided `Utf8Entry`.
   * @param nameEntry the `Utf8Entry`
   */
  public PackageEntry packageEntry(Utf8Entry nameEntry);

  /**
   * {@return a `PackageEntry` describing the same package as the provided `PackageDesc`}
   * @param packageDesc the symbolic descriptor for the package
   */
  public PackageEntry packageEntry(PackageDesc packageDesc);

  /**
   * Returns a `ModuleEntry` referring to the provided `Utf8Entry`.
   * @param moduleName the constant pool entry describing the module name
   */
  public ModuleEntry moduleEntry(Utf8Entry moduleName);

  /**
   * {@return a `ModuleEntry` describing the same module as the provided `ModuleDesc`}
   * @param moduleDesc the symbolic descriptor for the module
   */
  public ModuleEntry moduleEntry(ModuleDesc moduleDesc);

  /**
   * {@return a `NameAndTypeEntry` referring to the provided name and type `Utf8Entry`}
   * @param nameEntry the name `Utf8Entry`
   * @param typeEntry the type `Utf8Entry`
   */
  public NameAndTypeEntry nameAndTypeEntry(Utf8Entry nameEntry, Utf8Entry typeEntry);

  /**
   * {@return a `NameAndTypeEntry` describing the provided unqualified name and field descriptor}
   * @param name the unqualified name
   * @param type the field descriptor
   */
  public NameAndTypeEntry nameAndTypeEntry(String name, ClassDesc type);

  /**
   * {@return a `NameAndTypeEntry` describing the provided name and method descriptor}
   * @param name the unqualified name, or {@value ConstantDescs#INIT_NAME}
   * @param type the method descriptor
   */
  public NameAndTypeEntry nameAndTypeEntry(String name, MethodTypeDesc type);

  /**
   * {@return a `FieldRefEntry` referring to a `ClassEntry` and a `NameAndTypeEntry`}
   * @param owner the `ClassEntry`
   * @param nameAndType the `NameAndTypeEntry`
   */
  public FieldRefEntry fieldRefEntry(ClassEntry owner, NameAndTypeEntry nameAndType);

  /**
   * Returns a `FieldRefEntry` describing a field of a class.
   * @param owner the class or interface the field is a member of
   * @param name the unqualified name of the field
   * @param type the field descriptor
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public FieldRefEntry fieldRefEntry(ClassDesc owner, String name, ClassDesc type);

  /**
   * {@return a `MethodRefEntry` referring to a `ClassEntry` and a `NameAndTypeEntry`}
   * @param owner the `ClassEntry`
   * @param nameAndType the `NameAndTypeEntry`
   */
  public MethodRefEntry methodRefEntry(ClassEntry owner, NameAndTypeEntry nameAndType);

  /**
   * Returns a `MethodRefEntry` describing a method of a class.
   * @param owner the class the method is a member of
   * @param name the unqualified name, or special name {@value ConstantDescs#INIT_NAME}, of the method
   * @param type the method descriptor
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public MethodRefEntry methodRefEntry(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * Returns an `InterfaceMethodRefEntry` referring to a `ClassEntry` and a `NameAndTypeEntry`.
   * @param owner the `ClassEntry`
   * @param nameAndType the `NameAndTypeEntry`
   */
  public InterfaceMethodRefEntry interfaceMethodRefEntry(ClassEntry owner, NameAndTypeEntry nameAndType);

  /**
   * {@return an `InterfaceMethodRefEntry` describing a method of an interface}
   * @param owner the interface the method is a member of
   * @param name the unqualified name of the method
   * @param type the method descriptor
   * @throws IllegalArgumentException if `owner` represents a primitive type
   */
  public InterfaceMethodRefEntry interfaceMethodRefEntry(ClassDesc owner, String name, MethodTypeDesc type);

  /**
   * {@return a `MethodTypeEntry` describing the same method type as the provided `MethodTypeDesc`}
   * @param descriptor the symbolic descriptor of the method type
   */
  public MethodTypeEntry methodTypeEntry(MethodTypeDesc descriptor);

  /**
   * Returns a `MethodTypeEntry` referring to a `Utf8Entry`.
   * @param descriptor the `Utf8Entry`
   */
  public MethodTypeEntry methodTypeEntry(Utf8Entry descriptor);

  /**
   * {@return a `MethodHandleEntry` describing the same method handle as the given `DirectMethodHandleDesc`}
   * @param descriptor the symbolic descriptor of the method handle
   */
  public MethodHandleEntry methodHandleEntry(DirectMethodHandleDesc descriptor);

  /**
   * {@return a `MethodHandleEntry` encoding a reference kind and referring to a `MemberRefEntry`}
   * @param refKind the reference kind of the method handle
   * @param reference the `MemberRefEntry`
   * @throws IllegalArgumentException if `refKind` is not `u1`
   */
  public MethodHandleEntry methodHandleEntry(int refKind, MemberRefEntry reference);

  /**
   * {@return an `InvokeDynamicEntry` describing the same dynamic call site as the provided `DynamicCallSiteDesc`}
   * @param dcsd the symbolic descriptor of the dynamic call site
   */
  public InvokeDynamicEntry invokeDynamicEntry(DynamicCallSiteDesc dcsd);

  /**
   * Returns an `InvokeDynamicEntry` referring to a `BootstrapMethodEntry` and a `NameAndTypeEntry`.
   * @param bootstrapMethodEntry the `BootstrapMethodEntry`
   * @param nameAndType the `NameAndTypeEntry`
   */
  public InvokeDynamicEntry invokeDynamicEntry(BootstrapMethodEntry bootstrapMethodEntry, NameAndTypeEntry nameAndType);

  /**
   * {@return a `ConstantDynamicEntry` describing the dynamic constant as the provided `DynamicConstantDesc`}
   * @param dcd the symbolic descriptor of the constant
   */
  public ConstantDynamicEntry constantDynamicEntry(DynamicConstantDesc<?> dcd);

  /**
   * Returns a `ConstantDynamicEntry` referring to a `BootstrapMethodEntry` and a `NameAndTypeEntry`.
   * @param bootstrapMethodEntry the `BootstrapMethodEntry`
   * @param nameAndType the `NameAndTypeEntry`
   */
  public ConstantDynamicEntry constantDynamicEntry(BootstrapMethodEntry bootstrapMethodEntry, NameAndTypeEntry nameAndType);

  /**
   * Returns an `IntegerEntry` describing the provided value.
   * @param value the value
   */
  public IntegerEntry intEntry(int value);

  /**
   * Returns a `FloatEntry` describing the provided value.
   * @param value the value
   */
  public FloatEntry floatEntry(float value);

  /**
   * Returns a `LongEntry` describing the provided value.
   * @param value the value
   */
  public LongEntry longEntry(long value);

  /**
   * Returns a `DoubleEntry` describing the provided value.
   * @param value the value
   */
  public DoubleEntry doubleEntry(double value);

  /**
   * Returns a `StringEntry` referring to a `Utf8Entry`.
   * @param utf8 the `Utf8Entry`
   */
  public StringEntry stringEntry(Utf8Entry utf8);

  /**
   * Returns a `StringEntry` describing the provided value.
   * @param value the value
   */
  public StringEntry stringEntry(String value);

  /**
   * {@return a `ConstantValueEntry` describing the provided constant `Integer`, `Long`, `Float`, `Double`, or `String` value}
   * @param c the provided constant value
   * @throws IllegalArgumentException if the value is not one of `Integer`, `Long`, `Float`, `Double`, or `String`
   */
  public ConstantValueEntry constantValueEntry(ConstantDesc c);

  /**
   * {@return a `LoadableConstantEntry` describing the provided constant value}
   * @param c the nominal descriptor for the constant
   */
  public LoadableConstantEntry loadableConstantEntry(ConstantDesc c);

  /**
   * {@return a `BootstrapMethodEntry` describing the provided bootstrap method and arguments}
   * @param methodReference the bootstrap method
   * @param arguments the arguments
   * @throws IllegalArgumentException if the number of arguments exceeds the limit of `u2`
   */
  public BootstrapMethodEntry bsmEntry(DirectMethodHandleDesc methodReference, List<ConstantDesc> arguments);

  /**
   * Returns a `BootstrapMethodEntry` referring to a `MethodHandleEntry` and a list of `LoadableConstantEntry`.
   * @param methodReference the `MethodHandleEntry`
   * @param arguments the list of `LoadableConstantEntry`
   * @throws IllegalArgumentException if the number of arguments exceeds the limit of `u2`
   */
  public BootstrapMethodEntry bsmEntry(MethodHandleEntry methodReference, List<LoadableConstantEntry> arguments);
}
