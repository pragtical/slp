import java.io.ObjectInputStream;

/**
 * An ObjectInputStream deserializes primitive data and objects previously written using an ObjectOutputStream.
 */
public class ObjectInputStream extends InputStream, ObjectInput, ObjectStreamConstants {

  /**
   * Creates an ObjectInputStream that reads from the specified InputStream.
   * @param in input stream to read from
   * @throws StreamCorruptedException if the stream header is incorrect
   * @throws IOException if an I/O error occurs while reading stream header
   * @throws IllegalStateException if the initialization of `ObjectInputFilter.Config` fails due to invalid serial filter or serial filter factory properties.
   * @throws NullPointerException if `in` is `null`
   */
  public ObjectInputStream(InputStream in);

  /**
   * Read an object from the ObjectInputStream.
   * @throws ClassNotFoundException Class of a serialized object cannot be found.
   * @throws InvalidClassException Something is wrong with a class used by deserialization.
   * @throws StreamCorruptedException Control information in the stream is inconsistent.
   * @throws OptionalDataException Primitive data was found in the stream instead of objects.
   * @throws IOException Any of the usual Input/Output related exceptions.
   */
  public Object readObject();

  /**
   * Reads an "unshared" object from the ObjectInputStream.
   * @return reference to deserialized object
   * @throws ClassNotFoundException if class of an object to deserialize cannot be found
   * @throws StreamCorruptedException if control information in the stream is inconsistent
   * @throws ObjectStreamException if object to deserialize has already appeared in stream
   * @throws OptionalDataException if primitive data is next in stream
   * @throws IOException if an I/O error occurs during deserialization
   */
  public Object readUnshared();

  /**
   * Read the non-static and non-transient fields of the current class from this stream.
   * @throws ClassNotFoundException if the class of a serialized object could not be found.
   * @throws IOException if an I/O error occurs.
   * @throws NotActiveException if the stream is not currently reading objects.
   */
  public void defaultReadObject();

  /**
   * Reads the persistent fields from the stream and makes them available by name.
   * @return the `GetField` object representing the persistent fields of the object being deserialized
   * @throws ClassNotFoundException if the class of a serialized object could not be found.
   * @throws IOException if an I/O error occurs.
   * @throws NotActiveException if the stream is not currently reading objects.
   */
  public ObjectInputStream.GetField readFields();

  /**
   * Register an object to be validated before the graph is returned.
   * @param obj the object to receive the validation callback.
   * @param prio controls the order of callbacks; zero is a good default. Use higher numbers to be called back earlier, lower numbers for later callbacks. Within a priority, callbacks are processed in no particular order.
   * @throws NotActiveException The stream is not currently reading objects so it is invalid to register a callback.
   * @throws InvalidObjectException The validation object is null.
   */
  public void registerValidation(ObjectInputValidation obj, int prio);

  /**
   * Reads a byte of data.
   * @return the byte read, or -1 if the end of the stream is reached.
   */
  public int read();

  /**
   * Reads into an array of bytes.
   * @param buf the buffer into which the data is read
   * @param off the start offset in the destination array `buf`
   * @param len the maximum number of bytes read
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws NullPointerException if `buf` is `null`.
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `buf.length - off`.
   * @throws IOException If an I/O error has occurred.
   */
  public int read(byte[] buf, int off, int len);

  /**
   * Returns the number of bytes that can be read without blocking.
   * @return the number of available bytes.
   * @throws IOException if there are I/O errors while reading from the underlying `InputStream`
   */
  public int available();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Reads in a boolean.
   * @return the boolean read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public boolean readBoolean();

  /**
   * Reads an 8-bit byte.
   * @return the 8-bit byte read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public byte readByte();

  /**
   * Reads an unsigned 8-bit byte.
   * @return the 8-bit byte read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public int readUnsignedByte();

  /**
   * Reads a 16-bit char.
   * @return the 16-bit char read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public char readChar();

  /**
   * Reads a 16-bit short.
   * @return the 16-bit short read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public short readShort();

  /**
   * Reads an unsigned 16-bit short.
   * @return the 16-bit short read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public int readUnsignedShort();

  /**
   * Reads a 32-bit int.
   * @return the 32-bit integer read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public int readInt();

  /**
   * Reads a 64-bit long.
   * @return the read 64-bit long.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public long readLong();

  /**
   * Reads a 32-bit float.
   * @return the 32-bit float read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public float readFloat();

  /**
   * Reads a 64-bit double.
   * @return the 64-bit double read.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public double readDouble();

  /**
   * Reads bytes, blocking until all bytes are read.
   * @param buf the buffer into which the data is read
   * @throws NullPointerException If `buf` is `null`.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public void readFully(byte[] buf);

  /**
   * Reads bytes, blocking until all bytes are read.
   * @param buf the buffer into which the data is read
   * @param off the start offset into the data array `buf`
   * @param len the maximum number of bytes to read
   * @throws NullPointerException If `buf` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `buf.length - off`.
   * @throws EOFException If end of file is reached.
   * @throws IOException If other I/O error has occurred.
   */
  public void readFully(byte[] buf, int off, int len);

  /**
   * Skips bytes.
   * @param len the number of bytes to be skipped
   * @return the actual number of bytes skipped.
   * @throws IOException If an I/O error has occurred.
   */
  public int skipBytes(int len);

  /**
   * Reads in a line that has been terminated by a \n, \r, \r\n or EOF.
   * @return a String copy of the line.
   * @throws IOException if there are I/O errors while reading from the underlying `InputStream`
   */
  public String readLine();

  /**
   * Reads a String in modified UTF-8 format.
   * @return the String.
   * @throws IOException if there are I/O errors while reading from the underlying `InputStream`
   * @throws UTFDataFormatException if read bytes do not represent a valid modified UTF-8 encoding of a string
   */
  public String readUTF();

  /**
   * Returns the deserialization filter for this stream.
   * @return the deserialization filter for the stream; may be null
   */
  public ObjectInputFilter getObjectInputFilter();

  /**
   * Set the deserialization filter for the stream.
   * @param filter the filter, may be null
   * @throws IllegalStateException if an object has been read, if the filter factory returns `null` when the `current filter` is non-null, or if the filter has already been set.
   */
  public void setObjectInputFilter(ObjectInputFilter filter);
}
