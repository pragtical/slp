import java.io.DataOutputStream;

/**
 * A data output stream lets an application write primitive Java data types to an output stream in a portable way.
 */
public class DataOutputStream extends FilterOutputStream, DataOutput {

  /**
   * Creates a new data output stream to write data to the specified underlying output stream.
   * @param out the underlying output stream, to be saved for later use.
   */
  public DataOutputStream(OutputStream out);

  /**
   * Writes the specified byte (the low eight bits of the argument `b`) to the underlying output stream.
   * @param b the `byte` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to the underlying output stream.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this data output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void flush();

  /**
   * Writes a `boolean` to the underlying output stream as a 1-byte value.
   * @param v a `boolean` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBoolean(boolean v);

  /**
   * Writes out a `byte` to the underlying output stream as a 1-byte value.
   * @param v a `byte` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeByte(int v);

  /**
   * Writes a `short` to the underlying output stream as two bytes, high byte first.
   * @param v a `short` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeShort(int v);

  /**
   * Writes a `char` to the underlying output stream as a 2-byte value, high byte first.
   * @param v a `char` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChar(int v);

  /**
   * Writes an `int` to the underlying output stream as four bytes, high byte first.
   * @param v an `int` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeInt(int v);

  /**
   * Writes a `long` to the underlying output stream as eight bytes, high byte first.
   * @param v a `long` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeLong(long v);

  /**
   * Converts the float argument to an `int` using the `floatToIntBits` method in class `Float`, and then writes that `int` value to the underlying output stream as a 4-byte quantity, high byte first.
   * @param v a `float` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeFloat(float v);

  /**
   * Converts the double argument to a `long` using the `doubleToLongBits` method in class `Double`, and then writes that `long` value to the underlying output stream as an 8-byte quantity, high byte first.
   * @param v a `double` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeDouble(double v);

  /**
   * Writes out the string to the underlying output stream as a sequence of bytes.
   * @param s a string of bytes to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBytes(String s);

  /**
   * Writes a string to the underlying output stream as a sequence of characters.
   * @param s a `String` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChars(String s);

  /**
   * Writes a string to the underlying output stream using modified UTF-8 encoding in a machine-independent manner.
   * @param str a string to be written.
   * @throws UTFDataFormatException if the modified UTF-8 encoding of `str` would exceed 65535 bytes in length
   * @throws IOException if some other I/O error occurs.
   */
  public void writeUTF(String str);

  /**
   * Returns the current value of the counter `written`, the number of bytes written to this data output stream so far.
   * @return the value of the `written` field.
   */
  public int size();
}
