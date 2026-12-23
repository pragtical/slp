import java.lang.reflect.Proxy;

/**
 * `Proxy` provides static methods for creating objects that act like instances of interfaces but allow for customized method invocation.
 */
public class Proxy extends Serializable {

  /**
   * Returns the `java.lang.Class` object for a proxy class given a class loader and an array of interfaces.
   * @param loader the class loader to define the proxy class
   * @param interfaces the list of interfaces for the proxy class to implement
   * @return a proxy class that is defined in the specified class loader and that implements the specified interfaces
   * @throws IllegalArgumentException if any of the restrictions on the parameters are violated
   * @throws NullPointerException if the `interfaces` array argument or any of its elements are `null`
   */
  public static Class<?> getProxyClass(ClassLoader loader, Class<?>... interfaces);

  /**
   * Returns a proxy instance for the specified interfaces that dispatches method invocations to the specified invocation handler.
   * @param loader the class loader to define the proxy class, may be `null` to represent the bootstrap class loader
   * @param interfaces the list of interfaces for the proxy class to implement
   * @param h the invocation handler to dispatch method invocations to
   * @return a proxy instance with the specified invocation handler of a proxy class that is defined by the specified class loader and that implements the specified interfaces
   * @throws IllegalArgumentException if any of the restrictions on the parameters are violated
   * @throws NullPointerException if the `interfaces` array argument or any of its elements are `null`, or if the invocation handler, `h`, is `null`
   */
  public static Object newProxyInstance(ClassLoader loader, Class<?>[] interfaces, InvocationHandler h);

  /**
   * Returns true if the given class is a proxy class.
   * @param cl the class to test
   * @return `true` if the class is a proxy class and `false` otherwise
   * @throws NullPointerException if `cl` is `null`
   */
  public static boolean isProxyClass(Class<?> cl);

  /**
   * Returns the invocation handler for the specified proxy instance.
   * @param proxy the proxy instance to return the invocation handler for
   * @return the invocation handler for the proxy instance
   * @throws IllegalArgumentException if the argument is not a proxy instance
   * @throws NullPointerException if `proxy` is `null`
   */
  public static InvocationHandler getInvocationHandler(Object proxy);
}

/**
 * This class represents a proxy setting, typically a type (http, socks) and a socket address.
 */
public class Proxy {

  /**
   * A proxy setting that represents a `DIRECT` connection, basically telling the protocol handler not to use any proxying.
   */
  public static final Proxy NO_PROXY;

  /**
   * Creates an entry representing a PROXY connection.
   * @param type the `Type` of the proxy
   * @param sa the `SocketAddress` for that proxy
   * @throws IllegalArgumentException when the type and the address are incompatible
   */
  public Proxy(Type type, SocketAddress sa);

  /**
   * Returns the proxy type.
   * @return a Type representing the proxy type
   */
  public Type type();

  /**
   * Returns the socket address of the proxy, or `null` if it's a direct connection.
   * @return a `SocketAddress` representing the socket end point of the proxy
   */
  public SocketAddress address();

  /**
   * Constructs a string representation of this Proxy.
   * @return a string representation of this object.
   */
  public String toString();

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code value for this Proxy.
   */
  public int hashCode();
}
