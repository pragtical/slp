import java.util.stream.BaseStream;

/**
 * Base interface for streams, which are sequences of elements supporting sequential and parallel aggregate operations.
 */
public interface BaseStream extends AutoCloseable {

  /**
   * Returns an iterator for the elements of this stream.
   * @return the element iterator for this stream
   */
  public Iterator<T> iterator();

  /**
   * Returns a spliterator for the elements of this stream.
   * @return the element spliterator for this stream
   */
  public Spliterator<T> spliterator();

  /**
   * Returns whether this stream, if a terminal operation were to be executed, would execute in parallel.
   * @return `true` if this stream would execute in parallel if executed
   */
  public boolean isParallel();

  /**
   * Returns an equivalent stream that is sequential.
   * @return a sequential stream
   */
  public S sequential();

  /**
   * Returns an equivalent stream that is parallel.
   * @return a parallel stream
   */
  public S parallel();

  /**
   * Returns an equivalent stream that is unordered.
   * @return an unordered stream
   */
  public S unordered();

  /**
   * Returns an equivalent stream with an additional close handler.
   * @param closeHandler A task to execute when the stream is closed
   * @return a stream with a handler that is run if the stream is closed
   */
  public S onClose(Runnable closeHandler);

  /**
   * Closes this stream, causing all close handlers for this stream pipeline to be called.
   */
  public void close();
}
