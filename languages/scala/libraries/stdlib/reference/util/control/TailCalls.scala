import scala.util.control.TailCalls

/** Members of `scala.util.control.TailCalls` from the Scala standard library. */
class TailCalls {

  /** Continue the computation with `f`. */
  def map(f: A => B): TailRec[B]

  /** Continue the computation with `f` and merge the trampolining of this computation with that of `f`. */
  def flatMap(f: A => TailRec[B]): TailRec[B]

  /** Returns either the next step of the tailcalling computation, or the result if there are no more steps. */
  def resume(): Either[() => TailRec[A], A]

  /** Returns the result of the tailcalling computation. */
  def result(): A

  /** Performs a tailcall. @param rest the expression to be evaluated in the tailcall @return a `TailRec` object representing the expression `rest` */
  def tailcall(rest: => TailRec[A]): TailRec[A]

  /** Returns the final result from a tailcalling computation. @param `result` the result value @return a `TailRec` object representing a computation which immediately returns `result` */
  def done(result: A): TailRec[A]

}
