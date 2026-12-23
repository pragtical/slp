import java.lang.classfile.constantpool.PackageEntry;

/**
 * Models a `CONSTANT_Package_info`, representing a package, in the constant pool of a `class` file.
 */
public interface PackageEntry extends PoolEntry {

  /**
   * {@return the `internal form` of the `package` name}
   */
  public Utf8Entry name();

  /**
   * Returns a symbolic descriptor for the `package name`.
   */
  public PackageDesc asSymbol();

  /**
   * Returns whether this entry describes the given package.
   * @param desc the package descriptor
   */
  public boolean matches(PackageDesc desc);
}
