import scala.io.Source

/**
 * Read characters or lines from a source. Close a file-backed source after use.
 */
object Source {
  /**
   * Open a text source. Wrap consumption in `Using.resource` to close it automatically.
   */
  def fromFile(name: String): BufferedSource
  /**
   * Read a string using the same character and line operations as a file.
   */
  def fromString(s: String): Source
}
