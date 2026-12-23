/**
 * Every Java application has a single instance of class `Runtime` that allows the application to interface with the environment in which the application is running.
 */
public class Runtime {

  /**
   * Returns the runtime object associated with the current Java application.
   * @return the `Runtime` object associated with the current Java application.
   */
  public static Runtime getRuntime();

  /**
   * Initiates the `shutdown sequence` of the Java Virtual Machine.
   * @param status Termination status. By convention, a nonzero status code indicates abnormal termination.
   */
  public void exit(int status);

  /**
   * Registers a new virtual-machine shutdown hook.
   * @param hook An initialized but unstarted `Thread` object
   * @throws IllegalArgumentException If the same hook (compared using `==`) as the specified hook has already been registered, or if it can be determined that the hook is already running or has already been run
   * @throws IllegalStateException If the shutdown sequence has already begun
   */
  public void addShutdownHook(Thread hook);

  /**
   * De-registers a previously-registered virtual-machine shutdown hook.
   * @param hook the hook to remove
   * @return `true` if the specified hook had previously been registered and was successfully de-registered, `false` otherwise.
   * @throws IllegalStateException If the shutdown sequence has already begun
   */
  public boolean removeShutdownHook(Thread hook);

  /**
   * Immediately `terminates` the Java Virtual Machine.
   * @param status Termination status. By convention, a nonzero status code indicates abnormal termination. If the `exit` (equivalently, `System.exit`) method has already been invoked then this status code will override the status code passed to that method.
   */
  public void halt(int status);

  /**
   * Executes the specified string command in a separate process.
   * @param command a specified system command.
   * @return A new `Process` object for managing the subprocess
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `command` is `null`
   * @throws IllegalArgumentException If `command` is empty
   */
  public Process exec(String command);

  /**
   * Executes the specified string command in a separate process with the specified environment.
   * @param command a specified system command.
   * @param envp array of strings, each element of which has environment variable settings in the format name=value, or `null` if the subprocess should inherit the environment of the current process.
   * @return A new `Process` object for managing the subprocess
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `command` is `null`, or one of the elements of `envp` is `null`
   * @throws IllegalArgumentException If `command` is empty
   */
  public Process exec(String command, String[] envp);

  /**
   * Executes the specified string command in a separate process with the specified environment and working directory.
   * @param command a specified system command.
   * @param envp array of strings, each element of which has environment variable settings in the format name=value, or `null` if the subprocess should inherit the environment of the current process.
   * @param dir the working directory of the subprocess, or `null` if the subprocess should inherit the working directory of the current process.
   * @return A new `Process` object for managing the subprocess
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `command` is `null`, or one of the elements of `envp` is `null`
   * @throws IllegalArgumentException If `command` is empty
   */
  public Process exec(String command, String[] envp, File dir);

  /**
   * Executes the specified command and arguments in a separate process.
   * @param cmdarray array containing the command to call and its arguments.
   * @return A new `Process` object for managing the subprocess
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `cmdarray` is `null`, or one of the elements of `cmdarray` is `null`
   * @throws IndexOutOfBoundsException If `cmdarray` is an empty array (has length `0`)
   */
  public Process exec(String[] cmdarray);

  /**
   * Executes the specified command and arguments in a separate process with the specified environment.
   * @param cmdarray array containing the command to call and its arguments.
   * @param envp array of strings, each element of which has environment variable settings in the format name=value, or `null` if the subprocess should inherit the environment of the current process.
   * @return A new `Process` object for managing the subprocess
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `cmdarray` is `null`, or one of the elements of `cmdarray` is `null`, or one of the elements of `envp` is `null`
   * @throws IndexOutOfBoundsException If `cmdarray` is an empty array (has length `0`)
   */
  public Process exec(String[] cmdarray, String[] envp);

  /**
   * Executes the specified command and arguments in a separate process with the specified environment and working directory.
   * @param cmdarray array containing the command to call and its arguments.
   * @param envp array of strings, each element of which has environment variable settings in the format name=value, or `null` if the subprocess should inherit the environment of the current process.
   * @param dir the working directory of the subprocess, or `null` if the subprocess should inherit the working directory of the current process.
   * @return A new `Process` object for managing the subprocess
   * @throws UnsupportedOperationException If the operating system does not support the creation of processes.
   * @throws IOException If an I/O error occurs
   * @throws NullPointerException If `cmdarray` is `null`, or one of the elements of `cmdarray` is `null`, or one of the elements of `envp` is `null`
   * @throws IndexOutOfBoundsException If `cmdarray` is an empty array (has length `0`)
   */
  public Process exec(String[] cmdarray, String[] envp, File dir);

  /**
   * Returns the number of processors available to the Java virtual machine.
   * @return the maximum number of processors available to the virtual machine; never smaller than one
   */
  public int availableProcessors();

  /**
   * Returns the amount of free memory in the Java Virtual Machine.
   * @return an approximation to the total amount of memory currently available for future allocated objects, measured in bytes.
   */
  public long freeMemory();

  /**
   * Returns the total amount of memory in the Java virtual machine.
   * @return the total amount of memory currently available for current and future objects, measured in bytes.
   */
  public long totalMemory();

  /**
   * Returns the maximum amount of memory that the Java virtual machine will attempt to use.
   * @return the maximum amount of memory that the virtual machine will attempt to use, measured in bytes
   */
  public long maxMemory();

  /**
   * Runs the garbage collector in the Java Virtual Machine.
   */
  public void gc();

  /**
   * Runs the finalization methods of any objects pending finalization.
   */
  public void runFinalization();

  /**
   * Loads the native library specified by the filename argument.
   * @param filename the file to load.
   * @throws UnsatisfiedLinkError if either the filename is not an absolute path name, the native library is not statically linked with the VM, or the library cannot be mapped to a native library image by the host system.
   * @throws NullPointerException if `filename` is `null`
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled.
   */
  public void load(String filename);

  /**
   * Loads the native library specified by the `libname` argument.
   * @param libname the name of the library.
   * @throws UnsatisfiedLinkError if either the libname argument contains a file path, the native library is not statically linked with the VM, or the library cannot be mapped to a native library image by the host system.
   * @throws NullPointerException if `libname` is `null`
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled.
   */
  public void loadLibrary(String libname);

  /**
   * Returns the version of the Java Runtime Environment as a `Version`.
   * @return the `Version` of the Java Runtime Environment
   */
  public static Version version();
}
