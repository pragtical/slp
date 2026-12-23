import java.util.jar.JarFile;

/**
 * The `JarFile` class is used to read the contents of a jar file from any file that can be opened with `java.io.RandomAccessFile`.
 */
public class JarFile extends ZipFile {

  /**
   * The JAR manifest file name.
   */
  public static final String MANIFEST_NAME;

  /**
   * Returns the version that represents the unversioned configuration of a multi-release jar file.
   * @return the version that represents the unversioned configuration
   */
  public static Runtime.Version baseVersion();

  /**
   * Returns the version that represents the effective runtime versioned configuration of a multi-release jar file.
   * @return the version that represents the runtime versioned configuration
   */
  public static Runtime.Version runtimeVersion();

  /**
   * Creates a new `JarFile` to read from the specified file `name`.
   * @param name the name of the jar file to be opened for reading
   * @throws IOException if an I/O error has occurred
   */
  public JarFile(String name);

  /**
   * Creates a new `JarFile` to read from the specified file `name`.
   * @param name the name of the jar file to be opened for reading
   * @param verify whether or not to verify the jar file if it is signed.
   * @throws IOException if an I/O error has occurred
   */
  public JarFile(String name, boolean verify);

  /**
   * Creates a new `JarFile` to read from the specified `File` object.
   * @param file the jar file to be opened for reading
   * @throws IOException if an I/O error has occurred
   */
  public JarFile(File file);

  /**
   * Creates a new `JarFile` to read from the specified `File` object.
   * @param file the jar file to be opened for reading
   * @param verify whether or not to verify the jar file if it is signed.
   * @throws IOException if an I/O error has occurred
   */
  public JarFile(File file, boolean verify);

  /**
   * Creates a new `JarFile` to read from the specified `File` object in the specified mode.
   * @param file the jar file to be opened for reading
   * @param verify whether or not to verify the jar file if it is signed.
   * @param mode the mode in which the file is to be opened
   * @throws IOException if an I/O error has occurred
   * @throws IllegalArgumentException if the `mode` argument is invalid
   */
  public JarFile(File file, boolean verify, int mode);

  /**
   * Creates a new `JarFile` to read from the specified `File` object in the specified mode.
   * @param file the jar file to be opened for reading
   * @param verify whether or not to verify the jar file if it is signed.
   * @param mode the mode in which the file is to be opened
   * @param version specifies the release version for a multi-release jar file
   * @throws IOException if an I/O error has occurred
   * @throws IllegalArgumentException if the `mode` argument is invalid
   * @throws NullPointerException if `version` is `null`
   */
  public JarFile(File file, boolean verify, int mode, Runtime.Version version);

  /**
   * Returns the maximum version used when searching for versioned entries.
   * @return the maximum version
   */
  public Runtime.Version getVersion();

  /**
   * Indicates whether or not this jar file is a multi-release jar file.
   * @return true if this JarFile is a multi-release jar file
   */
  public boolean isMultiRelease();

  /**
   * Returns the jar file manifest, or `null` if none.
   * @return the jar file manifest, or `null` if none
   * @throws IllegalStateException may be thrown if the jar file has been closed
   * @throws IOException if an I/O error has occurred
   */
  public Manifest getManifest();

  /**
   * Returns the `JarEntry` for the given base entry name or `null` if not found.
   * @param name the jar file entry name
   * @return the `JarEntry` for the given entry name, or the versioned entry name, or `null` if not found
   * @throws IllegalStateException may be thrown if the jar file has been closed
   */
  public JarEntry getJarEntry(String name);

  /**
   * Returns the `ZipEntry` for the given base entry name or `null` if not found.
   * @param name the jar file entry name
   * @return the `ZipEntry` for the given entry name or the versioned entry name or `null` if not found
   * @throws IllegalStateException may be thrown if the jar file has been closed
   */
  public ZipEntry getEntry(String name);

  /**
   * Returns an enumeration of the jar file entries.
   * @return an enumeration of the jar file entries
   * @throws IllegalStateException may be thrown if the jar file has been closed
   */
  public Enumeration<JarEntry> entries();

  /**
   * Returns an ordered `Stream` over the jar file entries.
   * @return an ordered `Stream` of entries in this jar file
   * @throws IllegalStateException if the jar file has been closed
   */
  public Stream<JarEntry> stream();

  /**
   * Returns a `Stream` of the versioned jar file entries.
   * @return stream of versioned entries
   */
  public Stream<JarEntry> versionedStream();

  /**
   * Returns an input stream for reading the contents of the specified ZIP file entry.
   * @param ze the ZIP file entry
   * @return an input stream for reading the contents of the specified ZIP file entry or null if the ZIP file entry does not exist within the jar file
   * @throws ZipException if a ZIP file format error has occurred
   * @throws IOException if an I/O error has occurred
   * @throws SecurityException if any of the jar file entries are incorrectly signed.
   * @throws IllegalStateException may be thrown if the jar file has been closed
   */
  public InputStream getInputStream(ZipEntry ze);
}
