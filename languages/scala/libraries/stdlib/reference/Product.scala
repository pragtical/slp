import scala.Product

/** Members of `scala.Product` from the Scala standard library. */
class Product {

  /** The size of this product. @return for a product `A(x,,1,,, ..., x,,k,,)`, returns `k` */
  def productArity(): Int

  /** The n^th^ element of this product, 0-based. In other words, for a product `A(x,,1,,, ..., x,,k,,)`, returns `x,,(n+1),,` where `0 <= n < k`. */
  def productElement(n: Int): Any

  /** An iterator over all the elements of this product. @return in the default implementation, an `Iterator[Any]` */
  def productIterator(): Iterator[Any]

  /** A string used in the `toString` methods of derived classes. Implementations may override this method to prepend a string prefix to the result of `toString` methods. */
  def productPrefix(): String

  /** The name of the n^th^ element of this product, 0-based. In the default implementation, an empty string. */
  def productElementName(n: Int): String

  /** An iterator over the names of all the elements of this product. */
  def productElementNames(): Iterator[String]

}
