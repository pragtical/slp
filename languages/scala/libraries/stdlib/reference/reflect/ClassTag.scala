import scala.reflect.ClassTag

/** Members of `scala.reflect.ClassTag` from the Scala standard library. */
class ClassTag {

  /** A class representing the type `U` to which `T` would be erased. Note that there is no subtyping relationship between `T` and `U`. */
  def runtimeClass(): jClass[_]

  /** Produces a `ClassTag` that knows how to instantiate an `Array[Array[T]]` */
  def wrap(): ClassTag[Array[T]]

  /** Produces a new array with element type `T` and length `len`. */
  def newArray(len: Int): Array[T]

  /** A `ClassTag[T]` can serve as an extractor that matches only objects of type `T`. */
  def unapply(x: Any): Option[T]

}
