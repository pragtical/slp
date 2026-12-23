import java.net.UnixDomainSocketAddress;

/**
 * A Unix domain socket address.
 */
public class UnixDomainSocketAddress extends SocketAddress {

  /**
   * Creates a UnixDomainSocketAddress from the given path string.
   * @param pathname The path string, which can be empty
   * @return A UnixDomainSocketAddress
   * @throws InvalidPathException If the path cannot be converted to a Path
   * @throws NullPointerException if pathname is `null`
   */
  public static UnixDomainSocketAddress of(String pathname);

  /**
   * Creates a UnixDomainSocketAddress for the given path.
   * @param path The path to the socket, which can be empty
   * @return A UnixDomainSocketAddress
   * @throws IllegalArgumentException If the path is not associated with the default file system
   * @throws NullPointerException if path is `null`
   */
  public static UnixDomainSocketAddress of(Path path);

  /**
   * Returns this address's path.
   * @return this address's path
   */
  public Path getPath();

  /**
   * Returns the hash code of this `UnixDomainSocketAddress`
   */
  public int hashCode();

  /**
   * Compares this address with another object.
   * @return true if the path fields are equal
   */
  public boolean equals(Object o);

  /**
   * Returns a string representation of this `UnixDomainSocketAddress`.
   * @return this address's path which may be empty for an unnamed address
   */
  public String toString();
}
