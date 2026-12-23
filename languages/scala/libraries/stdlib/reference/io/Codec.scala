import scala.io.Codec

/** Members of `scala.io.Codec` from the Scala standard library. */
class Codec {

  /** Optimistically these two possible defaults will be the same thing. In practice this is not necessarily true, and in fact Sun classifies the fact that you can influence anything at all via -Dfile.encoding as an accident, with any anomalies considered "not a bug". */
  def defaultCharsetCodec(): Codec

}
