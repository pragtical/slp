import java.nio.file.spi.FileTypeDetector;

/**
 * A file type detector for probing a file to guess its file type.
 */
public class FileTypeDetector {

  /**
   * Probes the given file to guess its content type.
   * @param path the path to the file to probe
   * @return The content type or `null` if the file type is not recognized
   * @throws IOException An I/O error occurs
   */
  public String probeContentType(Path path);
}
