import java.lang.classfile.ClassBuilder;

/**
 * A builder for a `class` file.
 */
public interface ClassBuilder extends ClassFileBuilder {

  /**
   * Sets the version of this class.
   * @param major the major version number
   * @param minor the minor version number
   * @return this builder
   * @throws IllegalArgumentException if `major` or `minor` is not `u2`; `minor` may be `-1` to indicate {@value ClassFile#PREVIEW_MINOR_VERSION}
   */
  public ClassBuilder withVersion(int major, int minor);

  /**
   * Sets the access flags of this class.
   * @param flags the access flags, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public ClassBuilder withFlags(int flags);

  /**
   * Sets the access flags of this class.
   * @param flags the access flags, as flag enums
   * @return this builder
   * @throws IllegalArgumentException if any flag cannot be applied to the `AccessFlag.Location#CLASS` location
   */
  public ClassBuilder withFlags(AccessFlag... flags);

  /**
   * Sets the superclass of this class.
   * @param superclassEntry the superclass
   * @return this builder
   */
  public ClassBuilder withSuperclass(ClassEntry superclassEntry);

  /**
   * Sets the superclass of this class.
   * @param desc the superclass
   * @return this builder
   * @throws IllegalArgumentException if `desc` represents a primitive type
   */
  public ClassBuilder withSuperclass(ClassDesc desc);

  /**
   * Sets the interfaces of this class.
   * @param interfaces the interfaces
   * @return this builder
   * @throws IllegalArgumentException if the number of interfaces exceeds the limit of `u2`
   */
  public ClassBuilder withInterfaces(List<ClassEntry> interfaces);

  /**
   * Sets the interfaces of this class.
   * @param interfaces the interfaces
   * @return this builder
   * @throws IllegalArgumentException if the number of interfaces exceeds the limit of `u2`
   */
  public ClassBuilder withInterfaces(ClassEntry... interfaces);

  /**
   * Sets the interfaces of this class.
   * @param interfaces the interfaces
   * @return this builder
   * @throws IllegalArgumentException if any of `interfaces` is primitive, or if the number of interfaces exceeds the limit of `u2`
   */
  public ClassBuilder withInterfaceSymbols(List<ClassDesc> interfaces);

  /**
   * Sets the interfaces of this class.
   * @param interfaces the interfaces
   * @return this builder
   * @throws IllegalArgumentException if any of `interfaces` is primitive, or if the number of interfaces exceeds the limit of `u2`
   */
  public ClassBuilder withInterfaceSymbols(ClassDesc... interfaces);

  /**
   * Adds a field.
   * @param name the field name
   * @param descriptor the field descriptor string
   * @param handler handler to supply the contents of the field
   * @return this builder
   */
  public ClassBuilder withField(Utf8Entry name, Utf8Entry descriptor, Consumer<? super FieldBuilder> handler);

  /**
   * Adds a field, with only access flags.
   * @param name the field name
   * @param descriptor the field descriptor string
   * @param flags the access flags for this field, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public ClassBuilder withField(Utf8Entry name, Utf8Entry descriptor, int flags);

  /**
   * Adds a field.
   * @param name the field name
   * @param descriptor the symbolic field descriptor
   * @param handler handler to supply the contents of the field
   * @return this builder
   */
  public ClassBuilder withField(String name, ClassDesc descriptor, Consumer<? super FieldBuilder> handler);

  /**
   * Adds a field, with only access flags.
   * @param name the field name
   * @param descriptor the symbolic field descriptor
   * @param flags the access flags for this field, as a bit mask
   * @return this builder
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public ClassBuilder withField(String name, ClassDesc descriptor, int flags);

  /**
   * Adds a field by transforming a field from another class.
   * @param field the field to be transformed
   * @param transform the transform to apply to the field
   * @return this builder
   */
  public ClassBuilder transformField(FieldModel field, FieldTransform transform);

  /**
   * Adds a method.
   * @param name the method name
   * @param descriptor the method descriptor
   * @param methodFlags the access flags as a bit mask, with the `ACC_STATIC` bit definitely set
   * @param handler handler to supply the contents of the method
   * @return this builder
   * @throws IllegalArgumentException if `methodFlags` is not `u2`
   */
  public ClassBuilder withMethod(Utf8Entry name, Utf8Entry descriptor, int methodFlags, Consumer<? super MethodBuilder> handler);

  /**
   * Adds a method, with only access flags and a `CodeModel`.
   * @param name the method name
   * @param descriptor the method descriptor
   * @param methodFlags the access flags as a bit mask, with the `ACC_STATIC` bit definitely set
   * @param handler handler to supply the contents of the method body
   * @return this builder
   * @throws IllegalArgumentException if `methodFlags` is not `u2`
   */
  public ClassBuilder withMethodBody(Utf8Entry name, Utf8Entry descriptor, int methodFlags, Consumer<? super CodeBuilder> handler);

  /**
   * Adds a method.
   * @param name the method name
   * @param descriptor the method descriptor
   * @param methodFlags the access flags as a bit mask, with the `ACC_STATIC` bit definitely set
   * @param handler handler to supply the contents of the method
   * @return this builder
   * @throws IllegalArgumentException if `methodFlags` is not `u2`
   */
  public ClassBuilder withMethod(String name, MethodTypeDesc descriptor, int methodFlags, Consumer<? super MethodBuilder> handler);

  /**
   * Adds a method, with only access flags and a `CodeModel`.
   * @param name the method name
   * @param descriptor the method descriptor
   * @param methodFlags the access flags as a bit mask, with the `ACC_STATIC` bit definitely set
   * @param handler handler to supply the contents of the method body
   * @return this builder
   * @throws IllegalArgumentException if `methodFlags` is not `u2`
   */
  public ClassBuilder withMethodBody(String name, MethodTypeDesc descriptor, int methodFlags, Consumer<? super CodeBuilder> handler);

  /**
   * Adds a method by transforming a method from another class.
   * @param method the method to be transformed
   * @param transform the transform to apply to the method
   * @return this builder
   */
  public ClassBuilder transformMethod(MethodModel method, MethodTransform transform);
}
