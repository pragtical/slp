import java.io.DataInput;

/**
 * The `DataInput` interface provides for reading bytes from a binary stream and reconstructing from them data in any of the Java primitive types.
 */
public interface DataInput {

  /**
   * Reads some bytes from an input stream and stores them into the buffer array `b`.
   * @param b the buffer into which the data is read.
   * @throws NullPointerException if `b` is `null`.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public void readFully(byte[] b);

  /**
   * Reads `len` bytes from an input stream.
   * @param b the buffer into which the data is read.
   * @param off an int specifying the offset in the data array `b`.
   * @param len an int specifying the number of bytes to read.
   * @throws NullPointerException if `b` is `null`.
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `b.length - off`.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public void readFully(byte[] b, int off, int len);

  /**
   * Makes an attempt to skip over `n` bytes of data from the input stream, discarding the skipped bytes.
   * @param n the number of bytes to be skipped.
   * @return the number of bytes actually skipped.
   * @throws IOException if an I/O error occurs.
   */
  public int skipBytes(int n);

  /**
   * Reads one input byte and returns `true` if that byte is nonzero, `false` if that byte is zero.
   * @return the `boolean` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public boolean readBoolean();

  /**
   * Reads and returns one input byte.
   * @return the 8-bit value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public byte readByte();

  /**
   * Reads one input byte, zero-extends it to type `int`, and returns the result, which is therefore in the range `0` through `255`.
   * @return the unsigned 8-bit value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int readUnsignedByte();

  /**
   * Reads two input bytes and returns a `short` value.
   * @return the 16-bit value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public short readShort();

  /**
   * Reads two input bytes and returns an `int` value in the range `0` through `65535`.
   * @return the unsigned 16-bit value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int readUnsignedShort();

  /**
   * Reads two input bytes and returns a `char` value.
   * @return the `char` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public char readChar();

  /**
   * Reads four input bytes and returns an `int` value.
   * @return the `int` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int readInt();

  /**
   * Reads eight input bytes and returns a `long` value.
   * @return the `long` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public long readLong();

  /**
   * Reads four input bytes and returns a `float` value.
   * @return the `float` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public float readFloat();

  /**
   * Reads eight input bytes and returns a `double` value.
   * @return the `double` value read.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public double readDouble();

  /**
   * Reads the next line of text from the input stream.
   * @return the next line of text from the input stream, or `null` if the end of file is encountered before a byte can be read.
   * @throws IOException if an I/O error occurs.
   */
  public String readLine();

  /**
   * Reads in a string that has been encoded using a modified UTF-8 format.
   * @return a Unicode string.
   * @throws EOFException if this stream reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   * @throws UTFDataFormatException if the bytes do not represent a valid modified UTF-8 encoding of a string.
   */
  public String readUTF();
}
