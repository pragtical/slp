import java.net.SocketImplFactory;

/**
 * This interface defines a factory for socket implementations.
 */
public interface SocketImplFactory {

  /**
   * Creates a new `SocketImpl` instance.
   * @return a new instance of `SocketImpl`.
   */
  public SocketImpl createSocketImpl();
}
