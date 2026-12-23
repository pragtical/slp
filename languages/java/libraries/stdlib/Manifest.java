import java.util.jar.Manifest;

/**
 * The Manifest class is used to maintain Manifest entry names and their associated Attributes.
 */
public class Manifest extends Cloneable {

  /**
   * Constructs a new, empty Manifest.
   */
  public Manifest();

  /**
   * Constructs a new Manifest from the specified input stream.
   * @param is the input stream containing manifest data
   * @throws IOException if an I/O error has occurred
   */
  public Manifest(InputStream is);

  /**
   * Constructs a new Manifest that is a copy of the specified Manifest.
   * @param man the Manifest to copy
   */
  public Manifest(Manifest man);

  /**
   * Returns the main Attributes for the Manifest.
   */
  public Attributes getMainAttributes();

  /**
   * Returns a Map of the entries contained in this Manifest.
   * @return a Map of the entries contained in this Manifest
   */
  public Map<String, Attributes> getEntries();

  /**
   * Returns the Attributes for the specified entry name.
   * @param name entry name
   * @return the Attributes for the specified entry name
   */
  public Attributes getAttributes(String name);

  /**
   * Clears the main Attributes as well as the entries in this Manifest.
   */
  public void clear();

  /**
   * Writes the Manifest to the specified OutputStream.
   * @param out the output stream
   * @throws IOException if an I/O error has occurred
   */
  public void write(OutputStream out);

  /**
   * Reads the Manifest from the specified InputStream.
   * @param is the input stream
   * @throws IOException if an I/O error has occurred
   */
  public void read(InputStream is);

  /**
   * Returns true if the specified Object is also a Manifest and has the same main Attributes and entries.
   * @param o the object to be compared
   * @return true if the specified Object is also a Manifest and has the same main Attributes and entries
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code for this Manifest.
   */
  public int hashCode();

  /**
   * Returns a shallow copy of this Manifest.
   * @return a shallow copy of this Manifest
   */
  public Object clone();
}
