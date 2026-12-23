import java.util.jar.JarOutputStream;

/**
 * The `JarOutputStream` class is used to write the contents of a JAR file to any output stream.
 */
public class JarOutputStream extends ZipOutputStream {

  /**
   * Creates a new `JarOutputStream` with the specified `Manifest`.
   * @param out the actual output stream
   * @param man the optional `Manifest`
   * @throws IOException if an I/O error has occurred
   */
  public JarOutputStream(OutputStream out, Manifest man);

  /**
   * Creates a new `JarOutputStream` with no manifest.
   * @param out the actual output stream
   * @throws IOException if an I/O error has occurred
   */
  public JarOutputStream(OutputStream out);

  /**
   * Begins writing a new JAR file entry and positions the stream to the start of the entry data.
   * @param ze the ZIP/JAR entry to be written
   * @throws ZipException if a ZIP error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void putNextEntry(ZipEntry ze);
}
