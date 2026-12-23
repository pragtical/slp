import java.util.zip.ZipFile;

/**
 * This class is used to read entries from a ZIP file.
 */
public class ZipFile extends ZipConstants, Closeable {

  /**
   * Mode flag to open a ZIP file for reading.
   */
  public static final int OPEN_READ;

  /**
   * Mode flag to open a ZIP file and mark it for deletion.
   */
  public static final int OPEN_DELETE;

  /**
   * Opens a ZIP file for reading.
   * @param name the name of the ZIP file
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public ZipFile(String name);

  /**
   * Opens a new `ZipFile` to read from the specified `File` object in the specified mode.
   * @param file the ZIP file to be opened for reading
   * @param mode the mode in which the file is to be opened
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws IllegalArgumentException if the `mode` argument is invalid
   */
  public ZipFile(File file, int mode);

  /**
   * Opens a ZIP file for reading given the specified File object.
   * @param file the ZIP file to be opened for reading
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public ZipFile(File file);

  /**
   * Opens a new `ZipFile` to read from the specified `File` object in the specified mode.
   * @param file the ZIP file to be opened for reading
   * @param mode the mode in which the file is to be opened
   * @param charset the `charset` to be used to decode the ZIP entry name and comment that are not encoded by using UTF-8 encoding (indicated by entry's general purpose flag).
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws IllegalArgumentException if the `mode` argument is invalid
   */
  public ZipFile(File file, int mode, Charset charset);

  /**
   * Opens a ZIP file for reading.
   * @param name the name of the ZIP file
   * @param charset the `charset` to be used to decode the ZIP entry name and comment that are not encoded by using UTF-8 encoding (indicated by entry's general purpose flag).
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public ZipFile(String name, Charset charset);

  /**
   * Opens a ZIP file for reading given the specified File object.
   * @param file the ZIP file to be opened for reading
   * @param charset The `charset` to be used to decode the ZIP entry name and comment (ignored if the language encoding bit of the ZIP entry's general purpose bit flag is set).
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public ZipFile(File file, Charset charset);

  /**
   * Returns the ZIP file comment.
   * @return the comment string for the ZIP file, or null if none
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public String getComment();

  /**
   * Returns the ZIP file entry for the specified name, or null if not found.
   * @param name the name of the entry
   * @return the ZIP file entry, or null if not found
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public ZipEntry getEntry(String name);

  /**
   * Returns an input stream for reading the contents of the specified ZIP file entry.
   * @param entry the ZIP file entry
   * @return the input stream for reading the contents of the specified ZIP file entry or null if the ZIP file entry does not exist within the ZIP file.
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public InputStream getInputStream(ZipEntry entry);

  /**
   * Returns the path name of the ZIP file.
   */
  public String getName();

  /**
   * Returns a string identifying this `ZipFile`, for debugging.
   */
  public String toString();

  /**
   * Returns an enumeration of the ZIP file entries.
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public Enumeration<? extends ZipEntry> entries();

  /**
   * Returns an ordered `Stream` over the ZIP file entries.
   * @return an ordered `Stream` of entries in this ZIP file
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public Stream<? extends ZipEntry> stream();

  /**
   * Returns the number of entries in the ZIP file.
   * @return the number of entries in the ZIP file
   * @throws IllegalStateException if the ZIP file has been closed
   */
  public int size();

  /**
   * Closes the ZIP file.
   * @throws IOException if an I/O error has occurred
   */
  public void close();
}
