import scala.sys.process.Process

/** Members of `scala.sys.process.Process` from the Scala standard library. */
class Process {

  /** Returns this process alive status */
  def isAlive(): Boolean

  /** Blocks until this process exits and returns the exit code. */
  def exitValue(): Int

  /** Destroys this process. */
  def destroy(): Unit

  /** Returns a `scala.sys.process.ProcessBuilder` from a `String`, including the parameters. */
  def apply(command: String): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a sequence of `String`, where the head is the command and each element of the tail is a parameter. */
  def apply(command: scala.collection.Seq[String]): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a command represented by a `String`, and a sequence of `String` representing the arguments. */
  def apply(command: String, arguments: scala.collection.Seq[String]): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` with working dir set to `File` and extra environment variables. */
  def apply(command: String, cwd: File, extraEnv: (String, String)*): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` with working dir set to `File` and extra environment variables. */
  def apply(command: scala.collection.Seq[String], cwd: File, extraEnv: (String, String)*): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` with working dir optionally set to `File` and extra environment variables. */
  def apply(command: String, cwd: Option[File], extraEnv: (String, String)*): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` with working dir optionally set to `File` and extra environment variables. */
  def apply(command: scala.collection.Seq[String], cwd: Option[File], extraEnv: (String, String)*): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a `java.lang.ProcessBuilder`. */
  def apply(builder: JProcessBuilder): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a `java.io.File`. This `ProcessBuilder` can then be used as a `scala.sys.process.ProcessBuilder.Source Source` or a `scala.sys.process.ProcessBuilder.Sink Sink`, so one can pipe things from and to it. */
  def apply(file: File): FileBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a `java.net.URL`. This `ProcessBuilder` can then be used as a `scala.sys.process.ProcessBuilder.Source Source`, so that one can pipe things from it. */
  def apply(url: URL): URLBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a `Boolean`. This can be to force an exit value. */
  def apply(value: Boolean): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a `String` name and a `Boolean`. This can be used to force an exit value, with the name being used for `toString`. */
  def apply(name: String, exitValue: => Int): ProcessBuilder

  /** Returns a sequence of `scala.sys.process.ProcessBuilder.Source` from a sequence of something else for which there's an implicit conversion to `scala.sys.process.ProcessBuilder.Source Source`. */
  def applySeq(builders: scala.collection.Seq[T])(implicit convert: T => Source): scala.collection.Seq[Source]

  /** Returns a `scala.sys.process.ProcessBuilder` from one or more `scala.sys.process.ProcessBuilder.Source`, which can then be piped to something else. */
  def cat(file: Source, files: Source*): ProcessBuilder

  /** Returns a `scala.sys.process.ProcessBuilder` from a non-empty sequence of `scala.sys.process.ProcessBuilder.Source`, which can then be piped to something else. */
  def cat(files: scala.collection.Seq[Source]): ProcessBuilder

  /** Returns a sequence of `scala.sys.process.ProcessBuilder.Source` from a sequence of values for which an implicit conversion to `scala.sys.process.ProcessBuilder.Source Source` is available. */
  def buildersToProcess(builders: scala.collection.Seq[T])(implicit convert: T => Source): scala.collection.Seq[Source]

  /** Implicitly convert a `java.lang.ProcessBuilder` into a Scala one. */
  def builderToProcess(builder: JProcessBuilder): ProcessBuilder

  /** Implicitly convert a `java.io.File` into a `scala.sys.process.ProcessBuilder.FileBuilder`, which can be used as either input or output of a process. For example: {{{ import scala.sys.process._ "ls" #> new java.io.File("dirContents.txt") ! }}} */
  def fileToProcess(file: File): FileBuilder

  /** Implicitly convert a `java.net.URL` into a `scala.sys.process.ProcessBuilder.URLBuilder` , which can be used as input to a process. For example: {{{ import scala.sys.process._ Seq("xmllint", "--html", "-") #< new java.net.URL("https://www.scala-lang.org") #> new java.io.File("fixed.html") ! }}} */
  def urlToProcess(url: URL): URLBuilder

  /** Implicitly convert a `String` into a `scala.sys.process.ProcessBuilder`. */
  def stringToProcess(command: String): ProcessBuilder

  /** Implicitly convert a sequence of `String` into a `scala.sys.process.ProcessBuilder`. The first argument will be taken to be the command to be executed, and the remaining will be its arguments. When using this, arguments may contain spaces. */
  def stringSeqToProcess(command: scala.collection.Seq[String]): ProcessBuilder

}
