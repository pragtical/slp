// The System class is a grab-bag of functionality exposed by the VM, mostly for use during development or debugging.
class System {
  // Returns the number of seconds (including fractional seconds) since the program was started. This is usually used for benchmarking.
  // @return Num
  static clock {}

  // Requests that the VM perform an immediate garbage collection to free unused memory.
  static gc() {}

  // Prints a single newline to the console.
  // @return Null
  static print() {}

  // Prints `object` to the console followed by a newline. If not already a string, the object is converted to a string by calling `toString` on it.
  // @return Null
  static print(object) {}

  // Iterates over `sequence` and prints each element, then prints a single newline at the end. Each element is converted to a string by calling `toString` on it.
  static printAll(sequence) {}

  // Prints a single value to the console, but does not print a newline character afterwards. Converts the value to a string by calling `toString` on it.
  // @return Null
  static write(object) {}

  // Iterates over `sequence` and prints each element, but does not print a newline character afterwards. Each element is converted to a string by calling `toString` on it.
  static writeAll(sequence) {}
}
