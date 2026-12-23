// Package buildinfo provides access to information embedded in a Go binary about how it was built.
package buildinfo // import "debug/buildinfo"

// Type alias for build info. We cannot move the types here, since runtime/debug would need to import this package, which would make it a much larger dependency.
type BuildInfo struct{}

// ReadFile returns build information embedded in a Go binary file at the given path. Most information is only available for binaries built with module support.
func ReadFile(name string) (info *BuildInfo, err error)

// Read returns build information embedded in a Go binary file accessed through the given ReaderAt. Most information is only available for binaries built with module support.
func Read(r io.ReaderAt) (*BuildInfo, error)
