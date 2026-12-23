import scala.concurrent.Channel

/** Members of `scala.concurrent.Channel` from the Scala standard library. */
class Channel {

  /** Appends a value to the FIFO queue to be read by `read`. This operation is nonblocking and can be executed by any thread. */
  def write(x: A): Unit

  /** Retrieves the next waiting object from the FIFO queue, blocking if necessary until an object is available. */
  def read(): A

}
