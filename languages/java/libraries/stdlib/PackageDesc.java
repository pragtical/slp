import java.lang.constant.PackageDesc;

/**
 * A nominal descriptor for a `Package` constant.
 */
public interface PackageDesc {

  /**
   * Returns a `PackageDesc` for a package, given the name of the package, such as `"java.lang"`.
   * @param name the fully qualified (dot-separated) package name
   * @return a `PackageDesc` describing the desired package
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the name string is not in the correct format
   */
  public static PackageDesc of(String name);

  /**
   * Returns a `PackageDesc` for a package, given the name of the package in internal form, such as `"java/lang"`.
   * @param name the fully qualified package name, in internal (slash-separated) form
   * @return a `PackageDesc` describing the desired package
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the name string is not in the correct format
   */
  public static PackageDesc ofInternalName(String name);

  /**
   * Returns the fully qualified (slash-separated) package name in internal form of this `PackageDesc`.
   * @return the package name in internal form, or the empty string for the unnamed package
   */
  public String internalName();

  /**
   * Returns the fully qualified (dot-separated) package name of this `PackageDesc`.
   * @return the package name, or the empty string for the unnamed package
   */
  public String name();

  /**
   * Compare the specified object with this descriptor for equality.
   * @param o the other object
   * @return whether this descriptor is equal to the other object
   */
  public boolean equals(Object o);
}
