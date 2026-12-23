import java.io.Externalizable;

/**
 * Only the identity of the class of an Externalizable instance is written in the serialization stream and it is the responsibility of the class to save and restore the contents of its instances.
 */
public interface Externalizable extends Serializable {

  /**
   * The object implements the writeExternal method to save its contents by calling the methods of DataOutput for its primitive values or calling the writeObject method of ObjectOutput for objects, strings, and arrays.
   * @param out the stream to write the object to
   * @throws IOException Includes any I/O exceptions that may occur
   */
  public void writeExternal(ObjectOutput out);

  /**
   * The object implements the readExternal method to restore its contents by calling the methods of DataInput for primitive types and readObject for objects, strings and arrays.
   * @param in the stream to read data from in order to restore the object
   * @throws IOException if I/O errors occur
   * @throws ClassNotFoundException If the class for an object being restored cannot be found.
   */
  public void readExternal(ObjectInput in);
}
