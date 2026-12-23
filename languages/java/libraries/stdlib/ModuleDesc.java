import java.lang.constant.ModuleDesc;

/**
 * A nominal descriptor for a `Module` constant.
 */
public interface ModuleDesc {

  /**
   * Returns a `ModuleDesc` for a module, given the name of the module.
   * @param name the module name
   * @return a `ModuleDesc` describing the desired module
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the name string is not in the correct format
   */
  public static ModuleDesc of(String name);

  /**
   * Returns the module name of this `ModuleDesc`.
   * @return the module name
   */
  public String name();

  /**
   * Compare the specified object with this descriptor for equality.
   * @param o the other object
   * @return whether this descriptor is equal to the other object
   */
  public boolean equals(Object o);
}
