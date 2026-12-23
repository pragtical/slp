import os

/**
 * The name of the current platform in string or `unknown` if
 * the platform name could not be determined.
 * @type string
 *
 * Example,
 *
 * ```blade-repl
 * %> import os
 * %> os.platform
 * 'osx'
 * ```
 */
var platform

/**
 * A list containing the command line arguments passed to the startup script.
 * @type list
 */
var args

/**
 * The standard path separator for the current operating system.
 * @type string
 */
var path_separator

/**
 * The full path to the running Blade executable.
 * @type string
 */
var exe_path

/**
 * Unknown file type
 * @type number
 */
var DT_UNKNOWN

/**
 * Block device file type
 * @type number
 */
var DT_BLK

/**
 * Character device file type
 * @type number
 */
var DT_CHR

/**
 * Directory file type
 * @type number
 */
var DT_DIR

/**
 * Named pipe file type
 * @type number
 */
var DT_FIFO

/**
 * Symbolic link file type
 * @type number
 */
var DT_LNK

/**
 * Regular file type
 * @type number
 */
var DT_REG

/**
 * Local-domain socket file type
 * @type number
 */
var DT_SOCK

/**
 * Whiteout file type (only meaningful on UNIX and some unofficial Linux versions).
 * @type number
 * @note value is `-1` on systems where it is not supported.
 */
var DT_WHT

/**
 * Executes the given shell (or command prompt for Windows) commands and
 * returns the output as string.
 *
 * Example,
 *
 * ```blade-repl
 * %> os.exec('ls -l')
 * 'total 48
 * -rw-r--r--@ 1 username  staff  705 Aug 27  2021 buggy.b
 * -rw-r--r--  1 username  staff  197 Mar  5 05:13 myprogram.b'
 * ```
 *
 * @param string cmd
 * @returns string
 */
def exec(cmd) {}

/**
 * Returns information about the current operation system and machine as a dictionary.
 * The returned dictionary will contain:
 *
 * - `sysname`: The name of the operating system
 * - `nodename` The name of the current machine
 * - `version`: The operating system version
 * - `release`: The release level/version
 * - `machine`: The hardware/processor type.
 *
 * Example,
 *
 * ```blade-repl
 * %> os.info()
 * {sysname: Darwin, nodename: MacBook-Pro.local, version: Darwin Kernel Version
 * 21.1.0: Wed Oct 13 17:33:24 PDT 2021; root:xnu-8019.41.5~1/RELEASE_ARM64_T8101,
 * release: 21.1.0, machine: arm64}
 * ```
 *
 * @returns dict
 */
def info() {}

/**
 * Causes the current thread to sleep for the specified number of seconds.
 *
 * @param number duration
 */
def sleep(duration) {}

/**
 * Returns the given environment variable if exists or nil otherwise
 * @returns string
 *
 * Example,
 *
 * ```blade-repl
 * %> import os
 * %> os.get_env('ENV1')
 * '20'
 * ```
 *
 * @param string name
 * @param any|nil default_value
 * @returns string|nil
 */
def get_env(name, default_value) {}

/**
 * Sets the named environment variable to the given value.
 *
 * Example,
 *
 * ```blade-repl
 * %> os.set_env('ENV1', 'New value')
 * true
 * %> os.get_env('ENV1')
 * 'New value'
 * ```
 *
 * If you are in the REPL and have tried the last example in `get_env()`,
 * you may notice that the value of `ENV1` doesn't change. This is because
 * unless you specify, `set_env()` will not overwrite existing environment variables.
 * For that, you will need to specify `true` as the third parameter to `set_env()`.
 *
 * For example,
 *
 * ```blade-repl
 * %> os.set_env('ENV1', 'New value again', true)
 * true
 * %> os.get_env('ENV1')
 * 'New value again'
 * ```
 *
 * @note Environment variables set will not persist after application exists.
 * @param string name
 * @param string value
 * @param bool? overwrite: Default value is `false`.
 * @returns bool
 */
def set_env(name, value, overwrite) {}

/**
 * Creates the given directory with the specified permission and optionally
 * add new files into it if any is given.
 *
 * @note if the directory already exists, it returns `false` otherwise, it returns `true`.
 * @note permission should be given as octal number.
 * @param string path
 * @param number? permission: Default value is `0c777`
 * @param bool? recursive: Default value is `true`.
 * @returns boolean
 */
def create_dir(path, permission, recursive) {}

/**
 * Scans the given directory and returns a list of all matched files
 * @returns list[string]
 *
 * Example,
 *
 * ```blade-repl
 * %> os.read_dir('./tests')
 * [., .., myprogram.b, single_thread.b, test.b, buggy.b]
 * ```
 *
 * @note `.` indicates current directory and can be used as argument to _os.path_ as well.
 * @note `..` indicates parent directory and can be used as argument to _os.path_ as well.
 * @param string path
 * @returns List[string]
 */
def read_dir(path) {}

/**
 * Changes the permission set on a directory to the given mode. It is advisable
 * to set the mode with an octal number (e.g. 0c777) as this is consistent with
 * operating system values.
 *
 * @param string path
 * @param number mode
 * @returns boolean
 */
def chmod(path, mode) {}

/**
 * Returns `true` if the path is a directory or `false` otherwise.
 *
 * @param string path
 * @returns bool
 */
def is_dir(path) {}

/**
 * Deletes a non-empty directory. If recursive is `true`, non-empty directories
 * will have their contents deleted first.
 *
 * @param string path
 * @param bool recursive: Default value is `false`.
 * @returns bool
 */
def remove_dir(path, recursive) {}

/**
 * Returns the current working directory.
 *
 * @returns string
 */
def cwd() {}

/**
 * Navigates the working directory into the specified path.
 *
 * @param string path
 * @returns bool
 */
def change_dir(path) {}

/**
 * Returns `true` if the directory exists or `false` otherwise.
 *
 * @param string path
 * @returns bool
 */
def dir_exists(path) {}

/**
 * Exit the current process and quits the Blade runtime.
 *
 * @param number code
 * @returns
 */
def exit(code) {}

/**
 * Concatenates the given paths together into a format that is valid on the
 * current operating system.
 *
 * Example,
 *
 * ```blade-repl
 * %> os.join_paths('/home/user', 'path/to/myfile.ext')
 * '/home/user/path/to/myfile.ext'
 * ```
 *
 * @param string... paths
 * @returns string
 */
def join_paths(...) {}

/**
 * Returns the original path to a relative path.
 *
 * @note if the path is a file, see `abs_path()`.
 * @param string path
 * @returns string
 */
def real_path(path) {}

/**
 * Returns the original path to a relative path.
 *
 * @note unlike real_path(), this function returns full path for a file.
 * @param string path
 * @returns string
 */
def abs_path(path) {}

/**
 * Returns the parent directory of the pathname pointed to by `path`.  Any trailing
 * `/` characters are not counted as part of the directory name.  If `path` is an
 * empty string, or contains no `/` characters, dir_name() returns the string ".",
 * signifying the current directory.
 *
 * @param string path
 * @returns string
 */
def dir_name(path) {}

/**
 * The base_name() function returns the last component from the pathname pointed to by
 * `path`, deleting any trailing `/` characters.  If path consists entirely of `/`
 * characters, the string '/' is returned.  If path is an empty string, the string '.'
 * is returned.
 *
 * @param string path
 * @returns string
 */
def base_name(path) {}

/**
 * Renames the file or directory specified by `old_name` to the name given by `new_name`.
 *
 * If `old_name` and `new_name` are existing hard links referring to the same file, then
 * it does nothing, and returns a success status.
 *
 * If `old_name` specifies a directory, `new_name` must either not exist, or it must
 * specify an empty directory.
 *
 * If `old_name` refers to a symbolic link, the link is renamed; if `new_name` refers to
 * a symbolic link, the link will be overwritten.
 *
 * @param string old_name
 * @param string new_name
 * @returns bool
 * @raises Exception
 */
def rename(old_name, new_name) {}
