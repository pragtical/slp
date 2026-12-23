import scala.sys.process.ProcessBuilderImpl

/** Members of `scala.sys.process.ProcessBuilderImpl` from the Scala standard library. */
class ProcessBuilderImpl {

  /** Constructs a new builder which runs this command with all input/output threads marked as daemon threads. This allows the creation of a long running process while still allowing the JVM to exit normally. */
  def daemonized(): ProcessBuilder

}
