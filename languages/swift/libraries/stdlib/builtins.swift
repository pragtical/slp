/// Write the supplied values to the output stream. Use a formatter to control numeric
/// precision or alignment.
func print(_ items: Any..., separator: String = " ", terminator: String = "\n") -> Void
/// Read standard input. The result is `nil` at end of input.
func readLine(strippingNewline: Bool = true) -> String?

/// Select the smallest of the supplied values.
func min(_ x: T, _ y: T) -> T

/// Select the largest of the supplied values.
func max(_ x: T, _ y: T) -> T

/// Compute the absolute value of a number.
func abs(_ x: T) -> T
