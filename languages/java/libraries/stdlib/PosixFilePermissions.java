import java.nio.file.attribute.PosixFilePermissions;

/**
 * This class consists exclusively of static methods that operate on sets of `PosixFilePermission` objects.
 */
public class PosixFilePermissions {

  /**
   * Returns the `String` representation of a set of permissions.
   * @param perms the set of permissions
   * @return the string representation of the permission set
   */
  public static String toString(Set<PosixFilePermission> perms);

  /**
   * Returns the set of permissions corresponding to a given `String` representation.
   * @param perms string representing a set of permissions
   * @return the resulting set of permissions
   * @throws IllegalArgumentException if the string cannot be converted to a set of permissions
   */
  public static Set<PosixFilePermission> fromString(String perms);

  /**
   * Creates a `FileAttribute`, encapsulating a copy of the given file permissions, suitable for passing to the `createFile` or `createDirectory` methods.
   * @param perms the set of permissions
   * @return an attribute encapsulating the given file permissions with `name` `"posix:permissions"`
   * @throws ClassCastException if the set contains elements that are not of type `PosixFilePermission`
   */
  public static FileAttribute<Set<PosixFilePermission>> asFileAttribute(Set<PosixFilePermission> perms);
}
