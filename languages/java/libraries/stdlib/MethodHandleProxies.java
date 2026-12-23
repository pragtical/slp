import java.lang.invoke.MethodHandleProxies;

/**
 * This class consists exclusively of static methods that help adapt method handles to other JVM types, such as interfaces.
 */
public class MethodHandleProxies {

  /**
   * Produces an instance of the given single-method interface which redirects its calls to the given method handle.
   * @param intfc a class object representing `T`
   * @param target the method handle to invoke from the wrapper
   * @return a correctly-typed wrapper for the given target
   * @throws NullPointerException if either argument is null
   * @throws IllegalArgumentException if the `intfc` is not a valid argument to this method
   * @throws WrongMethodTypeException if the target cannot be converted to the type required by the requested interface
   */
  public static T asInterfaceInstance(Class<T> intfc, MethodHandle target);

  /**
   * Determines if the given object was produced by a call to `asInterfaceInstance`.
   * @param x any reference
   * @return true if the reference is not null and points to an object produced by `asInterfaceInstance`
   */
  public static boolean isWrapperInstance(Object x);

  /**
   * Produces or recovers a target method handle which is behaviorally equivalent to the unique method of this wrapper instance.
   * @param x any reference
   * @return a method handle implementing the unique method
   * @throws IllegalArgumentException if the reference x is not to a wrapper instance
   */
  public static MethodHandle wrapperInstanceTarget(Object x);

  /**
   * Recovers the unique single-method interface type for which this wrapper instance was created.
   * @param x any reference
   * @return the single-method interface type for which the wrapper was created
   * @throws IllegalArgumentException if the reference x is not to a wrapper instance
   */
  public static Class<?> wrapperInstanceType(Object x);
}
