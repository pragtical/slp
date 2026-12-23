/**
 * Write messages for the host's developer console. Use the error channel for failures.
 */
module Console: {

  /**
   * Print a value in the developer console to inspect it during execution.
   */
  let log: (value: a) => unit

  /**
   * Send a diagnostic to the error channel of the host console.
   */
  let error: (value: a) => unit
}
