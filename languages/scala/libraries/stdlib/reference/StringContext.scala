import scala.StringContext

/** Members of `scala.StringContext` from the Scala standard library. */
class StringContext {

  /** The simple string interpolator. */
  def s(args: Any*): String

  /** The simple string matcher. */
  def unapplySeq(s: String): Option[Seq[String]]

  /** The raw string interpolator. */
  def raw(args: Any*): String

  /** The formatted string interpolator. */
  def f(args: A*): String

  /** Linear time glob-matching implementation. Adapted from https://research.swtch.com/glob */
  def glob(patternChunks: Seq[String], input: String): Option[Seq[String]]

  /** Expands standard Scala escape sequences in a string. Escape sequences are: control: `\b`, `\t`, `\n`, `\f`, `\r`, `\s` escape: `\\`, `\"`, `\'` */
  def processEscapes(str: String): String

  /** Checks that the length of the given argument `args` is one less than the number of `parts` supplied to the `StringContext`. */
  def checkLengths(args: scala.collection.Seq[Any], parts: Seq[String]): Unit

}
