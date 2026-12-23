import javax.net.ssl.SNIServerName;

/**
 * Instances of this class represent a server name in a Server Name Indication (SNI) extension.
 */
public class SNIServerName {

  /**
   * Returns the name type of this server name.
   * @return the name type of this server name
   */
  public int getType();

  /**
   * Returns a copy of the encoded server name value of this server name.
   * @return a copy of the encoded server name value of this server name
   */
  public byte[] getEncoded();

  /**
   * Indicates whether some other object is "equal to" this server name.
   * @return true if, and only if, `other` is of the same class of this object, and has the same name type and encoded value as this server name.
   */
  public boolean equals(Object other);

  /**
   * Returns a hash code value for this server name.
   * @return a hash code value for this server name.
   */
  public int hashCode();

  /**
   * Returns a string representation of this server name, including the server name type and the encoded server name value in this `SNIServerName` object.
   * @return a string representation of this server name
   */
  public String toString();
}
