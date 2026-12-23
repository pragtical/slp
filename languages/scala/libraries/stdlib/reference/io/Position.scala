import scala.io.Position

/** Members of `scala.io.Position` from the Scala standard library. */
class Position {

  /** Definable behavior for overflow conditions. */
  def checkInput(line: Int, column: Int): Unit

  /** Encodes a position into a single integer. */
  def encode(line: Int, column: Int): Int

  /** Returns the line number of the encoded position. */
  def line(pos: Int): Int

  /** Returns the column number of the encoded position. */
  def column(pos: Int): Int

  /** Returns a string representation of the encoded position. */
  def toString(pos: Int): String

}
