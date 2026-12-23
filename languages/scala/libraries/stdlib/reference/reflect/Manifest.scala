import scala.reflect.Manifest

/** Members of `scala.reflect.Manifest` from the Scala standard library. */
class Manifest {

  /** Note: testing for erasure here is important, as it is many times faster than `<:<` and rules out most comparisons. */
  def equals(that: Any): Boolean

  /** `Manifest` for the singleton type `value.type`. */
  def singleType(value: AnyRef): Manifest[T]

  /** `Manifest` for the class type `clazz[args]`, where `clazz` is a top-level or static class. */
  def classType(clazz: Predef.Class[_]): Manifest[T]

  /** `Manifest` for the class type `clazz`, where `clazz` is a top-level or static class and args are its type arguments. */
  def classType(clazz: Predef.Class[T], arg1: Manifest[_], args: Manifest[_]*): Manifest[T]

  /** `Manifest` for the class type `clazz[args]`, where `clazz` is a class with non-package prefix type `prefix` and type arguments `args`. */
  def classType(prefix: Manifest[_], clazz: Predef.Class[_], args: Manifest[_]*): Manifest[T]

  /** `Manifest` for the abstract type `prefix # name`. `upperBound` is not strictly necessary as it could be obtained by reflection. It was added so that erasure can be calculated without reflection. */
  def abstractType(prefix: Manifest[_], name: String, upperBound: Predef.Class[_], args: Manifest[_]*): Manifest[T]

  /** `Manifest` for the unknown type `_ >: L <: U` in an existential. */
  def wildcardType(lowerBound: Manifest[_], upperBound: Manifest[_]): Manifest[T]

  /** `Manifest` for the intersection type `parents_0 with ... with parents_n`. */
  def intersectionType(parents: Manifest[_]*): Manifest[T]

}
