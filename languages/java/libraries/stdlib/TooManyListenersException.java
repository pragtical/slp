import java.util.TooManyListenersException;

/**
 * The `TooManyListenersException ` Exception is used as part of the Java Event model to annotate and implement a unicast special case of a multicast Event Source.
 */
public class TooManyListenersException extends Exception {

  /**
   * Constructs a TooManyListenersException with no detail message.
   */
  public TooManyListenersException();

  /**
   * Constructs a TooManyListenersException with the specified detail message.
   * @param s the detail message
   */
  public TooManyListenersException(String s);
}
