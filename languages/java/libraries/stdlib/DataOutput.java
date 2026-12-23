import java.io.DataOutput;

/**
 * The `DataOutput` interface provides for converting data from any of the Java primitive types to a series of bytes and writing these bytes to a binary stream.
 */
public interface DataOutput {

  /**
   * Writes to the output stream the eight low-order bits of the argument `b`.
   * @param b the byte to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes to the output stream all the bytes in array `b`.
   * @param b the data.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from array `b`, in order, to the output stream.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public void write(byte[] b, int off, int len);

  /**
   * Writes a `boolean` value to this output stream.
   * @param v the boolean to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBoolean(boolean v);

  /**
   * Writes to the output stream the eight low-order bits of the argument `v`.
   * @param v the byte value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeByte(int v);

  /**
   * Writes two bytes to the output stream to represent the value of the argument.
   * @param v the `short` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeShort(int v);

  /**
   * Writes a `char` value, which is comprised of two bytes, to the output stream.
   * @param v the `char` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChar(int v);

  /**
   * Writes an `int` value, which is comprised of four bytes, to the output stream.
   * @param v the `int` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeInt(int v);

  /**
   * Writes a `long` value, which is comprised of eight bytes, to the output stream.
   * @param v the `long` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeLong(long v);

  /**
   * Writes a `float` value, which is comprised of four bytes, to the output stream.
   * @param v the `float` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeFloat(float v);

  /**
   * Writes a `double` value, which is comprised of eight bytes, to the output stream.
   * @param v the `double` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeDouble(double v);

  /**
   * Writes a string to the output stream.
   * @param s the string of bytes to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBytes(String s);

  /**
   * Writes every character in the string `s`, to the output stream, in order, two bytes per character.
   * @param s the string value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChars(String s);

  /**
   * Writes two bytes of length information to the output stream, followed by the modified UTF-8 representation of every character in the string `s`.
   * @param s the string value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeUTF(String s);
}
