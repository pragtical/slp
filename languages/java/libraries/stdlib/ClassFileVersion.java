import java.lang.classfile.ClassFileVersion;

/**
 * Models the minor and major version numbers of a `class` file (JVMS 4.1).
 */
public interface ClassFileVersion extends ClassElement {

  /**
   * Returns the major version.
   */
  public int majorVersion();

  /**
   * Returns the minor version.
   */
  public int minorVersion();

  /**
   * Returns a `ClassFileVersion` element.
   * @param majorVersion the major version
   * @param minorVersion the minor version
   * @throws IllegalArgumentException if the major version or the minor version is not `u2`; the minor version may be `-1`
   */
  public static ClassFileVersion of(int majorVersion, int minorVersion);
}
