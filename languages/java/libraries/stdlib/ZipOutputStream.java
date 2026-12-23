import java.util.zip.ZipOutputStream;

/**
 * This class implements an output stream filter for writing files in the ZIP file format.
 */
public class ZipOutputStream extends DeflaterOutputStream, ZipConstants {

  /**
   * Compression method for uncompressed (STORED) entries.
   */
  public static final int STORED;

  /**
   * Compression method for compressed (DEFLATED) entries.
   */
  public static final int DEFLATED;

  /**
   * Creates a new ZIP output stream using the UTF-8 `charset` to encode entry names and comments.
   * @param out the actual output stream
   */
  public ZipOutputStream(OutputStream out);

  /**
   * Creates a new ZIP output stream using the specified `charset` to encode entry names and comments.
   * @param out the actual output stream
   * @param charset the `charset` to be used to encode entry names and comments
   */
  public ZipOutputStream(OutputStream out, Charset charset);

  /**
   * Sets the ZIP file comment.
   * @param comment the comment string, or an empty string or null for no comment
   * @throws IllegalArgumentException if the length of the specified ZIP file comment is greater than 0xFFFF bytes or if the `comment` contains characters that cannot be mapped by the `Charset` used to encode entry names and comments
   */
  public void setComment(String comment);

  /**
   * Sets the default compression method for subsequent entries.
   * @param method the default compression method
   * @throws IllegalArgumentException if the specified compression method is invalid
   */
  public void setMethod(int method);

  /**
   * Sets the compression level for subsequent entries which are DEFLATED.
   * @param level the compression level (0-9)
   * @throws IllegalArgumentException if the compression level is invalid
   */
  public void setLevel(int level);

  /**
   * Begins writing a new ZIP file entry and positions the stream to the start of the entry data.
   * @param e the ZIP entry to be written
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void putNextEntry(ZipEntry e);

  /**
   * Closes the current ZIP entry and positions the stream for writing the next entry.
   * @throws ZipException if a ZIP format error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void closeEntry();

  /**
   * Writes an array of bytes to the current ZIP entry data.
   * @param b the data to be written
   * @param off the start offset in the data
   * @param len the number of bytes that are written
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void write(byte[] b, int off, int len);

  /**
   * Finishes writing the contents of the ZIP output stream without closing the underlying stream.
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O exception has occurred
   */
  public void finish();

  /**
   * Closes the underlying stream and the stream being filtered after the contents of the ZIP output stream are fully written.
   * @throws ZipException if a ZIP file error has occurred
   * @throws IOException if an I/O error has occurred
   */
  public void close();
}
