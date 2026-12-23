import java.util.zip.ZipEntry;

/**
 * This class is used to represent a ZIP file entry.
 */
public class ZipEntry extends ZipConstants, Cloneable {

  /**
   * Compression method for uncompressed entries.
   */
  public static final int STORED;

  /**
   * Compression method for compressed (deflated) entries.
   */
  public static final int DEFLATED;

  /**
   * Creates a new ZIP entry with the specified name.
   * @param name The entry name
   * @throws NullPointerException if the entry name is null
   * @throws IllegalArgumentException if the combined length of the entry name and the `CEN Header size` exceeds 65,535 bytes.
   */
  public ZipEntry(String name);

  /**
   * Creates a new ZIP entry with fields taken from the specified ZIP entry.
   * @param e A ZIP Entry object
   * @throws NullPointerException if the entry object is null
   */
  public ZipEntry(ZipEntry e);

  /**
   * Returns the name of the entry.
   */
  public String getName();

  /**
   * Sets the last modification time of the entry.
   * @param time The last modification time of the entry in milliseconds since the epoch
   */
  public void setTime(long time);

  /**
   * Returns the last modification time of the entry.
   * @return The last modification time of the entry in milliseconds since the epoch, or -1 if not specified
   */
  public long getTime();

  /**
   * Sets the last modification time of the entry in local date-time.
   * @param time The last modification time of the entry in local date-time
   * @throws NullPointerException if `time` is null
   */
  public void setTimeLocal(LocalDateTime time);

  /**
   * Returns the last modification time of the entry in local date-time.
   * @return The last modification time of the entry in local date-time
   */
  public LocalDateTime getTimeLocal();

  /**
   * Sets the last modification time of the entry.
   * @param time The last modification time of the entry
   * @return This ZIP entry
   * @throws NullPointerException if the `time` is null
   */
  public ZipEntry setLastModifiedTime(FileTime time);

  /**
   * Returns the last modification time of the entry.
   * @return The last modification time of the entry, null if not specified
   */
  public FileTime getLastModifiedTime();

  /**
   * Sets the last access time of the entry.
   * @param time The last access time of the entry
   * @return This ZIP entry
   * @throws NullPointerException if the `time` is null
   */
  public ZipEntry setLastAccessTime(FileTime time);

  /**
   * Returns the last access time of the entry.
   * @return The last access time of the entry, null if not specified
   */
  public FileTime getLastAccessTime();

  /**
   * Sets the creation time of the entry.
   * @param time The creation time of the entry
   * @return This ZIP entry
   * @throws NullPointerException if the `time` is null
   */
  public ZipEntry setCreationTime(FileTime time);

  /**
   * Returns the creation time of the entry.
   * @return the creation time of the entry, null if not specified
   */
  public FileTime getCreationTime();

  /**
   * Sets the uncompressed size of the entry data.
   * @param size the uncompressed size in bytes
   * @throws IllegalArgumentException if the specified size is less than 0, is greater than 0xFFFFFFFF when ZIP64 format is not supported, or is less than 0 when ZIP64 is supported
   */
  public void setSize(long size);

  /**
   * Returns the uncompressed size of the entry data.
   * @return the uncompressed size of the entry data, or -1 if not known
   */
  public long getSize();

  /**
   * Returns the size of the compressed entry data.
   * @return the size of the compressed entry data, or -1 if not known
   */
  public long getCompressedSize();

  /**
   * Sets the size of the compressed entry data.
   * @param csize the compressed size to set
   */
  public void setCompressedSize(long csize);

  /**
   * Sets the CRC-32 checksum of the uncompressed entry data.
   * @param crc the CRC-32 value
   * @throws IllegalArgumentException if the specified CRC-32 value is less than 0 or greater than 0xFFFFFFFF
   */
  public void setCrc(long crc);

  /**
   * Returns the CRC-32 checksum of the uncompressed entry data.
   * @return the CRC-32 checksum of the uncompressed entry data, or -1 if not known
   */
  public long getCrc();

  /**
   * Sets the compression method for the entry.
   * @param method the compression method, either STORED or DEFLATED
   * @throws IllegalArgumentException if the specified compression method is invalid
   */
  public void setMethod(int method);

  /**
   * Returns the compression method of the entry.
   * @return the compression method of the entry, or -1 if not specified
   */
  public int getMethod();

  /**
   * Sets the optional extra field data for the entry.
   * @param extra The extra field data bytes
   * @throws IllegalArgumentException if the combined length of the specified extra field data, the `entry name`, the `entry comment`, and the `CEN Header size` exceeds 65,535 bytes.
   */
  public void setExtra(byte[] extra);

  /**
   * Returns the extra field data for the entry.
   * @return the extra field data for the entry, or null if none
   */
  public byte[] getExtra();

  /**
   * Sets the optional comment string for the entry.
   * @param comment the comment string, or an empty string or null for no comment
   * @throws IllegalArgumentException if the combined length of the specified entry comment, the `entry name`, the `extra field data`, and the `CEN Header size` exceeds 65,535 bytes.
   */
  public void setComment(String comment);

  /**
   * Returns the comment string for the entry.
   * @return the comment string for the entry, or null if none
   */
  public String getComment();

  /**
   * Returns true if this is a directory entry.
   * @return true if this is a directory entry
   */
  public boolean isDirectory();

  /**
   * Returns a string representation of the ZIP entry.
   */
  public String toString();

  /**
   * Returns the hash code value for this entry.
   */
  public int hashCode();

  /**
   * Returns a copy of this entry.
   */
  public Object clone();
}
