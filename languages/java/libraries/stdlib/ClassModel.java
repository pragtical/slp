import java.lang.classfile.ClassModel;

/**
 * Models a `class` file.
 */
public interface ClassModel extends CompoundElement, AttributedElement {

  /**
   * Returns the constant pool for this class.
   */
  public ConstantPool constantPool();

  /**
   * Returns the access flags.
   */
  public AccessFlags flags();

  /**
   * Returns the constant pool entry describing the name of this class.
   */
  public ClassEntry thisClass();

  /**
   * Returns the major version of this class.
   */
  public int majorVersion();

  /**
   * Returns the minor version of this class.
   */
  public int minorVersion();

  /**
   * Returns the fields of this class.
   */
  public List<FieldModel> fields();

  /**
   * Returns the methods of this class.
   */
  public List<MethodModel> methods();

  /**
   * Returns the superclass of this class, if there is one.
   */
  public Optional<ClassEntry> superclass();

  /**
   * Returns the interfaces implemented by this class.
   */
  public List<ClassEntry> interfaces();

  /**
   * Returns whether this `class` file is a module descriptor.
   */
  public boolean isModuleInfo();
}
