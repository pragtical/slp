import java.lang.classfile.constantpool.PoolEntry;

/**
 * Models an entry in the constant pool of a `class` file.
 */
public interface PoolEntry {

  /**
   * The `tag` for `CONSTANT_Class` constant kind.
   */
  public static final int TAG_CLASS;

  /**
   * The `tag` for `CONSTANT_Double` constant kind.
   */
  public static final int TAG_DOUBLE;

  /**
   * The `tag` for `CONSTANT_Dynamic` constant kind.
   */
  public static final int TAG_DYNAMIC;

  /**
   * The `tag` for `CONSTANT_Fieldref` constant kind.
   */
  public static final int TAG_FIELDREF;

  /**
   * The `tag` for `CONSTANT_Float` constant kind.
   */
  public static final int TAG_FLOAT;

  /**
   * The `tag` for `CONSTANT_Integer` constant kind.
   */
  public static final int TAG_INTEGER;

  /**
   * The `tag` for `CONSTANT_InterfaceMethodref` constant kind.
   */
  public static final int TAG_INTERFACE_METHODREF;

  /**
   * The `tag` for `CONSTANT_InvokeDynamic` constant kind.
   */
  public static final int TAG_INVOKE_DYNAMIC;

  /**
   * The `tag` for `CONSTANT_Long` constant kind.
   */
  public static final int TAG_LONG;

  /**
   * The `tag` for `CONSTANT_MethodHandle` constant kind.
   */
  public static final int TAG_METHOD_HANDLE;

  /**
   * The `tag` for `CONSTANT_Methodref` constant kind.
   */
  public static final int TAG_METHODREF;

  /**
   * The `tag` for `CONSTANT_MethodType` constant kind.
   */
  public static final int TAG_METHOD_TYPE;

  /**
   * The `tag` for `CONSTANT_Module` constant kind.
   */
  public static final int TAG_MODULE;

  /**
   * The `tag` for `CONSTANT_NameAndType` constant kind.
   */
  public static final int TAG_NAME_AND_TYPE;

  /**
   * The `tag` for `CONSTANT_Package` constant kind.
   */
  public static final int TAG_PACKAGE;

  /**
   * The `tag` for `CONSTANT_String` constant kind.
   */
  public static final int TAG_STRING;

  /**
   * The `tag` for `CONSTANT_Utf8` constant kind.
   */
  public static final int TAG_UTF8;

  /**
   * Returns the constant pool this entry is from.
   */
  public ConstantPool constantPool();

  /**
   * Returns the constant pool tag that describes the type of this entry.
   */
  public int tag();

  /**
   * Returns the index within the constant pool corresponding to this entry.
   */
  public int index();

  /**
   * Returns the number of constant pool slots this entry consumes.
   */
  public int width();
}
