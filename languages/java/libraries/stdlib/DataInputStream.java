import java.io.DataInputStream;

/**
 * A data input stream lets an application read primitive Java data types from an underlying input stream in a machine-independent way.
 */
public class DataInputStream extends FilterInputStream, DataInput {

  /**
   * Creates a DataInputStream that uses the specified underlying InputStream.
   * @param in the specified input stream
   */
  public DataInputStream(InputStream in);

  /**
   * Reads some number of bytes from the contained input stream and stores them into the buffer array `b`.
   * @param b the buffer into which the data is read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws IOException if the first byte cannot be read for any reason other than end of file, the stream has been closed and the underlying input stream does not support reading after close, or another I/O error occurs.
   */
  public int read(byte[] b);

  /**
   * Reads up to `len` bytes of data from the contained input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws NullPointerException If `b` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws IOException if the first byte cannot be read for any reason other than end of file, the stream has been closed and the underlying input stream does not support reading after close, or another I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * See the general contract of the `readFully` method of `DataInput`.
   * @param b the buffer into which the data is read.
   * @throws NullPointerException if `b` is `null`.
   * @throws EOFException if this input stream reaches the end before reading all the bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public void readFully(byte[] b);

  /**
   * See the general contract of the `readFully` method of `DataInput`.
   * @param b the buffer into which the data is read.
   * @param off the start offset in the data array `b`.
   * @param len the number of bytes to read.
   * @throws NullPointerException if `b` is `null`.
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `b.length - off`.
   * @throws EOFException if this input stream reaches the end before reading all the bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public void readFully(byte[] b, int off, int len);

  /**
   * See the general contract of the `skipBytes` method of `DataInput`.
   * @param n the number of bytes to be skipped.
   * @return the actual number of bytes skipped.
   * @throws IOException if the contained input stream does not support seek, or the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public int skipBytes(int n);

  /**
   * See the general contract of the `readBoolean` method of `DataInput`.
   * @return the `boolean` value read.
   * @throws EOFException if this input stream has reached the end.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public boolean readBoolean();

  /**
   * See the general contract of the `readByte` method of `DataInput`.
   * @return the next byte of this input stream as a signed 8-bit `byte`.
   * @throws EOFException if this input stream has reached the end.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public byte readByte();

  /**
   * See the general contract of the `readUnsignedByte` method of `DataInput`.
   * @return the next byte of this input stream, interpreted as an unsigned 8-bit number.
   * @throws EOFException if this input stream has reached the end.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public int readUnsignedByte();

  /**
   * See the general contract of the `readShort` method of `DataInput`.
   * @return the next two bytes of this input stream, interpreted as a signed 16-bit number.
   * @throws EOFException if this input stream reaches the end before reading two bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public short readShort();

  /**
   * See the general contract of the `readUnsignedShort` method of `DataInput`.
   * @return the next two bytes of this input stream, interpreted as an unsigned 16-bit integer.
   * @throws EOFException if this input stream reaches the end before reading two bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public int readUnsignedShort();

  /**
   * See the general contract of the `readChar` method of `DataInput`.
   * @return the next two bytes of this input stream, interpreted as a `char`.
   * @throws EOFException if this input stream reaches the end before reading two bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public char readChar();

  /**
   * See the general contract of the `readInt` method of `DataInput`.
   * @return the next four bytes of this input stream, interpreted as an `int`.
   * @throws EOFException if this input stream reaches the end before reading four bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public int readInt();

  /**
   * See the general contract of the `readLong` method of `DataInput`.
   * @return the next eight bytes of this input stream, interpreted as a `long`.
   * @throws EOFException if this input stream reaches the end before reading eight bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public long readLong();

  /**
   * See the general contract of the `readFloat` method of `DataInput`.
   * @return the next four bytes of this input stream, interpreted as a `float`.
   * @throws EOFException if this input stream reaches the end before reading four bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public float readFloat();

  /**
   * See the general contract of the `readDouble` method of `DataInput`.
   * @return the next eight bytes of this input stream, interpreted as a `double`.
   * @throws EOFException if this input stream reaches the end before reading eight bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   */
  public double readDouble();

  /**
   * See the general contract of the `readLine` method of `DataInput`.
   * @return the next line of text from this input stream.
   * @throws IOException if an I/O error occurs.
   */
  public String readLine();

  /**
   * See the general contract of the `readUTF` method of `DataInput`.
   * @return a Unicode string.
   * @throws EOFException if this input stream reaches the end before reading all the bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   * @throws UTFDataFormatException if the bytes do not represent a valid modified UTF-8 encoding of a string.
   */
  public String readUTF();

  /**
   * Reads from the stream `in` a representation of a Unicode character string encoded in modified UTF-8 format; this string of characters is then returned as a `String`.
   * @param in a data input stream.
   * @return a Unicode string.
   * @throws EOFException if the input stream reaches the end before all the bytes.
   * @throws IOException the stream has been closed and the contained input stream does not support reading after close, or another I/O error occurs.
   * @throws UTFDataFormatException if the bytes do not represent a valid modified UTF-8 encoding of a Unicode string.
   */
  public static String readUTF(DataInput in);
}
