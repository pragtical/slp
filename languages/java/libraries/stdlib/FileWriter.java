import java.io.FileWriter;

/**
 * Writes text to character files using a default buffer size.
 */
public class FileWriter extends OutputStreamWriter {

  /**
   * Constructs a `FileWriter` given a file name, using the `default charset`
   * @param fileName String The system-dependent filename.
   * @throws IOException if the named file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(String fileName);

  /**
   * Constructs a `FileWriter` given a file name and a boolean indicating whether to append the data written, using the `default charset`.
   * @param fileName String The system-dependent filename.
   * @param append boolean if `true`, then data will be written to the end of the file rather than the beginning.
   * @throws IOException if the named file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(String fileName, boolean append);

  /**
   * Constructs a `FileWriter` given the `File` to write, using the `default charset`
   * @param file the `File` to write.
   * @throws IOException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(File file);

  /**
   * Constructs a `FileWriter` given the `File` to write and a boolean indicating whether to append the data written, using the `default charset`.
   * @param file the `File` to write
   * @param append if `true`, then bytes will be written to the end of the file rather than the beginning
   * @throws IOException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(File file, boolean append);

  /**
   * Constructs a `FileWriter` given a file descriptor, using the `default charset`.
   * @param fd the `FileDescriptor` to write.
   */
  public FileWriter(FileDescriptor fd);

  /**
   * Constructs a `FileWriter` given a file name and `charset`.
   * @param fileName the name of the file to write
   * @param charset the `charset`
   * @throws IOException if the named file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(String fileName, Charset charset);

  /**
   * Constructs a `FileWriter` given a file name, `charset` and a boolean indicating whether to append the data written.
   * @param fileName the name of the file to write
   * @param charset the `charset`
   * @param append a boolean. If `true`, the writer will write the data to the end of the file rather than the beginning.
   * @throws IOException if the named file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(String fileName, Charset charset, boolean append);

  /**
   * Constructs a `FileWriter` given the `File` to write and `charset`.
   * @param file the `File` to write
   * @param charset the `charset`
   * @throws IOException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(File file, Charset charset);

  /**
   * Constructs a `FileWriter` given the `File` to write, `charset` and a boolean indicating whether to append the data written.
   * @param file the `File` to write
   * @param charset the `charset`
   * @param append a boolean. If `true`, the writer will write the data to the end of the file rather than the beginning.
   * @throws IOException if the file exists but is a directory rather than a regular file, does not exist but cannot be created, or cannot be opened for any other reason
   */
  public FileWriter(File file, Charset charset, boolean append);
}
