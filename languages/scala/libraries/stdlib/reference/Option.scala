import scala.Option

/** Members of `scala.Option` from the Scala standard library. */
class Option {

  /** An implicit conversion that converts an option to an iterable value. */
  def option2Iterable(xo: Option[A]): Iterable[A]

  /** An `Option` factory which creates `Some(x)` if the argument is not `null`, and `None` if it is `null`. */
  def apply(x: A): Option[A]

  /** An Option factory which returns `None` in a manner consistent with the collections hierarchy. */
  def empty(): Option[A]

  /** When a given condition is true, evaluates the `a` argument and returns `Some(a)`. When the condition is false, `a` is not evaluated and `None` is returned. */
  def when(cond: Boolean)(a: => A): Option[A]

  /** Unless a given condition is true, this will evaluate the `a` argument and return `Some(a)`. Otherwise, `a` is not evaluated and `None` is returned. */
  def unless(cond: Boolean)(a: => A): Option[A]

  /** Returns `true` if the option is None, `false` otherwise. */
  def isEmpty(): Boolean

  /** Returns `true` if the option is an instance of Some, `false` otherwise. */
  def isDefined(): Boolean

  /** Returns the option's value. */
  def get(): A

  /** Returns the option's value if the option is nonempty, otherwise return the result of evaluating `default`. */
  def getOrElse(default: => B): B

  /** Returns the option's value if it is nonempty, or `null` if it is empty. */
  def orNull(implicit ev: Null <:< A1): A1

  /** Returns a Some containing the result of applying `f` to this option's value if this option is nonempty. Otherwise return None. */
  def map(f: A => B): Option[B]

  /** Returns the result of applying `f` to this option's value if the option is nonempty. Otherwise, evaluates expression `ifEmpty`. */
  def fold(ifEmpty: => B)(f: A => B): B

  /** Returns the result of applying `f` to this option's value if this option is nonempty. Returns None if this option is empty. Slightly different from `map` in that `f` is expected to return an option (which could be None). */
  def flatMap(f: A => Option[B]): Option[B]

  /** Returns the nested option value if it is nonempty. Otherwise, return None. */
  def flatten(implicit ev: A <:< Option[B]): Option[B]

  /** Returns this option if it is nonempty '''and''' applying the predicate `p` to this option's value returns `true`. Otherwise, return None. */
  def filter(p: A => Boolean): Option[A]

  /** Returns this option if it is nonempty '''and''' applying the predicate `p` to this option's value returns `false`. Otherwise, return None. */
  def filterNot(p: A => Boolean): Option[A]

  /** Returns `false` if the option is None, `true` otherwise. */
  def nonEmpty(): Boolean

  /** Necessary to keep option from being implicitly converted to `scala.collection.Iterable` in `for` comprehensions. */
  def withFilter(p: A => Boolean): WithFilter

  /** Tests whether the option contains a given value as an element. */
  def contains(elem: A1): Boolean

  /** Returns `true` if this option is nonempty '''and''' the predicate `p` returns `true` when applied to this option's value. Otherwise, returns `false`. */
  def exists(p: A => Boolean): Boolean

  /** Returns `true` if this option is empty '''or''' the predicate `p` returns `true` when applied to this option's value. */
  def forall(p: A => Boolean): Boolean

  /** Applies the given procedure `f` to the option's value, if it is nonempty. Otherwise, does nothing. */
  def foreach(f: A => U): Unit

  /** Returns a Some containing the result of applying `pf` to this option's contained value, '''if''' this option is nonempty '''and''' `pf` is defined for that value. Returns None otherwise. */
  def collect(pf: PartialFunction[A, B]): Option[B]

  /** Returns this option if it is nonempty, otherwise return the result of evaluating `alternative`. */
  def orElse(alternative: => Option[B]): Option[B]

  /** Returns a Some formed from this option and another option by combining the corresponding elements in a pair. If either of the two options is empty, None is returned. */
  def zip(that: Option[B]): Option[(A1, B)]

  /** Converts an `Option` of a pair into an `Option` of the first element and an `Option` of the second element. */
  def unzip(implicit asPair: A <:< (A1, A2)): (Option[A1], Option[A2])

  /** Converts an `Option` of a triple into three `Option`s, one containing the element from each position of the triple. */
  def unzip3(implicit asTriple: A <:< (A1, A2, A3)): (Option[A1], Option[A2], Option[A3])

  /** Returns a singleton iterator returning the option's value if it is nonempty, or an empty iterator if the option is empty. */
  def iterator(): Iterator[A]

  /** Returns a singleton list containing the option's value if it is nonempty, or the empty list if the option is empty. */
  def toList(): List[A]

  /** Returns a `scala.util.Left` containing the given argument `left` if this option is empty, or a `scala.util.Right` containing this option's value if this is nonempty. */
  def toRight(left: => X): Either[X, A]

  /** Returns a `scala.util.Right` containing the given argument `right` if this is empty, or a `scala.util.Left` containing this option's value if this option is nonempty. */
  def toLeft(right: => X): Either[A, X]

}
