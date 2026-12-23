// Package filepath implements utility routines for manipulating filename paths in a way compatible with the target operating system-defined file paths.
package filepath // import "path/filepath"

// ErrBadPattern indicates a pattern was malformed.
var ErrBadPattern

// Match reports whether name matches the shell file name pattern. The pattern syntax is:
func Match(pattern, name string) (matched bool, err error)

// Glob returns the names of all files matching pattern or nil if there is no matching file. The syntax of patterns is the same as in [Match]. The pattern may describe hierarchical names such as /usr/*/bin/ed (assuming the [Separator] is '/').
func Glob(pattern string) (matches []string, err error)

// Separator identifier in `path/filepath`. Refer to it as `filepath.Separator` in comparisons.
const Separator

// List separator identifier in `path/filepath`. Refer to it as `filepath.ListSeparator` in comparisons.
const ListSeparator

// Clean returns the shortest path name equivalent to path by purely lexical processing. It applies the following rules iteratively until no further processing can be done:
func Clean(path string) string

// IsLocal reports whether path, using lexical analysis only, has all of these properties:
func IsLocal(path string) bool

// Localize converts a slash-separated path into an operating system path. The input path must be a valid path as reported by [io/fs.ValidPath].
func Localize(path string) (string, error)

// ToSlash returns the result of replacing each separator character in path with a slash ('/') character. Multiple separators are replaced by multiple slashes.
func ToSlash(path string) string

// FromSlash returns the result of replacing each slash ('/') character in path with a separator character. Multiple slashes are replaced by multiple separators.
func FromSlash(path string) string

// SplitList splits a list of paths joined by the OS-specific [ListSeparator], usually found in PATH or GOPATH environment variables. Unlike strings.Split, SplitList returns an empty slice when passed an empty string.
func SplitList(path string) []string

// Split splits path immediately following the final [Separator], separating it into a directory and file name component. If there is no Separator in path, Split returns an empty dir and file set to path. The returned values have the property that path = dir+file.
func Split(path string) (dir, file string)

// Join joins any number of path elements into a single path, separating them with an OS specific [Separator]. Empty elements are ignored. The result is Cleaned. However, if the argument list is empty or all its elements are empty, Join returns an empty string. On Windows, the result will only be a UNC path if the first non-empty element is a UNC path.
func Join(elem ...string) string

// Ext returns the file name extension used by path. The extension is the suffix beginning at the final dot in the final element of path; it is empty if there is no dot.
func Ext(path string) string

// EvalSymlinks returns the path name after the evaluation of any symbolic links. If path is relative the result will be relative to the current directory, unless one of the components is an absolute symbolic link. EvalSymlinks calls [Clean] on the result.
func EvalSymlinks(path string) (string, error)

// IsAbs reports whether the path is absolute.
func IsAbs(path string) bool

// Abs returns an absolute representation of path. If the path is not absolute it will be joined with the current working directory to turn it into an absolute path. The absolute path name for a given file is not guaranteed to be unique. Abs calls [Clean] on the result.
func Abs(path string) (string, error)

// Rel returns a relative path that is lexically equivalent to targPath when joined to basePath with an intervening separator. That is, [Join](basePath, Rel(basePath, targPath)) is equivalent to targPath itself.
func Rel(basePath, targPath string) (string, error)

// SkipDir is used as a return value from [WalkFunc] to indicate that the directory named in the call is to be skipped. It is not returned as an error by any function.
var SkipDir error

// SkipAll is used as a return value from [WalkFunc] to indicate that all remaining files and directories are to be skipped. It is not returned as an error by any function.
var SkipAll error

// WalkFunc is the type of the function called by [Walk] to visit each file or directory.
type WalkFunc struct{}

// WalkDir walks the file tree rooted at root, calling fn for each file or directory in the tree, including root.
func WalkDir(root string, fn fs.WalkDirFunc) error

// Walk walks the file tree rooted at root, calling fn for each file or directory in the tree, including root.
func Walk(root string, fn WalkFunc) error

// Base returns the last element of path. Trailing path separators are removed before extracting the last element. If the path is empty, Base returns ".". If the path consists entirely of separators, Base returns a single separator.
func Base(path string) string

// Dir returns all but the last element of path, typically the path's directory. After dropping the final element, Dir calls [Clean] on the path and trailing slashes are removed. If the path is empty, Dir returns ".". If the path consists entirely of separators, Dir returns a single separator. The returned path does not end in a separator unless it is the root directory.
func Dir(path string) string

// VolumeName returns leading volume name. Given "C:\foo\bar" it returns "C:" on Windows. Given "\\host\share\foo" it returns "\\host\share". On other platforms it returns "".
func VolumeName(path string) string

// HasPrefix exists for historical compatibility and should not be used.
func HasPrefix(p, prefix string) bool
