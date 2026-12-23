import scala.io.StdIn

/** Members of `scala.io.StdIn` from the Scala standard library. */
class StdIn {

  /** Reads a full line from the default input. Returns `null` if the end of the input stream has been reached. */
  def readLine(): String

  /** Prints and flushes formatted text to the default output, and reads a full line from the default input. Returns `null` if the end of the input stream has been reached. */
  def readLine(text: String, args: Any*): String

  /** Reads a boolean value from an entire line of the default input. Has a fairly liberal interpretation of the input. */
  def readBoolean(): Boolean

  /** Reads a byte value from an entire line of the default input. */
  def readByte(): Byte

  /** Reads a short value from an entire line of the default input. */
  def readShort(): Short

  /** Reads a char value from an entire line of the default input. */
  def readChar(): Char

  /** Reads an int value from an entire line of the default input. */
  def readInt(): Int

  /** Reads an long value from an entire line of the default input. */
  def readLong(): Long

  /** Reads a float value from an entire line of the default input. @return the `Float` that was read. @throws java.io.EOFException if the end of the input stream has been reached. @throws java.lang.NumberFormatException if the value couldn't be converted to a `Float` */
  def readFloat(): Float

  /** Reads a double value from an entire line of the default input. */
  def readDouble(): Double

  /** Reads in some structured input (from the default input), specified by a format specifier. See class `java.text.MessageFormat` for details of the format specification. */
  def readf(format: String): List[Any]

  /** Reads in some structured input (from the default input), specified by a format specifier, returning only the first value extracted, according to the format specification. */
  def readf1(format: String): Any

  /** Reads in some structured input (from the default input), specified by a format specifier, returning only the first two values extracted, according to the format specification. */
  def readf2(format: String): (Any, Any)

  /** Reads in some structured input (from the default input), specified by a format specifier, returning only the first three values extracted, according to the format specification. */
  def readf3(format: String): (Any, Any, Any)

}
