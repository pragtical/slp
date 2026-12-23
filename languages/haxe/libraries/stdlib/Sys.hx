/** Access the host process, environment, arguments and standard streams on system targets. */
class Sys {

  /** Prints any value to the standard output. */
  static function print(v:Dynamic): Void

  /** Prints any value to the standard output, followed by a newline. On Windows, this function outputs a CRLF newline. LF newlines are printed on all other platforms. */
  static function println(v:Dynamic): Void

  /** Returns all the arguments that were passed in the command line. This does not include the interpreter or the name of the program file. */
  static function args(): Array<String>

  /** Returns the value of the given environment variable, or `null` if it doesn't exist. */
  static function getEnv(s:String): Null<String>

  /** Sets the value of the given environment variable. */
  static function putEnv(s:String, v:Null<String>): Void

  /** Returns a map of the current environment variables and their values as of the invocation of the function. */
  static function environment(): Map<String, String>

  /** Suspends execution for the given length of time (in seconds). */
  static function sleep(seconds:Float): Void

  /** Changes the current time locale, which will affect `DateTools.format` date formatting. Returns `true` if the locale was successfully changed. */
  static function setTimeLocale(loc:String): Bool

  /** Gets the current working directory (usually the one in which the program was started). */
  static function getCwd(): String

  /** Changes the current working directory. */
  static function setCwd(s:String): Void

  /** Returns the type of the current system. Possible values are: - `"Windows"` - `"Linux"` - `"BSD"` - `"Mac"` */
  static function systemName(): String

  /** Runs the given command. The command output will be printed to the same output as the current process. The current process will block until the command terminates. The return value is the exit code of the command (usually `0` indicates no error). */
  static function command(cmd:String, ?args:Array<String>): Int

  /** Exits the current process with the given exit code. */
  static function exit(code:Int): Void

  /** Gives the most precise timestamp value available (in seconds). */
  static function time(): Float

  /** Returns CPU time consumed by the current process or thread, measured in seconds. This value only includes the actual time the CPU has actively spent executing instructions for the process/thread and excludes idle or sleep time. The precision and behavior may vary depending on the platform and underlying implementation. */
  static function cpuTime(): Float

  /** Returns the path to the current executable that we are running. */
  static function executablePath(): String

  /** Returns the absolute path to the current program file that we are running. Concretely, for an executable binary, it returns the path to the binary. For a script (e.g. a PHP file), it returns the path to the script. */
  static function programPath(): String

  /** Reads a single input character from the standard input and returns it. Setting `echo` to `true` will also display the character on the output. */
  static function getChar(echo:Bool): Int

  /** Returns the standard input of the process, from which user input can be read. Usually it will block until the user sends a full input line. See `getChar` for an alternative. */
  static function stdin(): haxe.io.Input

  /** Returns the standard output of the process, to which program output can be written. */
  static function stdout(): haxe.io.Output

  /** Returns the standard error of the process, to which program errors can be written. */
  static function stderr(): haxe.io.Output
}
