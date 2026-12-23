import std.path;

/// Determines whether the given character is a directory separator.
bool isDirSeparator(dchar c);

/// Params: cs = Whether or not suffix matching is case-sensitive. path = A path name. It can be a string, or any random-access range of characters. suffix = An optional suffix to be removed from the file name. Returns: The name of the file in the path name, without any leading directory and with an optional suffix chopped off.
auto baseName(R)(return scope R path);

/// Params: cs = Whether or not suffix matching is case-sensitive. path = A path name. It can be a string, or any random-access range of characters. suffix = An optional suffix to be removed from the file name. Returns: The name of the file in the path name, without any leading directory and with an optional suffix chopped off.
auto baseName(C)(return scope C[] path);

/// Returns the parent directory of `path`. On Windows, this includes the drive letter if present. If `path` is a relative path and the parent directory is the current working directory, returns `"."`.
auto dirName(R)(return scope R path);

/// Returns the parent directory of `path`. On Windows, this includes the drive letter if present. If `path` is a relative path and the parent directory is the current working directory, returns `"."`.
auto dirName(C)(return scope C[] path);

/// Returns the root directory of the specified path, or `null` if the path is not rooted.
auto rootName(R)(R path);

/// Returns the root directory of the specified path, or `null` if the path is not rooted.
auto rootName(C)(C[] path);

/// Get the drive portion of a path.
auto driveName(R)(R path);

/// Get the drive portion of a path.
auto driveName(C)(C[] path);

/// Strips the drive from a Windows path. On POSIX, the path is returned unaltered.
auto stripDrive(R)(R path);

/// Strips the drive from a Windows path. On POSIX, the path is returned unaltered.
auto stripDrive(C)(C[] path);

/// Params: path = A path name. Returns: The _extension part of a file name, including the dot.
auto extension(R)(R path);

/// Remove extension from path.
auto stripExtension(R)(R path);

/// Remove extension from path.
auto stripExtension(C)(C[] path);

/// Replace existing extension on filespec with new one.
auto withExtension(R, C)(R path, C[] ext);

/// Replace existing extension on filespec with new one.
auto withExtension(C1, C2)(C1[] path, C2[] ext);

/// Set the extension of `path` to `ext` if `path` doesn't have one.
auto withDefaultExtension(R, C)(R path, C[] ext);

/// Set the extension of `path` to `ext` if `path` doesn't have one.
auto withDefaultExtension(C1, C2)(C1[] path, C2[] ext);

/// Concatenate path segments together to form one path.
auto chainPath(R1, R2, Ranges...)(R1 r1, R2 r2, Ranges ranges);
/// Concatenate path segments together to form one path. `chainPath("foo", "bar", "baz").array == "foo/bar/baz"`.
auto chainPath(Ranges...)(auto ref Ranges ranges);

/// Normalize a path by resolving current/parent directory symbols (`"."` and `".."`) and removing superfluous directory separators. It will return "." if the path leads to the starting directory. On Windows, slashes are replaced with backslashes.
auto asNormalizedPath(R)(return scope R path);
/// Normalize a path by resolving current/parent directory symbols (`"."` and `".."`) and removing superfluous directory separators. It will return "." if the path leads to the starting directory. On Windows, slashes are replaced with backslashes. `asNormalizedPath("foo/..").array == "."`.
auto asNormalizedPath(R)(return scope auto ref R path);

/// Slice up a path into its elements.
auto pathSplitter(R)(R path);
/// Slice up a path into its elements.
auto pathSplitter(R)(auto ref R path);

/// Determines whether a path starts at a root directory.
bool isRooted(R)(R path);

/// Transforms `path` into an absolute path.
string absolutePath(return scope const string path, lazy string base = getcwd());

/// Transforms `path` into an absolute path.
auto asAbsolutePath(R)(R path);
/// Transforms `path` into an absolute path. `asAbsolutePath(cast(string) null).array == ""`.
auto asAbsolutePath(R)(auto ref R path);

/// Translates `path` into a relative path.
string relativePath(CaseSensitive cs = CaseSensitive.osDefault);

/// Transforms `path` into a path relative to `base`.
auto asRelativePath(CaseSensitive cs = CaseSensitive.osDefault, R1, R2);
/// Transforms `path` into a path relative to `base`. `asRelativePath("foo", "/bar").array == "foo"`.
auto asRelativePath(CaseSensitive cs = CaseSensitive.osDefault, R1, R2);

/// Compares filename characters.
int filenameCharCmp(CaseSensitive cs = CaseSensitive.osDefault)(dchar a, dchar b);

/// Compares file names and returns
int filenameCmp(CaseSensitive cs = CaseSensitive.osDefault, Range1, Range2);
/// Compares file names and returns `filenameCmp("abc", "abc") == 0`.
int filenameCmp(CaseSensitive cs = CaseSensitive.osDefault, Range1, Range2);

/// Matches a pattern against a path.
bool globMatch(CaseSensitive cs = CaseSensitive.osDefault, C, Range);
/// Matches a pattern against a path.
bool globMatch(CaseSensitive cs = CaseSensitive.osDefault, C, Range);

/// Checks that the given file or directory name is valid.
bool isValidFilename(Range)(Range filename);
/// Checks that the given file or directory name is valid.
bool isValidFilename(Range)(auto ref Range filename);

/// Checks whether `path` is a valid path.
bool isValidPath(Range)(Range path);
/// Checks whether `path` is a valid path.
bool isValidPath(Range)(auto ref Range path);

/// Performs tilde expansion in paths on POSIX systems. On Windows, this function does nothing.
string expandTilde(return scope const string inputPath);
