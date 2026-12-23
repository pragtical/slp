import scala.reflect.NameTransformer

/** Members of `scala.reflect.NameTransformer` from the Scala standard library. */
class NameTransformer {

  /** Replaces operator symbols by corresponding `\`opname``. */
  def encode(name: String): String

  /** Replaces `\`opname`` by corresponding operator symbol. */
  def decode(name0: String): String

}
