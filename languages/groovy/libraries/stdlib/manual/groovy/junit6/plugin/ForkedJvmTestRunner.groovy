import groovy.junit6.plugin.ForkedJvmTestRunner;

/** Use `groovy.junit6.plugin.ForkedJvmTestRunner` to access these members. */
class ForkedJvmTestRunner {

  /** Runs the single test named by args and writes the result file named by RESULT_FILE_PROP. Exits with status 2 when the arguments or that property are missing, 3 when no test is discovered, ABORTED_EXIT_CODE when the test aborts without failures, 0 after writing an empty file for success, and 1 after writing a failure. */
  static void main(String[] args);

}
