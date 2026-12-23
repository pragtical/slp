import scala.util.hashing.ByteswapHashing

/** Members of `scala.util.hashing.ByteswapHashing` from the Scala standard library. */
class ByteswapHashing {

  /** Composes another `Hashing` with the Byteswap hash. */
  def chain(h: Hashing[T]): Hashing[T]

}
