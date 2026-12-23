import scala.io.Source

/** Members of `scala.io.Source` from the Scala standard library. */
class Source {

  /** Creates a `Source` from an `Iterable`. */
  def fromIterable(iterable: Iterable[Char]): Source

  /** Creates a `Source` instance from a single character. */
  def fromChar(c: Char): Source

  /** Creates a `Source` from an array of characters, with empty description. */
  def fromChars(chars: Array[Char]): Source

  /** Creates a `Source` from a `String`, with no description. */
  def fromString(s: String): Source

  /** Creates a `Source` from a file with the given name, setting its description to filename. */
  def fromFile(name: String)(implicit codec: Codec): BufferedSource

  /** Creates a `Source` from a file with the given name, using given encoding, setting its description to filename. */
  def fromFile(name: String, enc: String): BufferedSource

  /** Creates a `Source` from a file with the given file `URI`. */
  def fromFile(uri: URI)(implicit codec: Codec): BufferedSource

  /** Creates a `Source` from a file with the given file: `URI`. */
  def fromFile(uri: URI, enc: String): BufferedSource

  /** Creates a `Source` from a file, using default character encoding, setting its description to filename. */
  def fromFile(file: JFile)(implicit codec: Codec): BufferedSource

  /** Same as `fromFile(file, enc, Source.DefaultBufSize)`. */
  def fromFile(file: JFile, enc: String): BufferedSource

  /** Creates a `Source` from `file`, using given character encoding, setting its description to filename. Input is buffered in a buffer of size `bufferSize`. */
  def fromFile(file: JFile, bufferSize: Int)(implicit codec: Codec): BufferedSource

  /** Creates a `Source` from an array of bytes, decoding the bytes according to codec. */
  def fromBytes(bytes: Array[Byte])(implicit codec: Codec): Source

  /** Creates a `Source` from a file with the given file: `URI`. */
  def fromURI(uri: URI)(implicit codec: Codec): BufferedSource

  /** Same as `fromURL(new URL(s))(Codec(enc))`. */
  def fromURL(s: String, enc: String): BufferedSource

  /** Same as `fromURL(new URL(s))`. */
  def fromURL(s: String)(implicit codec: Codec): BufferedSource

  /** Same as `fromInputStream(url.openStream())(Codec(enc))`. */
  def fromURL(url: URL, enc: String): BufferedSource

  /** Same as `fromInputStream(url.openStream())(codec)`. */
  def fromURL(url: URL)(implicit codec: Codec): BufferedSource

  /** Reads data from a classpath resource, using either a context classloader (default) or a passed one. */
  def fromResource(resource: String, classLoader: ClassLoader = Thread.currentThread().getContextClassLoader())(implicit codec: Codec): BufferedSource

  /** Returns an iterator who returns lines (NOT including newline character(s)). It will treat any of \r\n, \r, or \n as a line separator (longest match) - if you need more refined behavior you can subclass `Source#LineIterator` directly. */
  def getLines(): Iterator[String]

  /** Returns `'''true'''` if this source has more characters. */
  def hasNext(): Boolean

  /** Returns next character. */
  def next(): Char

  /** Use `Source.report(pos: Int, msg: String, out: PrintStream)` from `scala.io.Source`. */
  def report(pos: Int, msg: String, out: PrintStream): Unit

  /** Changes or disables the positioner. */
  def withPositioning(on: Boolean): this.type

  /** The `close()` method closes the underlying resource. */
  def close(): Unit

  /** The `reset()` method creates a fresh copy of this `Source`. */
  def reset(): Source

}
