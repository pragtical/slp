import java.io.File

/**
 * Represent a file by its path. Constructing this object does not create a file on disk.
 */
class File {
  /**
   * Read a complete text file using UTF-8 unless a different charset is supplied.
   */
  fun readText(charset: Charset = Charsets.UTF_8): String
  /**
   * Write the whole string to the file, replacing earlier contents.
   */
  fun writeText(text: String, charset: Charset = Charsets.UTF_8): Unit
  /**
   * Check that the path exists before using it. The subsequent operation can still fail.
   */
  fun exists(): Boolean
  /**
   * Read the filesystem path represented by the object.
   */
  val path: String
}
