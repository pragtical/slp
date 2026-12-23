import java.net.URLStreamHandlerFactory;

/**
 * This interface defines a factory for `URL` stream protocol handlers.
 */
public interface URLStreamHandlerFactory {

  /**
   * Creates a new `URLStreamHandler` instance with the specified protocol.
   * @param protocol the protocol ("`ftp`", "`http`", "`nntp`", etc.).
   * @return a `URLStreamHandler` for the specific protocol, or `null` if this factory cannot create a handler for the specific protocol
   */
  public URLStreamHandler createURLStreamHandler(String protocol);
}
