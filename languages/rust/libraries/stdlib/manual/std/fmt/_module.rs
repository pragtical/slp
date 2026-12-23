use std::fmt::format;
/// Takes an Arguments struct and returns the resulting formatted string.
pub fn format(args: Arguments<'_>) -> String { unimplemented!() }

use std::fmt::from_fn;
/// Creates a type whose fmt::Debug and fmt::Display impls are forwarded to the provided closure.
pub fn from_fn(f: F) -> FromFn<F>where F: Fn(&mut Formatter<'_>) -> Result<(), Error>, { unimplemented!() }

use std::fmt::write;
/// Takes an output stream and an Arguments struct that can be precompiled with the format_args! macro.
pub fn write(output: &mut dyn Write, fmt: Arguments<'_>) -> Result<(), Error> { unimplemented!() }
