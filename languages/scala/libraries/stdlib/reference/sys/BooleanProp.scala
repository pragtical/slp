import scala.sys.BooleanProp

/** Members of `scala.sys.BooleanProp` from the Scala standard library. */
class BooleanProp {

  /** The semantics of `value` are determined at `Prop` creation. See methods `valueIsTrue` and `keyExists` in object `BooleanProp` for examples. */
  def value(): Boolean

  /** Alter this property so that `value` will be `true`. */
  def enable(): Unit

  /** Alter this property so that `value` will be `false`. */
  def disable(): Unit

  /** Toggle the property between enabled and disabled states. */
  def toggle(): Unit

  /** The java definition of property truth is that the key be in the map and the value be equal to the `String` "true", case insensitively. This method creates a `BooleanProp` instance which adheres to that definition. */
  def valueIsTrue(key: String): BooleanProp

  /** As an alternative, this method creates a `BooleanProp` which is `true` if the key exists in the map and is not assigned a value other than "true", compared case-insensitively, or the empty string. This way `-Dmy.property` results in a `true`-valued property, but `-Dmy.property=false` does not. */
  def keyExists(key: String): BooleanProp

  /** A constant `true` or `false` property which ignores all method calls. */
  def constant(key: String, isOn: Boolean): BooleanProp

}
