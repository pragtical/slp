use std::process::abort;
/// Terminates the process in an abnormal fashion.
pub fn abort() -> ! { unimplemented!() }

use std::process::abort_immediate;
/// Terminates the process in a violent fashion.
pub fn abort_immediate() -> ! { unimplemented!() }

use std::process::exit;
/// Terminates the current process with the specified exit code.
pub fn exit(code: i32) -> ! { unimplemented!() }

use std::process::id;
/// Returns the OS-assigned process identifier associated with this process.
pub fn id() -> u32 { unimplemented!() }
