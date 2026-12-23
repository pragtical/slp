/**
 * `Process` provides control of native processes started by `ProcessBuilder.start` and `Runtime.exec`.
 */
public class Process extends Closeable {

  /**
   * Closes all reader and writer streams and waits for the process to terminate.
   * @throws IOException if closing any of the streams throws an exception
   */
  public void close();

  /**
   * Returns the output stream connected to the normal input of the process.
   * @return the output stream connected to the normal input of the process
   */
  public OutputStream getOutputStream();

  /**
   * Returns the input stream connected to the normal output of the process.
   * @return the input stream connected to the normal output of the process
   */
  public InputStream getInputStream();

  /**
   * Returns the input stream connected to the error output of the process.
   * @return the input stream connected to the error output of the process
   */
  public InputStream getErrorStream();

  /**
   * Returns a `BufferedReader` connected to the standard output of the process.
   * @return a `BufferedReader` using the `native.encoding` if supported, otherwise, the `Charset#defaultCharset()`
   */
  public BufferedReader inputReader();

  /**
   * Returns a `BufferedReader` connected to the standard output of this process using a Charset.
   * @param charset the `Charset` used to decode bytes to characters
   * @return a `BufferedReader` for the standard output of the process using the `charset`
   * @throws NullPointerException if the `charset` is `null`
   * @throws IllegalStateException if called more than once with different charset arguments
   */
  public BufferedReader inputReader(Charset charset);

  /**
   * Returns a `BufferedReader` connected to the standard error of the process.
   * @return a `BufferedReader` using the `native.encoding` if supported, otherwise, the `Charset#defaultCharset()`
   */
  public BufferedReader errorReader();

  /**
   * Returns a `BufferedReader` connected to the standard error of this process using a Charset.
   * @param charset the `Charset` used to decode bytes to characters
   * @return a `BufferedReader` for the standard error of the process using the `charset`
   * @throws NullPointerException if the `charset` is `null`
   * @throws IllegalStateException if called more than once with different charset arguments
   */
  public BufferedReader errorReader(Charset charset);

  /**
   * Returns a `BufferedWriter` connected to the normal input of the process using the native encoding.
   * @return a `BufferedWriter` to the standard input of the process using the charset for the `native.encoding` system property
   */
  public BufferedWriter outputWriter();

  /**
   * Returns a `BufferedWriter` connected to the normal input of the process using a Charset.
   * @param charset the `Charset` to encode characters to bytes
   * @return a `BufferedWriter` to the standard input of the process using the `charset`
   * @throws NullPointerException if the `charset` is `null`
   * @throws IllegalStateException if called more than once with different charset arguments
   */
  public BufferedWriter outputWriter(Charset charset);

  /**
   * Causes the current thread to wait, if necessary, until the process represented by this `Process` object has terminated.
   * @return the exit value of the process represented by this `Process` object. By convention, the value `0` indicates normal termination.
   * @throws InterruptedException if the current thread is `interrupted` by another thread while it is waiting, then the wait is ended and an `InterruptedException` is thrown.
   */
  public int waitFor();

  /**
   * Causes the current thread to wait, if necessary, until the process represented by this `Process` object has terminated, or the specified waiting time elapses.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the `timeout` argument
   * @return `true` if the process has exited and `false` if the waiting time elapsed before the process has exited.
   * @throws InterruptedException if the current thread is interrupted while waiting.
   * @throws NullPointerException if unit is null
   */
  public boolean waitFor(long timeout, TimeUnit unit);

  /**
   * Causes the current thread to wait, if necessary, until the process represented by this `Process` object has terminated, or the specified waiting duration elapses.
   * @param duration the maximum duration to wait; if not positive, this method returns immediately.
   * @return `true` if the process has exited and `false` if the waiting duration elapsed before the process has exited.
   * @throws InterruptedException if the current thread is interrupted while waiting.
   * @throws NullPointerException if duration is null
   */
  public boolean waitFor(Duration duration);

  /**
   * Returns the exit value for the process.
   * @return the exit value of the process represented by this `Process` object. By convention, the value `0` indicates normal termination.
   * @throws IllegalThreadStateException if the process represented by this `Process` object has not yet terminated
   */
  public int exitValue();

  /**
   * Kills the process.
   */
  public void destroy();

  /**
   * Kills the process forcibly.
   * @return the `Process` object representing the process forcibly destroyed
   */
  public Process destroyForcibly();

  /**
   * Returns `true` if the implementation of `#destroy` is to normally terminate the process, Returns `false` if the implementation of `destroy` forcibly and immediately terminates the process.
   * @return `true` if the implementation of `#destroy` is to normally terminate the process; otherwise, `#destroy` forcibly terminates the process
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public boolean supportsNormalTermination();

  /**
   * Tests whether the process represented by this `Process` is alive.
   * @return `true` if the process represented by this `Process` object has not yet terminated.
   */
  public boolean isAlive();

  /**
   * Returns the native process ID of the process.
   * @return the native process id of the process
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public long pid();

  /**
   * Returns a `CompletableFuture<Process>` for the termination of the Process.
   * @return a new `CompletableFuture<Process>` for the Process
   */
  public CompletableFuture<Process> onExit();

  /**
   * Returns a ProcessHandle for the Process.
   * @return Returns a ProcessHandle for the Process
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public ProcessHandle toHandle();

  /**
   * Returns a snapshot of information about the process.
   * @return a snapshot of information about the process, always non-null
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public ProcessHandle.Info info();

  /**
   * Returns a snapshot of the direct children of the process.
   * @return a sequential Stream of ProcessHandles for processes that are direct children of the process
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public Stream<ProcessHandle> children();

  /**
   * Returns a snapshot of the descendants of the process.
   * @return a sequential Stream of ProcessHandles for processes that are descendants of the process
   * @throws UnsupportedOperationException if the Process implementation does not support this operation
   */
  public Stream<ProcessHandle> descendants();
}
