import java.nio.channels.Pipe;

/**
 * A pair of channels that implements a unidirectional pipe.
 */
public class Pipe {

  /**
   * Returns this pipe's source channel.
   * @return This pipe's source channel
   */
  public SourceChannel source();

  /**
   * Returns this pipe's sink channel.
   * @return This pipe's sink channel
   */
  public SinkChannel sink();

  /**
   * Opens a pipe.
   * @return A new pipe
   * @throws IOException If an I/O error occurs
   */
  public static Pipe open();
}
