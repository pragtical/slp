import scala.collection.View

/** Members of `scala.collection.View` from the Scala standard library. */
class View {

  /** Use `View.fromIteratorProvider(it: () => Iterator[A])` from `scala.collection.View`. */
  def fromIteratorProvider(it: () => Iterator[A]): View[A]

  /** Use `View.from(it: IterableOnce[E])` from `scala.collection.View`. */
  def from(it: IterableOnce[E]): View[E]

}
