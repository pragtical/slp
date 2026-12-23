import java.lang.reflect.InvocationHandler;

/**
 * `InvocationHandler` is the interface implemented by the invocation handler of a proxy instance.
 */
public interface InvocationHandler {

  /**
   * Processes a method invocation on a proxy instance and returns the result.
   * @param proxy the proxy instance that the method was invoked on
   * @param method the `Method` instance corresponding to the method invoked on the proxy instance; the declaring class of the `Method` object may be a proxy interface, one of their superinterfaces, or the `Object` class
   */
  public Object invoke(Object proxy, Method method, Object[] args);

  /**
   * Invokes the specified default method on the given `proxy` instance with the given parameters.
   * @param proxy the `Proxy` instance on which the default method to be invoked
   * @param method the `Method` instance corresponding to a default method declared in a proxy interface of the proxy class or inherited from its superinterface directly or indirectly
   * @param args the parameters used for the method invocation; can be `null` if the number of formal parameters required by the method is zero.
   * @return the value returned from the method invocation
   * @throws IllegalAccessException if the declaring class of the specified default method is inaccessible to the caller class
   * @throws NullPointerException if `proxy` or `method` is `null`
   * @throws Throwable anything thrown by the default method
   */
  public static Object invokeDefault(Object proxy, Method method, Object... args);
}
