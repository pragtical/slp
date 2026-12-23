import java.io.FileReader;

/**
 * Reads text from character files using a default buffer size.
 */
public class FileReader extends InputStreamReader {

  /**
   * Creates a new `FileReader`, given the name of the file to read, using the `default charset`.
   * @param fileName the name of the file to read
   * @throws FileNotFoundException if the named file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileReader(String fileName);

  /**
   * Creates a new `FileReader`, given the `File` to read, using the `default charset`.
   * @param file the `File` to read
   * @throws FileNotFoundException if the file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileReader(File file);

  /**
   * Creates a new `FileReader`, given the `FileDescriptor` to read, using the `default charset`.
   * @param fd the `FileDescriptor` to read
   */
  public FileReader(FileDescriptor fd);

  /**
   * Creates a new `FileReader`, given the name of the file to read and the `charset`.
   * @param fileName the name of the file to read
   * @param charset the `charset`
   * @throws IOException if the named file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileReader(String fileName, Charset charset);

  /**
   * Creates a new `FileReader`, given the `File` to read and the `charset`.
   * @param file the `File` to read
   * @param charset the `charset`
   * @throws IOException if the file does not exist, is a directory rather than a regular file, or for some other reason cannot be opened for reading.
   */
  public FileReader(File file, Charset charset);
}
