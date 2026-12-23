import java.io.RandomAccessFile;

/**
 * Instances of this class support both reading and writing to a random access file.
 */
public class RandomAccessFile extends DataOutput, DataInput, Closeable {

  /**
   * Creates a random access file stream to read from, and optionally to write to, a file with the specified pathname.
   * @param pathname the system-dependent pathname string
   * @param mode the access mode
   * @throws IllegalArgumentException if the mode argument is not equal to one of `"r"`, `"rw"`, `"rws"`, or `"rwd"`
   */
  public RandomAccessFile(String pathname, String mode);

  /**
   * Creates a random access file stream to read from, and optionally to write to, the file specified by the `File` argument.
   * @param file the file object
   * @param mode the access mode, as described above
   * @throws IllegalArgumentException if the mode argument is not equal to one of `"r"`, `"rw"`, `"rws"`, or `"rwd"`
   */
  public RandomAccessFile(File file, String mode);

  /**
   * Returns the opaque file descriptor object associated with this stream.
   * @return the file descriptor object associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public FileDescriptor getFD();

  /**
   * Returns the unique `FileChannel` object associated with this file.
   * @return the file channel associated with this file
   */
  public FileChannel getChannel();

  /**
   * Reads a byte of data from this file.
   * @return the next byte of data, or `-1` if the end of the file has been reached.
   * @throws IOException if an I/O error occurs. Not thrown if end-of-file has been reached.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this file into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in array `b` at which the data is written.
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the file has been reached.
   * @throws IOException If the first byte cannot be read for any reason other than end of file, or if the random access file has been closed, or if some other I/O error occurs.
   * @throws NullPointerException If `b` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public int read(byte[] b, int off, int len);

  /**
   * Reads up to `b.length` bytes of data from this file into an array of bytes.
   * @param b the buffer into which the data is read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of this file has been reached.
   * @throws IOException If the first byte cannot be read for any reason other than end of file, or if the random access file has been closed, or if some other I/O error occurs.
   * @throws NullPointerException If `b` is `null`.
   */
  public int read(byte[] b);

  /**
   * Reads `b.length` bytes from this file into the byte array, starting at the current file pointer.
   * @param b the buffer into which the data is read.
   * @throws NullPointerException if `b` is `null`.
   * @throws EOFException if this file reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public void readFully(byte[] b);

  /**
   * Reads exactly `len` bytes from this file into the byte array, starting at the current file pointer.
   * @param b the buffer into which the data is read.
   * @param off the start offset into the data array `b`.
   * @param len the number of bytes to read.
   * @throws NullPointerException if `b` is `null`.
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `b.length - off`.
   * @throws EOFException if this file reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   */
  public void readFully(byte[] b, int off, int len);

  /**
   * Attempts to skip over `n` bytes of input discarding the skipped bytes.
   * @param n the number of bytes to be skipped.
   * @return the actual number of bytes skipped.
   * @throws IOException if an I/O error occurs.
   */
  public int skipBytes(int n);

  /**
   * Writes the specified byte to this file.
   * @param b the `byte` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `b.length` bytes from the specified byte array to this file, starting at the current file pointer.
   * @param b the data.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this file.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Returns the current offset in this file.
   * @return the offset from the beginning of the file, in bytes, at which the next read or write occurs.
   * @throws IOException if an I/O error occurs.
   */
  public long getFilePointer();

  /**
   * Sets the file-pointer offset, measured from the beginning of this file, at which the next read or write occurs.
   * @param pos the offset position, measured in bytes from the beginning of the file, at which to set the file pointer.
   * @throws IOException if `pos` is less than `0` or if an I/O error occurs.
   */
  public void seek(long pos);

  /**
   * Returns the length of this file.
   * @return the length of this file, measured in bytes.
   * @throws IOException if an I/O error occurs.
   */
  public long length();

  /**
   * Sets the length of this file.
   * @param newLength The desired length of the file
   * @throws IOException If the argument is negative or if some other I/O error occurs
   */
  public void setLength(long newLength);

  /**
   * Closes this random access file stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Reads a `boolean` from this file.
   * @return the `boolean` value read.
   * @throws EOFException if this file has reached the end.
   * @throws IOException if an I/O error occurs.
   */
  public boolean readBoolean();

  /**
   * Reads a signed eight-bit value from this file.
   * @return the next byte of this file as a signed eight-bit `byte`.
   * @throws EOFException if this file has reached the end.
   * @throws IOException if an I/O error occurs.
   */
  public byte readByte();

  /**
   * Reads an unsigned eight-bit number from this file.
   * @return the next byte of this file, interpreted as an unsigned eight-bit number.
   * @throws EOFException if this file has reached the end.
   * @throws IOException if an I/O error occurs.
   */
  public int readUnsignedByte();

  /**
   * Reads a signed 16-bit number from this file.
   * @return the next two bytes of this file, interpreted as a signed 16-bit number.
   * @throws EOFException if this file reaches the end before reading two bytes.
   * @throws IOException if an I/O error occurs.
   */
  public short readShort();

  /**
   * Reads an unsigned 16-bit number from this file.
   * @return the next two bytes of this file, interpreted as an unsigned 16-bit integer.
   * @throws EOFException if this file reaches the end before reading two bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int readUnsignedShort();

  /**
   * Reads a character from this file.
   * @return the next two bytes of this file, interpreted as a `char`.
   * @throws EOFException if this file reaches the end before reading two bytes.
   * @throws IOException if an I/O error occurs.
   */
  public char readChar();

  /**
   * Reads a signed 32-bit integer from this file.
   * @return the next four bytes of this file, interpreted as an `int`.
   * @throws EOFException if this file reaches the end before reading four bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int readInt();

  /**
   * Reads a signed 64-bit integer from this file.
   * @return the next eight bytes of this file, interpreted as a `long`.
   * @throws EOFException if this file reaches the end before reading eight bytes.
   * @throws IOException if an I/O error occurs.
   */
  public long readLong();

  /**
   * Reads a `float` from this file.
   * @return the next four bytes of this file, interpreted as a `float`.
   * @throws EOFException if this file reaches the end before reading four bytes.
   * @throws IOException if an I/O error occurs.
   */
  public float readFloat();

  /**
   * Reads a `double` from this file.
   * @return the next eight bytes of this file, interpreted as a `double`.
   * @throws EOFException if this file reaches the end before reading eight bytes.
   * @throws IOException if an I/O error occurs.
   */
  public double readDouble();

  /**
   * Reads the next line of text from this file.
   * @return the next line of text from this file, or null if end of file is encountered before even one byte is read.
   * @throws IOException if an I/O error occurs.
   */
  public String readLine();

  /**
   * Reads in a string from this file.
   * @return a Unicode string.
   * @throws EOFException if this file reaches the end before reading all the bytes.
   * @throws IOException if an I/O error occurs.
   * @throws UTFDataFormatException if the bytes do not represent valid modified UTF-8 encoding of a Unicode string.
   */
  public String readUTF();

  /**
   * Writes a `boolean` to the file as a one-byte value.
   * @param v a `boolean` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBoolean(boolean v);

  /**
   * Writes a `byte` to the file as a one-byte value.
   * @param v a `byte` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeByte(int v);

  /**
   * Writes a `short` to the file as two bytes, high byte first.
   * @param v a `short` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeShort(int v);

  /**
   * Writes a `char` to the file as a two-byte value, high byte first.
   * @param v a `char` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChar(int v);

  /**
   * Writes an `int` to the file as four bytes, high byte first.
   * @param v an `int` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeInt(int v);

  /**
   * Writes a `long` to the file as eight bytes, high byte first.
   * @param v a `long` to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeLong(long v);

  /**
   * Converts the float argument to an `int` using the `floatToIntBits` method in class `Float`, and then writes that `int` value to the file as a four-byte quantity, high byte first.
   * @param v a `float` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeFloat(float v);

  /**
   * Converts the double argument to a `long` using the `doubleToLongBits` method in class `Double`, and then writes that `long` value to the file as an eight-byte quantity, high byte first.
   * @param v a `double` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeDouble(double v);

  /**
   * Writes the string to the file as a sequence of bytes.
   * @param s a string of bytes to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeBytes(String s);

  /**
   * Writes a string to the file as a sequence of characters.
   * @param s a `String` value to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeChars(String s);

  /**
   * Writes a string to the file using modified UTF-8 encoding in a machine-independent manner.
   * @param str a string to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void writeUTF(String str);
}
