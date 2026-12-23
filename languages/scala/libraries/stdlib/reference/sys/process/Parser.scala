import scala.sys.process.Parser

/** Members of `scala.sys.process.Parser` from the Scala standard library. */
class Parser {

  /** Split the line into tokens separated by whitespace or quotes. */
  def tokenize(line: String, errorFn: String => Unit): List[String]

}
