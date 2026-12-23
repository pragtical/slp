import java.lang.classfile.constantpool.NameAndTypeEntry;

/**
 * Models a `CONSTANT_NameAndType_info` structure, representing a field or method, in the constant pool of a `class` file.
 */
public interface NameAndTypeEntry extends PoolEntry {

  /**
   * Returns the field or method name.
   */
  public Utf8Entry name();

  /**
   * {@return the field or method `descriptor` string}
   */
  public Utf8Entry type();
}
