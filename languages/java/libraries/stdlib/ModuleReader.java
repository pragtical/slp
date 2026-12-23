import java.lang.module.ModuleReader;

/**
 * Provides access to the content of a module.
 */
public interface ModuleReader extends Closeable {

  /**
   * Finds a resource, returning a URI to the resource in the module.
   * @param name The name of the resource to open for reading
   * @return A URI to the resource; an empty `Optional` if the resource is not found or a URI cannot be constructed to locate the resource
   * @throws IOException If an I/O error occurs or the module reader is closed
   */
  public Optional<URI> find(String name);

  /**
   * Opens a resource, returning an input stream to read the resource in the module.
   * @param name The name of the resource to open for reading
   * @return An input stream to read the resource or an empty `Optional` if not found
   * @throws IOException If an I/O error occurs or the module reader is closed
   */
  public Optional<InputStream> open(String name);

  /**
   * Reads a resource, returning a byte buffer with the contents of the resource.
   * @param name The name of the resource to read
   * @return A byte buffer containing the contents of the resource or an empty `Optional` if not found
   * @throws IOException If an I/O error occurs or the module reader is closed
   * @throws OutOfMemoryError If the resource is larger than `Integer.MAX_VALUE`, the maximum capacity of a byte buffer
   */
  public Optional<ByteBuffer> read(String name);

  /**
   * Releases a byte buffer.
   * @param bb The byte buffer to release
   */
  public void release(ByteBuffer bb);

  /**
   * Lists the contents of the module, returning a stream of elements that are the names of all resources in the module.
   * @return A stream of elements that are the names of all resources in the module
   * @throws IOException If an I/O error occurs or the module reader is closed
   */
  public Stream<String> list();

  /**
   * Closes the module reader.
   */
  public void close();
}
