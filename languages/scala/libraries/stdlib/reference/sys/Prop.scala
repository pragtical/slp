import scala.sys.Prop

/** Members of `scala.sys.Prop` from the Scala standard library. */
class Prop {

  /** The full name of the property, e.g., "java.awt.headless". */
  def key(): String

  /** If the key exists in the properties map, converts the value to type `T` using `valueFn`. As yet no validation is performed: it will throw an exception on a failed conversion. @return the converted value, or `zero` if not in the map */
  def value(): T

  /** Returns `true` if the key exists in the properties map. Note that this is not sufficient for a `Boolean` property to be considered `true`. @return whether the map contains the key */
  def isSet(): Boolean

  /** Sets the property. */
  def set(newValue: String): String

  /** Sets the property with a value of the represented type. */
  def setValue(value: T1): T

  /** Returns the current string value if any. Will not return `null`: use `isSet` to test for existence. @return the current string value if any, else the empty string */
  def get(): String

  /** `Some(value)` if the property is set, `None` otherwise. */
  def option(): Option[T]

  /** This value if the property is set, an alternative value otherwise. */
  def or(alt: => T1): T1

  /** Removes the property from the underlying map. */
  def clear(): Unit

  /** Returns a `Prop[T]` of this type based on the given key. */
  def apply(key: String): Prop[T]

}
