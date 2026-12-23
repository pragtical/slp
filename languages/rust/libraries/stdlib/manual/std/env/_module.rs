use std::env::args;
/// Returns the arguments that this program was started with (normally passed via the command line).
pub fn args() -> Args ⓘ { unimplemented!() }

use std::env::args_os;
/// Returns the arguments that this program was started with (normally passed via the command line).
pub fn args_os() -> ArgsOs ⓘ { unimplemented!() }

use std::env::current_dir;
/// Returns the current working directory as a PathBuf.
pub fn current_dir() -> Result<PathBuf> { unimplemented!() }

use std::env::current_exe;
/// Returns the full filesystem path of the current running executable.
pub fn current_exe() -> Result<PathBuf> { unimplemented!() }

use std::env::home_dir;
/// Returns the path of the current user’s home directory if known.
pub fn home_dir() -> Option<PathBuf> { unimplemented!() }

use std::env::join_paths;
/// Joins a collection of Paths appropriately for the PATH environment variable.
pub fn join_paths(paths: I) -> Result<OsString, JoinPathsError>where I: IntoIterator<Item = T>, T: AsRef<OsStr>, { unimplemented!() }

use std::env::remove_var;
/// Removes an environment variable from the environment of the currently running process.
pub fn remove_var(key: K) -> () { unimplemented!() }

use std::env::set_current_dir;
/// Changes the current working directory to the specified path.
pub fn set_current_dir(path: P) -> Result<()> { unimplemented!() }

use std::env::set_var;
/// Sets the environment variable key to the value value for the currently running process.
pub fn set_var(key: K, value: V) -> () { unimplemented!() }

use std::env::split_paths;
/// Parses input according to platform conventions for the PATH environment variable.
pub fn split_paths(unparsed: &T) -> SplitPaths<'_> ⓘ { unimplemented!() }

use std::env::temp_dir;
/// Returns the path of a temporary directory.
pub fn temp_dir() -> PathBuf { unimplemented!() }

use std::env::var;
/// Fetches the environment variable key from the current process.
pub fn var(key: K) -> Result<String, VarError> { unimplemented!() }

use std::env::var_os;
/// Fetches the environment variable key from the current process, returning None if the variable isn’t set or if there is another error.
pub fn var_os(key: K) -> Option<OsString> { unimplemented!() }

use std::env::vars;
/// Returns an iterator of (variable, value) pairs of strings, for all the environment variables of the current process.
pub fn vars() -> Vars ⓘ { unimplemented!() }

use std::env::vars_os;
/// Returns an iterator of (variable, value) pairs of OS strings, for all the environment variables of the current process.
pub fn vars_os() -> VarsOs ⓘ { unimplemented!() }
