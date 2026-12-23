import std.file;

/// Read entire contents of file `name` and returns it as an untyped array. If the file size is larger than `upTo`, only `upTo` bytes are _read.
void[] read(R)(R name, size_t upTo = size_t.max);

/// Read entire contents of file `name` and returns it as an untyped array. If the file size is larger than `upTo`, only `upTo` bytes are _read.
void[] read(R)(auto ref R name, size_t upTo = size_t.max);

/// Reads and validates (using `validate, std, utf`) a text file. S can be an array of any character type. However, no width or endian conversions are performed. So, if the width or endianness of the characters in the given file differ from the width or endianness of the element type of S, then validation will fail.
S readText(S = string, R)(auto ref R name);

/// Write `buffer` to file `name`.
void write(R)(R name, const void[] buffer);

/// Write `buffer` to file `name`.
void write(R)(auto ref R name, const void[] buffer);

/// Appends `buffer` to file `name`.
void append(R)(R name, const void[] buffer);

/// Appends `buffer` to file `name`.
void append(R)(auto ref R name, const void[] buffer);

/// Rename file `from` _to `to`, moving it between directories if required. If the target file exists, it is overwritten.
void rename(RF, RT)(RF from, RT to);

/// Rename file `from` _to `to`, moving it between directories if required. If the target file exists, it is overwritten.
void rename(RF, RT)(auto ref RF from, auto ref RT to);

/// Delete file `name`.
void remove(R)(R name);

/// Delete file `name`.
void remove(R)(auto ref R name);
/// Retrieve filesystem metadata for the path using the native operating system representation.
int trustedStat(scope const(FSChar)* namez, ref stat_t buf);

/// Get size of file `name` in bytes.
ulong getSize(R)(R name);

/// Get size of file `name` in bytes.
ulong getSize(R)(auto ref R name);

/// Get the access and modified times of file or folder `name`.
void getTimes(R);

/// Get the access and modified times of file or folder `name`.
void getTimes(R);

/// Set access/modified times of file or folder `name`.
void setTimes(R);

/// Set access/modified times of file or folder `name`.
void setTimes(R);

/// Returns the time that the given file was last modified.
SysTime timeLastModified(R)(R name);

/// Returns the time that the given file was last modified.
SysTime timeLastModified(R)(auto ref R name);

/// Returns the time that the given file was last modified. If the file does not exist, returns `returnIfMissing`.
SysTime timeLastModified(R)(R name, SysTime returnIfMissing);

/// Determine whether the given file (or directory) _exists. Params: name = string or range of characters representing the file _name Returns: true if the file _name specified as input _exists
bool exists(R)(R name);

/// Determine whether the given file (or directory) _exists. Params: name = string or range of characters representing the file _name Returns: true if the file _name specified as input _exists
bool exists(R)(auto ref R name);

/// Returns the attributes of the given file.
uint getAttributes(R)(R name);

/// Returns the attributes of the given file.
uint getAttributes(R)(auto ref R name);

/// If the given file is a symbolic link, then this returns the attributes of the symbolic link itself rather than file that it points to. If the given file is `not` a symbolic link, then this function returns the same result as getAttributes.
uint getLinkAttributes(R)(R name);

/// If the given file is a symbolic link, then this returns the attributes of the symbolic link itself rather than file that it points to. If the given file is `not` a symbolic link, then this function returns the same result as getAttributes.
uint getLinkAttributes(R)(auto ref R name);

/// Set the _attributes of the given file.
void setAttributes(R)(R name, uint attributes);

/// Set the _attributes of the given file.
void setAttributes(R)(auto ref R name, uint attributes);

/// Returns whether the given file _attributes are for a directory.
bool attrIsDir(uint attributes);

/// Returns whether the given file _attributes are for a file.
bool attrIsFile(uint attributes);

/// Returns whether the given file attributes are for a symbolic link.
bool attrIsSymlink(uint attributes);

/// Change directory to `pathname`. Equivalent to `cd` on Windows and POSIX.
void chdir(R)(R pathname);

/// Change directory to `pathname`. Equivalent to `cd` on Windows and POSIX.
void chdir(R)(auto ref R pathname);

/// Make a new directory `pathname`.
void mkdir(R)(R pathname);

/// Make a new directory `pathname`.
void mkdir(R)(auto ref R pathname);

/// Make directory and all parent directories as needed.
void mkdirRecurse(scope const(char)[] pathname);

/// Remove directory `pathname`.
void rmdir(R)(R pathname);

/// Remove directory `pathname`.
void rmdir(R)(auto ref R pathname);

/// Copy file `from` _to file `to`. File timestamps are preserved. File attributes are preserved, if `preserve` equals `Yes.preserveAttributes`. On Windows only `Yes.preserveAttributes` (the default on Windows) is supported. If the target file exists, it is overwritten.
void copy(RF, RT)(RF from, RT to, PreserveAttributes preserve = preserveAttributesDefault);

/// Copy file `from` _to file `to`. File timestamps are preserved. File attributes are preserved, if `preserve` equals `Yes.preserveAttributes`. On Windows only `Yes.preserveAttributes` (the default on Windows) is supported. If the target file exists, it is overwritten.
void copy(RF, RT)(auto ref RF from, auto ref RT to, PreserveAttributes preserve = preserveAttributesDefault);

/// Remove directory and all of its content and subdirectories, recursively.
void rmdirRecurse(scope const(char)[] pathname);

/// Remove directory and all of its content and subdirectories, recursively.
void rmdirRecurse(ref scope DirEntry de);
/// Remove directory and all of its content and subdirectories, recursively.
void rmdirRecurse(scope DirEntry de);
/// Track the directory traversal state and advance between matching filesystem entries.
struct _DirIterator(bool useDIP1000);
/// Traverse a directory lazily. Choose the span mode to limit traversal to the current level or descend into subdirectories. `walkLength(dirEntries(relpath, mode)) == len`.
auto dirEntries(bool useDIP1000 = dip1000Enabled);
/// Traverse a directory lazily. Choose the span mode to limit traversal to the current level or descend into subdirectories. `walkLength(dirEntries(relpath, mode)) == len`.
auto dirEntries(bool useDIP1000 = dip1000Enabled);

/// Returns the path to a directory for temporary files.
string tempDir();

/// Returns the available disk space based on a given path. On Windows, `path` must be a directory; on POSIX systems, it can be a file or directory.
ulong getAvailableDiskSpace(scope const(char)[] path);
