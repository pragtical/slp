import java.net.Authenticator;

/**
 * The class Authenticator represents an object that knows how to obtain authentication for a network connection.
 */
public class Authenticator {

  /**
   * Sets the authenticator that will be used by the networking code when a proxy or an HTTP server asks for authentication.
   * @param a The authenticator to be set. If a is `null` then any previously set authenticator is removed.
   */
  public static void setDefault(Authenticator a);

  /**
   * Gets the default authenticator.
   * @return The default authenticator, if set, `null` otherwise.
   */
  public static Authenticator getDefault();

  /**
   * Ask the authenticator that has been registered with the system for a password.
   * @param addr The InetAddress of the site requesting authorization, or null if not known.
   * @param port the port for the requested connection
   * @param protocol The protocol that's requesting the connection (`java.net.Authenticator#getRequestingProtocol()`)
   * @param prompt A prompt string for the user
   * @param scheme The authentication scheme
   * @return The username/password, or null if one can't be gotten.
   */
  public static PasswordAuthentication requestPasswordAuthentication(InetAddress addr, int port, String protocol, String prompt, String scheme);

  /**
   * Ask the authenticator that has been registered with the system for a password.
   * @param host The hostname of the site requesting authentication.
   * @param addr The InetAddress of the site requesting authentication, or null if not known.
   * @param port the port for the requested connection.
   * @param protocol The protocol that's requesting the connection (`java.net.Authenticator#getRequestingProtocol()`)
   * @param prompt A prompt string for the user which identifies the authentication realm.
   * @param scheme The authentication scheme
   * @return The username/password, or null if one can't be gotten.
   */
  public static PasswordAuthentication requestPasswordAuthentication(String host, InetAddress addr, int port, String protocol, String prompt, String scheme);

  /**
   * Ask the authenticator that has been registered with the system for a password.
   * @param host The hostname of the site requesting authentication.
   * @param addr The InetAddress of the site requesting authorization, or null if not known.
   * @param port the port for the requested connection
   * @param protocol The protocol that's requesting the connection (`java.net.Authenticator#getRequestingProtocol()`)
   * @param prompt A prompt string for the user
   * @param scheme The authentication scheme
   * @param url The requesting URL that caused the authentication
   * @param reqType The type (server or proxy) of the entity requesting authentication.
   * @return The username/password, or null if one can't be gotten.
   */
  public static PasswordAuthentication requestPasswordAuthentication(String host, InetAddress addr, int port, String protocol, String prompt, String scheme, URL url, RequestorType reqType);

  /**
   * Ask the given `authenticator` for a password.
   * @param authenticator the authenticator, or `null`.
   * @param host The hostname of the site requesting authentication.
   * @param addr The InetAddress of the site requesting authorization, or null if not known.
   * @param port the port for the requested connection
   * @param protocol The protocol that's requesting the connection (`java.net.Authenticator#getRequestingProtocol()`)
   * @param prompt A prompt string for the user
   * @param scheme The authentication scheme
   * @param url The requesting URL that caused the authentication
   * @param reqType The type (server or proxy) of the entity requesting authentication.
   * @return The username/password, or `null` if one can't be gotten.
   */
  public static PasswordAuthentication requestPasswordAuthentication(Authenticator authenticator, String host, InetAddress addr, int port, String protocol, String prompt, String scheme, URL url, RequestorType reqType);

  /**
   * Ask this authenticator for a password.
   * @param host The hostname of the site requesting authentication.
   * @param addr The InetAddress of the site requesting authorization, or null if not known.
   * @param port the port for the requested connection
   * @param protocol The protocol that's requesting the connection (`java.net.Authenticator#getRequestingProtocol()`)
   * @param prompt A prompt string for the user
   * @param scheme The authentication scheme
   * @param url The requesting URL that caused the authentication
   * @param reqType The type (server or proxy) of the entity requesting authentication.
   * @return The username/password, or null if one can't be gotten
   */
  public PasswordAuthentication requestPasswordAuthenticationInstance(String host, InetAddress addr, int port, String protocol, String prompt, String scheme, URL url, RequestorType reqType);
}
