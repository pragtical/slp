import java.nio.file.FileStore;

/**
 * Storage for files.
 */
public class FileStore {

  /**
   * Returns the name of this file store.
   * @return the name of this file store
   */
  public String name();

  /**
   * Returns the type of this file store.
   * @return a string representing the type of this file store
   */
  public String type();

  /**
   * Tells whether this file store is read-only.
   * @return `true` if, and only if, this file store is read-only
   */
  public boolean isReadOnly();

  /**
   * Returns the size, in bytes, of the file store.
   * @return the size of the file store, in bytes
   * @throws IOException if an I/O error occurs
   */
  public long getTotalSpace();

  /**
   * Returns the number of bytes available to this Java virtual machine on the file store.
   * @return the current number of usable bytes
   * @throws IOException if an I/O error occurs
   */
  public long getUsableSpace();

  /**
   * Returns the number of unallocated bytes in the file store.
   * @return the current number of unallocated bytes
   * @throws IOException if an I/O error occurs
   */
  public long getUnallocatedSpace();

  /**
   * Returns the number of bytes per block in this file store.
   * @return a positive value representing the block size of this file store, in bytes
   * @throws IOException if an I/O error occurs
   * @throws UnsupportedOperationException if the operation is not supported
   */
  public long getBlockSize();

  /**
   * Tells whether or not this file store supports the file attributes identified by the given file attribute view.
   * @param type the file attribute view type
   * @return `true` if, and only if, the file attribute view is supported
   */
  public boolean supportsFileAttributeView(Class<? extends FileAttributeView> type);

  /**
   * Tells whether or not this file store supports the file attributes identified by the given file attribute view.
   * @param name the `name` of file attribute view
   * @return `true` if, and only if, the file attribute view is supported
   */
  public boolean supportsFileAttributeView(String name);

  /**
   * Returns a `FileStoreAttributeView` of the given type.
   * @param type the `Class` object corresponding to the attribute view
   * @return a file store attribute view of the specified type or `null` if the attribute view is not available
   */
  public V getFileStoreAttributeView(Class<V> type);

  /**
   * Reads the value of a file store attribute.
   * @param attribute the attribute to read
   * @return the attribute value; `null` may be valid for some attributes
   * @throws UnsupportedOperationException if the attribute view is not available or it does not support reading the attribute
   * @throws IOException if an I/O error occurs
   */
  public Object getAttribute(String attribute);
}
