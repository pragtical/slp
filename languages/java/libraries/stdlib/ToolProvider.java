import java.util.spi.ToolProvider;

/**
 * An interface for command-line tools to provide a way to be invoked without necessarily starting a new VM.
 */
public interface ToolProvider {

  /**
   * Returns the name of this tool provider.
   * @return the name of this tool provider
   */
  public String name();

  /**
   * {@return a short description of the tool, or an empty `Optional` if no description is available}
   */
  public Optional<String> description();

  /**
   * Runs an instance of the tool, returning zero for a successful run.
   * @param out a stream to which "expected" output should be written
   * @param err a stream to which any error messages should be written
   * @param args the command-line arguments for the tool
   * @return the result of executing the tool. A return value of 0 means the tool did not encounter any errors; any other value indicates that at least one error occurred during execution.
   * @throws NullPointerException if any of the arguments are `null`, or if there are any `null` values in the `args` array
   */
  public int run(PrintWriter out, PrintWriter err, String... args);

  /**
   * Runs an instance of the tool, returning zero for a successful run.
   * @param out a stream to which "expected" output should be written
   * @param err a stream to which any error messages should be written
   * @param args the command-line arguments for the tool
   * @return the result of executing the tool. A return value of 0 means the tool did not encounter any errors; any other value indicates that at least one error occurred during execution.
   * @throws NullPointerException if any of the arguments are `null`, or if there are any `null` values in the `args` array
   */
  public int run(PrintStream out, PrintStream err, String... args);

  /**
   * Returns the first instance of a `ToolProvider` with the given name, as loaded by `ServiceLoader` using the system class loader.
   * @param name the name of the desired tool provider
   * @return an `Optional<ToolProvider>` of the first instance found
   * @throws NullPointerException if `name` is `null`
   */
  public static Optional<ToolProvider> findFirst(String name);
}
