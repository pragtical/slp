/**
 * Write the supplied values followed by a line break.
 */
def println(x: Any): Unit
/**
 * Write the supplied values to the output stream. Use a formatter to control numeric
 * precision or alignment.
 */
def print(x: Any): Unit
/**
 * Check an invariant and report the supplied message if it fails.
 */
def assert(assertion: Boolean): Unit
/**
 * Validate a caller precondition. A failed check throws `IllegalArgumentException`.
 */
def require(requirement: Boolean): Unit
