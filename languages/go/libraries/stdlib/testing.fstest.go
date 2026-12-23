// Package fstest implements support for testing implementations and users of file systems.
package fstest // import "testing/fstest"

// A MapFS is a simple in-memory file system for use in tests, represented as a map from path names (arguments to Open) to information about the files, directories, or symbolic links they represent.
type MapFS struct{}

  // Open opens the named file after following any symbolic links.
  func (v MapFS) Open(name string) (fs.File, error)

  // ReadLink returns the destination of the named symbolic link.
  func (v MapFS) ReadLink(name string) (string, error)

  // Lstat returns a FileInfo describing the named file. If the file is a symbolic link, the returned FileInfo describes the symbolic link. Lstat makes no attempt to follow the link.
  func (v MapFS) Lstat(name string) (fs.FileInfo, error)

  // Returns `fs.ReadFile(fsOnly{fsys}, name)`.
  func (v MapFS) ReadFile(name string) ([]byte, error)

  // Returns `fs.Stat(fsOnly{fsys}, name)`.
  func (v MapFS) Stat(name string) (fs.FileInfo, error)

  // Returns `fs.ReadDir(fsOnly{fsys}, name)`.
  func (v MapFS) ReadDir(name string) ([]fs.DirEntry, error)

  // Returns `fs.Glob(fsOnly{fsys}, pattern)`.
  func (v MapFS) Glob(pattern string) ([]string, error)

  // Returns `fs.Sub(noSub{fsys}, dir)`.
  func (v MapFS) Sub(dir string) (fs.FS, error)

// A MapFile describes a single file in a [MapFS].
type MapFile struct{}

  // file content or symlink destination
  Data []byte

  // fs.FileInfo.Mode
  Mode fs.FileMode

  // fs.FileInfo.ModTime
  ModTime time.Time

  // fs.FileInfo.Sys
  Sys any

// TestFS tests a file system implementation. It walks the entire tree of files in fsys, opening and checking that each file behaves correctly. Symbolic links are not followed, but their Lstat values are checked if the file system implements [fs.ReadLinkFS]. It also checks that the file system contains at least the expected files. As a special case, if no expected files are listed, fsys must be empty. Otherwise, fsys must contain at least the listed files; it can also contain others. The contents of fsys must not change concurrently with TestFS.
func TestFS(fsys fs.FS, expected ...string) error
