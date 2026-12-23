import java.io.ObjectOutputStream;

/**
 * An ObjectOutputStream writes primitive data types and graphs of Java objects to an OutputStream.
 */
public class ObjectOutputStream extends OutputStream, ObjectOutput, ObjectStreamConstants {

  /**
   * Creates an ObjectOutputStream that writes to the specified OutputStream.
   * @param out output stream to write to
   * @throws IOException if an I/O error occurs while writing stream header
   * @throws NullPointerException if `out` is `null`
   */
  public ObjectOutputStream(OutputStream out);

  /**
   * Specify stream protocol version to use when writing the stream.
   * @param version use ProtocolVersion from java.io.ObjectStreamConstants.
   * @throws IllegalStateException if called after any objects have been serialized.
   * @throws IllegalArgumentException if invalid version is passed in.
   * @throws IOException if I/O errors occur
   */
  public void useProtocolVersion(int version);

  /**
   * Write the specified object to the ObjectOutputStream.
   * @throws InvalidClassException Something is wrong with a class used by serialization.
   * @throws NotSerializableException Some object to be serialized does not implement the java.io.Serializable interface.
   * @throws IOException Any exception thrown by the underlying OutputStream.
   */
  public void writeObject(Object obj);

  /**
   * Writes an "unshared" object to the ObjectOutputStream.
   * @param obj object to write to stream
   * @throws NotSerializableException if an object in the graph to be serialized does not implement the Serializable interface
   * @throws InvalidClassException if a problem exists with the class of an object to be serialized
   * @throws IOException if an I/O error occurs during serialization
   */
  public void writeUnshared(Object obj);

  /**
   * Write the non-static and non-transient fields of the current class to this stream.
   * @throws IOException if I/O errors occur while writing to the underlying `OutputStream`
   */
  public void defaultWriteObject();

  /**
   * Retrieve the object used to buffer persistent fields to be written to the stream.
   * @return an instance of the class Putfield that holds the serializable fields
   * @throws IOException if I/O errors occur
   */
  public ObjectOutputStream.PutField putFields();

  /**
   * Write the buffered fields to the stream.
   * @throws IOException if I/O errors occur while writing to the underlying stream
   * @throws NotActiveException Called when a classes writeObject method was not called to write the state of the object.
   */
  public void writeFields();

  /**
   * Reset will disregard the state of any objects already written to the stream.
   * @throws IOException if reset() is invoked while serializing an object.
   */
  public void reset();

  /**
   * Writes a byte.
   * @param val the byte to be written to the stream
   * @throws IOException If an I/O error has occurred.
   */
  public void write(int val);

  /**
   * Writes an array of bytes.
   * @param buf the data to be written
   * @throws IOException If an I/O error has occurred.
   */
  public void write(byte[] buf);

  /**
   * Writes a sub array of bytes.
   * @param buf the data to be written
   * @param off the start offset in the data
   * @param len the number of bytes that are written
   */
  public void write(byte[] buf, int off, int len);

  /**
   * Flushes the stream.
   */
  public void flush();

  /**
   * Closes the stream.
   * @throws IOException If an I/O error has occurred.
   */
  public void close();

  /**
   * Writes a boolean.
   * @param val the boolean to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeBoolean(boolean val);

  /**
   * Writes an 8-bit byte.
   * @param val the byte value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeByte(int val);

  /**
   * Writes a 16-bit short.
   * @param val the short value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeShort(int val);

  /**
   * Writes a 16-bit char.
   * @param val the char value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeChar(int val);

  /**
   * Writes a 32-bit int.
   * @param val the integer value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeInt(int val);

  /**
   * Writes a 64-bit long.
   * @param val the long value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeLong(long val);

  /**
   * Writes a 32-bit float.
   * @param val the float value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeFloat(float val);

  /**
   * Writes a 64-bit double.
   * @param val the double value to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeDouble(double val);

  /**
   * Writes a String as a sequence of bytes.
   * @param str the String of bytes to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeBytes(String str);

  /**
   * Writes a String as a sequence of chars.
   * @param str the String of chars to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeChars(String str);

  /**
   * Primitive data write of this String in modified UTF-8 format.
   * @param str the String to be written
   * @throws IOException if I/O errors occur while writing to the underlying stream
   */
  public void writeUTF(String str);
}
