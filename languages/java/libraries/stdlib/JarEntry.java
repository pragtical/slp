import java.util.jar.JarEntry;

/**
 * This class is used to represent a JAR file entry.
 */
public class JarEntry extends ZipEntry {

  /**
   * Creates a new `JarEntry` for the specified JAR file entry name.
   * @param name the JAR file entry name
   * @throws NullPointerException if the entry name is `null`
   * @throws IllegalArgumentException if the entry name is longer than 0xFFFF bytes.
   */
  public JarEntry(String name);

  /**
   * Creates a new `JarEntry` with fields taken from the specified `ZipEntry` object.
   * @param ze the `ZipEntry` object to create the `JarEntry` from
   * @throws NullPointerException if `ze` is null
   */
  public JarEntry(ZipEntry ze);

  /**
   * Creates a new `JarEntry` with fields taken from the specified `JarEntry` object.
   * @param je the `JarEntry` to copy
   * @throws NullPointerException if `je` is null
   */
  public JarEntry(JarEntry je);

  /**
   * Returns the `Manifest` `Attributes` for this entry, or `null` if none.
   * @return the `Manifest` `Attributes` for this entry, or `null` if none
   * @throws IOException if an I/O error has occurred
   */
  public Attributes getAttributes();

  /**
   * Returns the `Certificate` objects for this entry, or `null` if none.
   * @return the `Certificate` objects for this entry, or `null` if none.
   */
  public Certificate[] getCertificates();

  /**
   * Returns the `CodeSigner` objects for this entry, or `null` if none.
   * @return the `CodeSigner` objects for this entry, or `null` if none.
   */
  public CodeSigner[] getCodeSigners();

  /**
   * Returns the real name of this `JarEntry`.
   * @return the real name of the JarEntry
   */
  public String getRealName();
}
