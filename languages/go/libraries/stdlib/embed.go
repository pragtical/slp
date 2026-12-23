// Package embed provides access to files embedded in the running Go program.
package embed // import "embed"

// An FS is a read-only collection of files, usually initialized with a //go:embed directive. When declared without a //go:embed directive, an FS is an empty file system.
type FS struct{}

  // Open opens the named file for reading and returns it as an [fs.File].
  func (v FS) Open(name string) (fs.File, error)

  // ReadDir reads and returns the entire named directory.
  func (v FS) ReadDir(name string) ([]fs.DirEntry, error)

  // ReadFile reads and returns the content of the named file.
  func (v FS) ReadFile(name string) ([]byte, error)
