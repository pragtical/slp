import Core library "io";

// Write an integer to standard output, for example `Core.Print(42)`.
fn Print(x: i32);

// Write a character and return the result of the output operation.
fn PrintChar(x: char) -> i32;

// Write the supplied string to standard output.
fn PrintStr(msg: str);

// Read the next character. Compare the result with `Core.EOF()` before conversion.
fn ReadChar() -> i32;

// Return the end-of-input sentinel used by `Core.ReadChar()`.
fn EOF() -> i32;
