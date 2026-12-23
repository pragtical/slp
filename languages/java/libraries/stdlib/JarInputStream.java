import java.util.jar.JarInputStream;

/**
 * The `JarInputStream` class, which extends `ZipInputStream`, is used to read the contents of a JAR file from an input stream.
 */
public class JarInputStream extends ZipInputStream {

  /**
   * Creates a new `JarInputStream` and reads the optional manifest.
   * @param in the actual input stream
   * @throws IOException if an I/O error has occurred
   */
  public JarInputStream(InputStream in);

  /**
   * Creates a new `JarInputStream` and reads the optional manifest.
   * @param in the actual input stream
   * @param verify whether or not to verify the JarInputStream if it is signed.
   * @throws IOException if an I/O error has occurred
   */
  public JarInputStream(InputStream in, boolean verify);

  /**
   * Returns the `Manifest` for this JAR file when it is the first entry in the stream (or the second entry if the first entry in the stream is `META-INF/` and the second entry is `META-INF/MANIFEST.MF`), or `null` otherwise.
   * @return the `Manifest` for this JAR file, or `null` otherwise.
   */
  public Manifest getManifest();

  /**
   * Reads the next ZIP file entry and positions the stream at the beginning of the entry data.
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws SecurityException if any of the jar file entries are incorrectly signed.
   */
  public ZipEntry getNextEntry();

  /**
   * Reads the next JAR file entry and positions the stream at the beginning of the entry data.
   * @return the next JAR file entry, or null if there are no more entries
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws SecurityException if any of the jar file entries are incorrectly signed.
   */
  public JarEntry getNextJarEntry();

  /**
   * Reads from the current JAR entry into an array of bytes, returning the number of inflated bytes.
   * @param b the buffer into which the data is read
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes to read
   * @return the actual number of bytes read, or -1 if the end of the entry is reached
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws SecurityException if any of the jar file entries are incorrectly signed.
   */
  public int read(byte[] b, int off, int len);
}
