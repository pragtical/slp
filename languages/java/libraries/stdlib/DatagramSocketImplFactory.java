import java.net.DatagramSocketImplFactory;

/**
 * This interface defines a factory for datagram socket implementations.
 */
public interface DatagramSocketImplFactory {

  /**
   * Creates a new `DatagramSocketImpl` instance.
   * @return a new instance of `DatagramSocketImpl`.
   */
  public DatagramSocketImpl createDatagramSocketImpl();
}
