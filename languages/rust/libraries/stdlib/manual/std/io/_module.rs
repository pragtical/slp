use std::io::copy;
/// Copies the entire contents of a reader into a writer.
pub fn copy(reader: &mut R, writer: &mut W) -> Result<u64, Error>where R: Read + ?Sized, W: Write + ?Sized, { unimplemented!() }

use std::io::empty;
/// Creates a value that is always at EOF for reads, and ignores all data written.
pub fn empty() -> Empty ⓘ { unimplemented!() }

use std::io::pipe;
/// Creates an anonymous pipe.
pub fn pipe() -> Result<(PipeReader, PipeWriter)> { unimplemented!() }

use std::io::read_to_string;
/// Reads all bytes from a reader into a new String.
pub fn read_to_string(reader: R) -> Result<String, Error>where R: Read, { unimplemented!() }

use std::io::repeat;
/// Creates an instance of a reader that infinitely repeats one byte.
pub fn repeat(byte: u8) -> Repeat ⓘ { unimplemented!() }

use std::io::sink;
/// Creates an instance of a writer which will successfully consume all data.
pub fn sink() -> Sink ⓘ { unimplemented!() }

use std::io::stderr;
/// Constructs a new handle to the standard error of the current process.
pub fn stderr() -> Stderr ⓘ { unimplemented!() }

use std::io::stdin;
/// Constructs a new handle to the standard input of the current process.
pub fn stdin() -> Stdin ⓘ { unimplemented!() }

use std::io::stdout;
/// Constructs a new handle to the standard output of the current process.
pub fn stdout() -> Stdout ⓘ { unimplemented!() }
