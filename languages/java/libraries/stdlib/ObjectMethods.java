import java.lang.runtime.ObjectMethods;

/**
 * Bootstrap methods for state-driven implementations of core methods, including `Object#equals(Object)`, `Object#hashCode()`, and `Object#toString()`.
 */
public class ObjectMethods {

  /**
   * Bootstrap method to generate the `Object#equals(Object)`, `Object#hashCode()`, and `Object#toString()` methods, based on a description of the component names and accessor methods, for either `invokedynamic` call sites or dynamic constant pool entries.
   * @param lookup the full-privilege lookup context of the caller
   * @param methodName the name of the method to generate, which must be one of `"equals"`, `"hashCode"`, or `"toString"`
   * @param recordClass the record class hosting the record components
   * @param names the list of component names, joined into a string separated by ";", or the empty string if there are no components. This parameter is ignored if the `methodName` parameter is `"equals"` or `"hashCode"`
   * @param getters method handles for the accessor methods for the components
   * @return a call site if invoked by indy, or a method handle if invoked by a condy
   * @throws IllegalArgumentException if the bootstrap arguments are invalid or inconsistent
   * @throws Throwable if any exception is thrown during call site construction
   */
  public static Object bootstrap(MethodHandles.Lookup lookup, String methodName, TypeDescriptor type, Class<?> recordClass, String names, MethodHandle... getters);
}
