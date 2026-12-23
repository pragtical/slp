import java.net.JarURLConnection;

/**
 * A URL Connection to a Java ARchive (JAR) file or an entry in a JAR file.
 */
public class JarURLConnection extends URLConnection {

  /**
   * Returns the URL for the Jar file for this connection.
   * @return the URL for the Jar file for this connection.
   */
  public URL getJarFileURL();

  /**
   * Return the entry name for this connection.
   * @return the entry name for this connection, if any.
   */
  public String getEntryName();

  /**
   * Return the JAR file for this connection.
   * @return the JAR file for this connection. If the connection is a connection to an entry of a JAR file, the JAR file object is returned
   * @throws IOException if an IOException occurs while trying to connect to the JAR file for this connection.
   */
  public JarFile getJarFile();

  /**
   * Returns the Manifest for this connection, or null if none.
   * @return the manifest object corresponding to the JAR file object for this connection.
   * @throws IOException if getting the JAR file for this connection causes an IOException to be thrown.
   */
  public Manifest getManifest();

  /**
   * Return the JAR entry object for this connection, if any.
   * @return the JAR entry object for this connection, or null if the JAR URL for this connection points to a JAR file.
   * @throws IOException if getting the JAR file for this connection causes an IOException to be thrown.
   */
  public JarEntry getJarEntry();

  /**
   * Return the Attributes object for this connection if the URL for it points to a JAR file entry, null otherwise.
   * @return the Attributes object for this connection if the URL for it points to a JAR file entry, null otherwise.
   * @throws IOException if getting the JAR entry causes an IOException to be thrown.
   */
  public Attributes getAttributes();

  /**
   * Returns the main Attributes for the JAR file for this connection.
   * @return the main Attributes for the JAR file for this connection.
   * @throws IOException if getting the manifest causes an IOException to be thrown.
   */
  public Attributes getMainAttributes();

  /**
   * Returns the Certificate objects for this connection if the URL for it points to a JAR file entry, null otherwise.
   * @return the Certificate objects for this connection if the URL for it points to a JAR file entry, null otherwise.
   * @throws IOException if getting the JAR entry causes an IOException to be thrown.
   */
  public Certificate[] getCertificates();
}
