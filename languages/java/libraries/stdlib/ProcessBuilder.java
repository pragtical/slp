/**
 * This class is used to create operating system processes.
 */
public class ProcessBuilder {

  /**
   * Constructs a process builder with the specified operating system program and arguments.
   * @param command the list containing the program and its arguments
   */
  public ProcessBuilder(List<String> command);

  /**
   * Constructs a process builder with the specified operating system program and arguments.
   * @param command a string array containing the program and its arguments
   */
  public ProcessBuilder(String... command);

  /**
   * Sets this process builder's operating system program and arguments.
   * @param command the list containing the program and its arguments
   * @return this process builder
   */
  public ProcessBuilder command(List<String> command);

  /**
   * Sets this process builder's operating system program and arguments.
   * @param command a string array containing the program and its arguments
   * @return this process builder
   */
  public ProcessBuilder command(String... command);

  /**
   * Returns this process builder's operating system program and arguments.
   * @return this process builder's program and its arguments
   */
  public List<String> command();

  /**
   * Returns a string map view of this process builder's environment.
   * @return this process builder's environment
   */
  public Map<String, String> environment();

  /**
   * Returns this process builder's working directory.
   * @return this process builder's working directory
   */
  public File directory();

  /**
   * Sets this process builder's working directory.
   * @param directory the new working directory
   * @return this process builder
   */
  public ProcessBuilder directory(File directory);

  /**
   * Sets this process builder's standard input source.
   * @param source the new standard input source
   * @return this process builder
   * @throws IllegalArgumentException if the redirect does not correspond to a valid source of data, that is, has type `WRITE` or `APPEND`
   */
  public ProcessBuilder redirectInput(Redirect source);

  /**
   * Sets this process builder's standard output destination.
   * @param destination the new standard output destination
   * @return this process builder
   * @throws IllegalArgumentException if the redirect does not correspond to a valid destination of data, that is, has type `READ`
   */
  public ProcessBuilder redirectOutput(Redirect destination);

  /**
   * Sets this process builder's standard error destination.
   * @param destination the new standard error destination
   * @return this process builder
   * @throws IllegalArgumentException if the redirect does not correspond to a valid destination of data, that is, has type `READ`
   */
  public ProcessBuilder redirectError(Redirect destination);

  /**
   * Sets this process builder's standard input source to a file.
   * @param file the new standard input source
   * @return this process builder
   */
  public ProcessBuilder redirectInput(File file);

  /**
   * Sets this process builder's standard output destination to a file.
   * @param file the new standard output destination
   * @return this process builder
   */
  public ProcessBuilder redirectOutput(File file);

  /**
   * Sets this process builder's standard error destination to a file.
   * @param file the new standard error destination
   * @return this process builder
   */
  public ProcessBuilder redirectError(File file);

  /**
   * Returns this process builder's standard input source.
   * @return this process builder's standard input source
   */
  public Redirect redirectInput();

  /**
   * Returns this process builder's standard output destination.
   * @return this process builder's standard output destination
   */
  public Redirect redirectOutput();

  /**
   * Returns this process builder's standard error destination.
   * @return this process builder's standard error destination
   */
  public Redirect redirectError();

  /**
   * Sets the source and destination for subprocess standard I/O to be the same as those of the current Java process.
   * @return this process builder
   */
  public ProcessBuilder inheritIO();

  /**
   * Tells whether this process builder merges standard error and standard output.
   * @return this process builder's `redirectErrorStream` property
   */
  public boolean redirectErrorStream();

  /**
   * Sets this process builder's `redirectErrorStream` property.
   * @param redirectErrorStream the new property value
   * @return this process builder
   */
  public ProcessBuilder redirectErrorStream(boolean redirectErrorStream);

  /**
   * Starts a new process using the attributes of this process builder.
   * @return a new `Process` object for managing the subprocess
   * @throws NullPointerException if an element of the command list is null
   * @throws IndexOutOfBoundsException if the command is an empty list (has size `0`)
   * @throws UnsupportedOperationException If the operating system does not support the creation of processes.
   * @throws IOException if an I/O error occurs
   */
  public Process start();

  /**
   * Starts a Process for each ProcessBuilder, creating a pipeline of processes linked by their standard output and standard input streams.
   * @param builders a List of ProcessBuilders
   * @return a `List<Process>`es started from the corresponding ProcessBuilder
   * @throws IllegalArgumentException any of the redirects except the standard input of the first builder and the standard output of the last builder are not `Redirect#PIPE`.
   * @throws NullPointerException if an element of the command list is null or if an element of the ProcessBuilder list is null or the builders argument is null
   * @throws IndexOutOfBoundsException if the command is an empty list (has size `0`)
   * @throws UnsupportedOperationException If the operating system does not support the creation of processes
   * @throws IOException if an I/O error occurs
   */
  public static List<Process> startPipeline(List<ProcessBuilder> builders);
}
