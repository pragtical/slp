import scala.reflect.ClassManifestDeprecatedApis

/** Members of `scala.reflect.ClassManifestDeprecatedApis` from the Scala standard library. */
class ClassManifestDeprecatedApis {

  /** `ClassManifest` for the class type `clazz`, where `clazz` is a top-level or static class. */
  def classType(clazz: jClass[_]): ClassManifest[T]

  /** `ClassManifest` for the class type `clazz[args]`, where `clazz` is a top-level or static class and `args` are its type arguments. */
  def classType(clazz: jClass[_], arg1: OptManifest[_], args: OptManifest[_]*): ClassManifest[T]

  /** `ClassManifest` for the class type `clazz[args]`, where `clazz` is a class with non-package prefix type `prefix` and type arguments `args`. */
  def classType(prefix: OptManifest[_], clazz: jClass[_], args: OptManifest[_]*): ClassManifest[T]

  /** `ClassManifest` for the abstract type `prefix # name`. `upperBound` is not strictly necessary as it could be obtained by reflection. It was added so that erasure can be calculated without reflection. */
  def abstractType(prefix: OptManifest[_], name: String, clazz: jClass[_], args: OptManifest[_]*): ClassManifest[T]

  /** `ClassManifest` for the abstract type `prefix # name`. `upperBound` is not strictly necessary as it could be obtained by reflection. It was added so that erasure can be calculated without reflection. todo: remove after next bootstrap */
  def abstractType(prefix: OptManifest[_], name: String, upperbound: ClassManifest[_], args: OptManifest[_]*): ClassManifest[T]

}
