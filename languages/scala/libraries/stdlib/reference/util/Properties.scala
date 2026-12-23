import scala.util.Properties

/** Members of `scala.util.Properties` from the Scala standard library. */
class Properties {

  /** Compares the given specification version to the specification version of the platform. */
  def isJavaAtLeast(version: String): Boolean

  /** Compares the given specification version to the major version of the platform. @param version a specification major version number */
  def isJavaAtLeast(version: Int): Boolean

}
