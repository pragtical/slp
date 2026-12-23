import java.net.StandardProtocolFamily;

/**
 * Defines the standard families of communication protocols.
 */
public class StandardProtocolFamily extends ProtocolFamily {

  /**
   * Return the StandardProtocolFamily constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static StandardProtocolFamily[] values();

  /**
   * Look up a StandardProtocolFamily constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static StandardProtocolFamily valueOf(String name);

  /**
   * Internet Protocol Version 4 (IPv4)
   */
  public static final StandardProtocolFamily INET;

  /**
   * Internet Protocol Version 6 (IPv6)
   */
  public static final StandardProtocolFamily INET6;

  /**
   * Unix domain (Local) interprocess communication.
   */
  public static final StandardProtocolFamily UNIX;
}
