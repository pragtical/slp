import java.lang.classfile.ClassFile;

/**
 * Provides ability to parse, transform, and generate `class` files.
 */
public interface ClassFile {

  /**
   * Returns a context with default options.
   */
  public static ClassFile of();

  /**
   * Returns a context with options altered from the default.
   * @param options the desired processing options
   */
  public static ClassFile of(Option... options);

  /**
   * Returns a context with altered options from this context.
   * @param options the desired processing options
   */
  public ClassFile withOptions(Option... options);

  /**
   * Parses a `class` file into a `ClassModel`.
   * @param bytes the bytes of the `class` file
   * @return the class model
   * @throws IllegalArgumentException if the `class` file is malformed or of a version `not supported` by the current runtime
   */
  public ClassModel parse(byte[] bytes);

  /**
   * Parses a `class` into a `ClassModel`.
   * @param path the path to the `class` file
   * @return the class model
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if the `class` file is malformed or of a version `not supported` by the current runtime
   */
  public ClassModel parse(Path path);

  /**
   * Builds a `class` file into a byte array.
   * @param thisClass the name of the class to build
   * @param handler a handler that receives a `ClassBuilder`
   * @return the `class` file bytes
   * @throws IllegalArgumentException if `thisClass` represents a primitive type or building encounters a failure
   */
  public byte[] build(ClassDesc thisClass, Consumer<? super ClassBuilder> handler);

  /**
   * Builds a `class` file into a byte array using the provided constant pool builder.
   * @param thisClassEntry the name of the class to build
   * @param constantPool the constant pool builder
   * @param handler a handler that receives a `ClassBuilder`
   * @return the `class` file bytes
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] build(ClassEntry thisClassEntry, ConstantPoolBuilder constantPool, Consumer<? super ClassBuilder> handler);

  /**
   * Builds a `class` file into a file in a file system.
   * @param path the path to the file to write
   * @param thisClass the name of the class to build
   * @param handler a handler that receives a `ClassBuilder`
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if building encounters a failure
   */
  public void buildTo(Path path, ClassDesc thisClass, Consumer<ClassBuilder> handler);

  /**
   * Builds a `class` file into a file in a file system using the provided constant pool builder.
   * @param path the path to the file to write
   * @param thisClassEntry the name of the class to build
   * @param constantPool the constant pool builder
   * @param handler a handler that receives a `ClassBuilder`
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if building encounters a failure
   */
  public void buildTo(Path path, ClassEntry thisClassEntry, ConstantPoolBuilder constantPool, Consumer<? super ClassBuilder> handler);

  /**
   * Builds a module descriptor into a byte array.
   * @param moduleAttribute the `Module` attribute
   * @return the `class` file bytes
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] buildModule(ModuleAttribute moduleAttribute);

  /**
   * Builds a module descriptor into a byte array.
   * @param moduleAttribute the `Module` attribute
   * @param handler a handler that receives a `ClassBuilder`
   * @return the `class` file bytes
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] buildModule(ModuleAttribute moduleAttribute, Consumer<? super ClassBuilder> handler);

  /**
   * Builds a module descriptor into a file in a file system.
   * @param path the file to write
   * @param moduleAttribute the `Module` attribute
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if building encounters a failure
   */
  public void buildModuleTo(Path path, ModuleAttribute moduleAttribute);

  /**
   * Builds a module descriptor into a file in a file system.
   * @param path the file to write
   * @param moduleAttribute the `Module` attribute
   * @param handler a handler that receives a `ClassBuilder`
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if building encounters a failure
   */
  public void buildModuleTo(Path path, ModuleAttribute moduleAttribute, Consumer<? super ClassBuilder> handler);

  /**
   * Transform one `class` file into a new `class` file according to a `ClassTransform`.
   * @param model the class model to transform
   * @param transform the transform
   * @return the bytes of the new class
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] transformClass(ClassModel model, ClassTransform transform);

  /**
   * Transform one `class` file into a new `class` file according to a `ClassTransform`.
   * @param model the class model to transform
   * @param newClassName new class name
   * @param transform the transform
   * @return the bytes of the new class
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] transformClass(ClassModel model, ClassDesc newClassName, ClassTransform transform);

  /**
   * Transform one `class` file into a new `class` file according to a `ClassTransform`.
   * @param model the class model to transform
   * @param newClassName new class name
   * @param transform the transform
   * @return the bytes of the new class
   * @throws IllegalArgumentException if building encounters a failure
   */
  public byte[] transformClass(ClassModel model, ClassEntry newClassName, ClassTransform transform);

  /**
   * Verify a `class` file.
   * @param model the class model to verify
   * @return a list of verification errors, or an empty list if no error is found
   */
  public List<VerifyError> verify(ClassModel model);

  /**
   * Verify a `class` file.
   * @param bytes the `class` file bytes to verify
   * @return a list of verification errors, or an empty list if no error is found
   */
  public List<VerifyError> verify(byte[] bytes);

  /**
   * Verify a `class` file.
   * @param path the `class` file path to verify
   * @return a list of verification errors, or an empty list if no error is found
   * @throws IOException if an I/O error occurs
   */
  public List<VerifyError> verify(Path path);

  /**
   * The magic number identifying the `class` file format, {@value "0x%04x" #MAGIC_NUMBER}.
   */
  public static final int MAGIC_NUMBER;

  /**
   * The bit mask of `AccessFlag#PUBLIC` access and property modifier.
   */
  public static final int ACC_PUBLIC;

  /**
   * The bit mask of `AccessFlag#PROTECTED` access and property modifier.
   */
  public static final int ACC_PROTECTED;

  /**
   * The bit mask of `AccessFlag#PRIVATE` access and property modifier.
   */
  public static final int ACC_PRIVATE;

  /**
   * The bit mask of `AccessFlag#INTERFACE` access and property modifier.
   */
  public static final int ACC_INTERFACE;

  /**
   * The bit mask of `AccessFlag#ENUM` access and property modifier.
   */
  public static final int ACC_ENUM;

  /**
   * The bit mask of `AccessFlag#ANNOTATION` access and property modifier.
   */
  public static final int ACC_ANNOTATION;

  /**
   * The bit mask of `AccessFlag#SUPER` access and property modifier.
   */
  public static final int ACC_SUPER;

  /**
   * The bit mask of `AccessFlag#ABSTRACT` access and property modifier.
   */
  public static final int ACC_ABSTRACT;

  /**
   * The bit mask of `AccessFlag#VOLATILE` access and property modifier.
   */
  public static final int ACC_VOLATILE;

  /**
   * The bit mask of `AccessFlag#TRANSIENT` access and property modifier.
   */
  public static final int ACC_TRANSIENT;

  /**
   * The bit mask of `AccessFlag#SYNTHETIC` access and property modifier.
   */
  public static final int ACC_SYNTHETIC;

  /**
   * The bit mask of `AccessFlag#STATIC` access and property modifier.
   */
  public static final int ACC_STATIC;

  /**
   * The bit mask of `AccessFlag#FINAL` access and property modifier.
   */
  public static final int ACC_FINAL;

  /**
   * The bit mask of `AccessFlag#SYNCHRONIZED` access and property modifier.
   */
  public static final int ACC_SYNCHRONIZED;

  /**
   * The bit mask of `AccessFlag#BRIDGE` access and property modifier.
   */
  public static final int ACC_BRIDGE;

  /**
   * The bit mask of `AccessFlag#VARARGS` access and property modifier.
   */
  public static final int ACC_VARARGS;

  /**
   * The bit mask of `AccessFlag#NATIVE` access and property modifier.
   */
  public static final int ACC_NATIVE;

  /**
   * The bit mask of `AccessFlag#STRICT` access and property modifier.
   */
  public static final int ACC_STRICT;

  /**
   * The bit mask of `AccessFlag#MODULE` access and property modifier.
   */
  public static final int ACC_MODULE;

  /**
   * The bit mask of `AccessFlag#OPEN` access and property modifier.
   */
  public static final int ACC_OPEN;

  /**
   * The bit mask of `AccessFlag#MANDATED` access and property modifier.
   */
  public static final int ACC_MANDATED;

  /**
   * The bit mask of `AccessFlag#TRANSITIVE` access and property modifier.
   */
  public static final int ACC_TRANSITIVE;

  /**
   * The bit mask of `AccessFlag#STATIC_PHASE` access and property modifier.
   */
  public static final int ACC_STATIC_PHASE;

  /**
   * The class major version of the initial version of Java, {@value}.
   */
  public static final int JAVA_1_VERSION;

  /**
   * The class major version introduced by Java 2 SE 1.2, {@value}.
   */
  public static final int JAVA_2_VERSION;

  /**
   * The class major version introduced by Java 2 SE 1.3, {@value}.
   */
  public static final int JAVA_3_VERSION;

  /**
   * The class major version introduced by Java 2 SE 1.4, {@value}.
   */
  public static final int JAVA_4_VERSION;

  /**
   * The class major version introduced by Java 2 SE 5.0, {@value}.
   */
  public static final int JAVA_5_VERSION;

  /**
   * The class major version introduced by Java SE 6, {@value}.
   */
  public static final int JAVA_6_VERSION;

  /**
   * The class major version introduced by Java SE 7, {@value}.
   */
  public static final int JAVA_7_VERSION;

  /**
   * The class major version introduced by Java SE 8, {@value}.
   */
  public static final int JAVA_8_VERSION;

  /**
   * The class major version introduced by Java SE 9, {@value}.
   */
  public static final int JAVA_9_VERSION;

  /**
   * The class major version introduced by Java SE 10, {@value}.
   */
  public static final int JAVA_10_VERSION;

  /**
   * The class major version introduced by Java SE 11, {@value}.
   */
  public static final int JAVA_11_VERSION;

  /**
   * The class major version introduced by Java SE 12, {@value}.
   */
  public static final int JAVA_12_VERSION;

  /**
   * The class major version introduced by Java SE 13, {@value}.
   */
  public static final int JAVA_13_VERSION;

  /**
   * The class major version introduced by Java SE 14, {@value}.
   */
  public static final int JAVA_14_VERSION;

  /**
   * The class major version introduced by Java SE 15, {@value}.
   */
  public static final int JAVA_15_VERSION;

  /**
   * The class major version introduced by Java SE 16, {@value}.
   */
  public static final int JAVA_16_VERSION;

  /**
   * The class major version introduced by Java SE 17, {@value}.
   */
  public static final int JAVA_17_VERSION;

  /**
   * The class major version introduced by Java SE 18, {@value}.
   */
  public static final int JAVA_18_VERSION;

  /**
   * The class major version introduced by Java SE 19, {@value}.
   */
  public static final int JAVA_19_VERSION;

  /**
   * The class major version introduced by Java SE 20, {@value}.
   */
  public static final int JAVA_20_VERSION;

  /**
   * The class major version introduced by Java SE 21, {@value}.
   */
  public static final int JAVA_21_VERSION;

  /**
   * The class major version introduced by Java SE 22, {@value}.
   */
  public static final int JAVA_22_VERSION;

  /**
   * The class major version introduced by Java SE 23, {@value}.
   */
  public static final int JAVA_23_VERSION;

  /**
   * The class major version introduced by Java SE 24, {@value}.
   */
  public static final int JAVA_24_VERSION;

  /**
   * The class major version introduced by Java SE 25, {@value}.
   */
  public static final int JAVA_25_VERSION;

  /**
   * The class major version introduced by Java SE 26, {@value}.
   */
  public static final int JAVA_26_VERSION;

  /**
   * The class major version introduced by Java SE 27, {@value}.
   */
  public static final int JAVA_27_VERSION;

  /**
   * A minor version number {@value} indicating a class uses preview features of a Java SE release since 12, for major versions {@value #JAVA_12_VERSION} and above.
   */
  public static final int PREVIEW_MINOR_VERSION;

  /**
   * Returns the latest class major version supported by the current runtime.
   */
  public static int latestMajorVersion();

  /**
   * Returns the latest class minor version supported by the current runtime.
   */
  public static int latestMinorVersion();
}
