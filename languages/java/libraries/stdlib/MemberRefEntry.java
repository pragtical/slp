import java.lang.classfile.constantpool.MemberRefEntry;

/**
 * Superinterface modeling symbolic references to a member of a class or interface in the constant pool of a `class` file, which include references to `fields`, `class methods`, and `interface methods`.
 */
public interface MemberRefEntry extends PoolEntry {

  /**
   * Returns the class or interface which this member belongs to.
   */
  public ClassEntry owner();

  /**
   * Returns the name and descriptor string of the member.
   */
  public NameAndTypeEntry nameAndType();

  /**
   * Returns the name of the member.
   */
  public Utf8Entry name();

  /**
   * Returns the descriptor string of the member.
   */
  public Utf8Entry type();
}
