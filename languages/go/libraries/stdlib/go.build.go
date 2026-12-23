// Package build gathers information about Go packages.
package build // import "go/build"

// A Context specifies the supporting context for a build.
type Context struct{}

  // target architecture
  GOARCH string

  // target operating system
  GOOS string

  // Go root
  GOROOT string

  // Go paths
  GOPATH string

  // Dir is the caller's working directory, or the empty string to use the current directory of the running process. In module mode, this is used to locate the main module.
  Dir string

  // whether cgo files are included
  CgoEnabled bool

  // use files regardless of go:build lines, file names
  UseAllFiles bool

  // compiler to assume when computing target paths
  Compiler string

  // The build, tool, and release tags specify build constraints that should be considered satisfied when processing go:build lines. Clients creating a new context may customize BuildTags, which defaults to empty, but it is usually an error to customize ToolTags or ReleaseTags. ToolTags defaults to build tags appropriate to the current Go toolchain configuration. ReleaseTags defaults to the list of Go releases the current release is compatible with. BuildTags is not set for the Default build Context. In addition to the BuildTags, ToolTags, and ReleaseTags, build constraints consider the values of GOARCH and GOOS as satisfied tags. The last element in ReleaseTags is assumed to be the current release.
  BuildTags []string

  // Tool tags recorded by `Context`. The slice preserves the order of the entries.
  ToolTags []string

  // Release tags recorded by `Context`. The slice preserves the order of the entries.
  ReleaseTags []string

  // The install suffix specifies a suffix to use in the name of the installation directory. By default it is empty, but custom builds that need to keep their outputs separate can set InstallSuffix to do so. For example, when using the race detector, the go command uses InstallSuffix = "race", so that on a Linux/386 system, packages are written to a directory named "linux_386_race" instead of the usual "linux_386".
  InstallSuffix string

  // JoinPath joins the sequence of path fragments into a single path. If JoinPath is nil, Import uses filepath.Join.
  JoinPath func(elem ...string) string

  // SplitPathList splits the path list into a slice of individual paths. If SplitPathList is nil, Import uses filepath.SplitList.
  SplitPathList func(list string) []string

  // IsAbsPath reports whether path is an absolute path. If IsAbsPath is nil, Import uses filepath.IsAbs.
  IsAbsPath func(path string) bool

  // IsDir reports whether the path names a directory. If IsDir is nil, Import calls os.Stat and uses the result's IsDir method.
  IsDir func(path string) bool

  // HasSubdir reports whether dir is lexically a subdirectory of root, perhaps multiple levels below. It does not try to check whether dir exists. If so, HasSubdir sets rel to a slash-separated path that can be joined to root to produce a path equivalent to dir. If HasSubdir is nil, Import uses an implementation built on filepath.EvalSymlinks.
  HasSubdir func(root, dir string) (rel string, ok bool)

  // ReadDir returns a slice of fs.FileInfo, sorted by Name, describing the content of the named directory. If ReadDir is nil, Import uses os.ReadDir.
  ReadDir func(dir string) ([]fs.FileInfo, error)

  // OpenFile opens a file (not a directory) for reading. If OpenFile is nil, Import uses os.Open.
  OpenFile func(path string) (io.ReadCloser, error)

  // SrcDirs returns a list of package source root directories. It draws from the current Go root and Go path but omits directories that do not exist.
  func (v Context) SrcDirs() []string

  // ImportDir is like [Import] but processes the Go package found in the named directory.
  func (v Context) ImportDir(dir string, mode ImportMode) (*Package, error)

  // Import returns details about the Go package named by the import path, interpreting local import paths relative to the srcDir directory. If the path is a local import path naming a package that can be imported using a standard import path, the returned package will set p.ImportPath to that path.
  func (v Context) Import(path string, srcDir string, mode ImportMode) (*Package, error)

  // MatchFile reports whether the file with the given name in the given directory matches the context and would be included in a [Package] created by [ImportDir] of that directory.
  func (v Context) MatchFile(dir, name string) (match bool, err error)

// Default is the default Context for builds. It uses the GOARCH, GOOS, GOROOT, and GOPATH environment variables if set, or else the compiled code's GOARCH, GOOS, and GOROOT.
var Default Context

// An ImportMode controls the behavior of the Import method.
type ImportMode struct{}

// If FindOnly is set, Import stops after locating the directory that should contain the sources for a package. It does not read any files in the directory.
const FindOnly ImportMode

// If AllowBinary is set, Import can be satisfied by a compiled package object without corresponding sources.
const AllowBinary ImportMode

// If ImportComment is set, parse import comments on package statements. Import returns an error if it finds a comment it cannot understand or finds conflicting comments in multiple source files. See golang.org/s/go14customimport for more information.
const ImportComment ImportMode

// By default, Import searches vendor directories that apply in the given source directory before searching the GOROOT and GOPATH roots. If an Import finds and returns a package using a vendor directory, the resulting ImportPath is the complete path to the package, including the path elements leading up to and including "vendor". For example, if Import("y", "x/subdir", 0) finds "x/vendor/y", the returned package's ImportPath is "x/vendor/y", not plain "y". See golang.org/s/go15vendor for more information.
const IgnoreVendor ImportMode

// A Package describes the Go package found in a directory.
type Package struct{}

  // directory containing package sources
  Dir string

  // package name
  Name string

  // path in import comment on package statement
  ImportComment string

  // documentation synopsis
  Doc string

  // import path of package ("" if unknown)
  ImportPath string

  // root of Go tree where this package lives
  Root string

  // package source root directory ("" if unknown)
  SrcRoot string

  // package install root directory ("" if unknown)
  PkgRoot string

  // architecture dependent install root directory ("" if unknown)
  PkgTargetRoot string

  // command install directory ("" if unknown)
  BinDir string

  // package found in Go root
  Goroot bool

  // installed .a file
  PkgObj string

  // tags that can influence file selection in this directory
  AllTags []string

  // this directory shadows Dir in $GOPATH
  ConflictDir string

  // cannot be rebuilt from source (has //go:binary-only-package comment)
  BinaryOnly bool

  // Source files
  GoFiles []string

  // .go source files that import "C"
  CgoFiles []string

  // .go source files ignored for this build (including ignored _test.go files)
  IgnoredGoFiles []string

  // .go source files with detected problems (parse error, wrong package name, and so on)
  InvalidGoFiles []string

  // non-.go source files ignored for this build
  IgnoredOtherFiles []string

  // .c source files
  CFiles []string

  // .cc, .cpp and .cxx source files
  CXXFiles []string

  // .m (Objective-C) source files
  MFiles []string

  // .h, .hh, .hpp and .hxx source files
  HFiles []string

  // .f, .F, .for and .f90 Fortran source files
  FFiles []string

  // .s source files
  SFiles []string

  // .swig files
  SwigFiles []string

  // .swigcxx files
  SwigCXXFiles []string

  // .syso system object files to add to archive
  SysoFiles []string

  // Cgo directives
  CgoCFLAGS []string

  // Cgo CPPFLAGS directives
  CgoCPPFLAGS []string

  // Cgo CXXFLAGS directives
  CgoCXXFLAGS []string

  // Cgo FFLAGS directives
  CgoFFLAGS []string

  // Cgo LDFLAGS directives
  CgoLDFLAGS []string

  // Cgo pkg-config directives
  CgoPkgConfig []string

  // Test information
  TestGoFiles []string

  // _test.go files outside package
  XTestGoFiles []string

  // Go directive comments (//go:zzz...) found in source files.
  Directives []Directive

  // Test directives recorded by `Package`. The slice preserves the order of the entries.
  TestDirectives []Directive

  // X test directives recorded by `Package`. The slice preserves the order of the entries.
  XTestDirectives []Directive

  // Dependency information
  Imports []string

  // line information for Imports
  ImportPos map[string][]token.Position

  // import paths from TestGoFiles
  TestImports []string

  // line information for TestImports
  TestImportPos map[string][]token.Position

  // import paths from XTestGoFiles
  XTestImports []string

  // line information for XTestImports
  XTestImportPos map[string][]token.Position

  // //go:embed patterns found in Go source files For example, if a source file says //go:embed a* b.c then the list will contain those two strings as separate entries. (See package embed for more details about //go:embed.)
  EmbedPatterns []string

  // line information for EmbedPatterns
  EmbedPatternPos map[string][]token.Position

  // patterns from TestGoFiles
  TestEmbedPatterns []string

  // line information for TestEmbedPatterns
  TestEmbedPatternPos map[string][]token.Position

  // patterns from XTestGoFiles
  XTestEmbedPatterns []string

  // line information for XTestEmbedPatternPos
  XTestEmbedPatternPos map[string][]token.Position

  // IsCommand reports whether the package is considered a command to be installed (not just a library). Packages named "main" are treated as commands.
  func (v Package) IsCommand() bool

// A Directive is a Go directive comment (//go:zzz...) found in a source file.
type Directive struct{}

  // full line comment including leading slashes
  Text string

  // position of comment
  Pos token.Position

// NoGoError is the error used by [Import] to describe a directory containing no buildable Go source files. (It may still contain test files, files hidden by build tags, and so on.)
type NoGoError struct{}

  // Directory recorded by `NoGoError`. Access this field on the build package’s `NoGoError` value.
  Dir string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v NoGoError) Error() string

// MultiplePackageError describes a directory containing multiple buildable Go source files for multiple packages.
type MultiplePackageError struct{}

  // directory containing files
  Dir string

  // package names found
  Packages []string

  // corresponding files: Files[i] declares package Packages[i]
  Files []string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v MultiplePackageError) Error() string

// Import is shorthand for Default.Import.
func Import(path, srcDir string, mode ImportMode) (*Package, error)

// ImportDir is shorthand for Default.ImportDir.
func ImportDir(dir string, mode ImportMode) (*Package, error)

// ToolDir is the directory containing build tools.
var ToolDir

// IsLocalImport reports whether the import path is a local import path, like ".", "..", "./foo", or "../foo".
func IsLocalImport(path string) bool

// ArchChar returns "?" and an error. In earlier versions of Go, the returned string was used to derive the compiler and linker tool names, the default object file suffix, and the default linker output name. As of Go 1.5, those strings no longer vary by architecture; they are compile, link, .o, and a.out, respectively.
func ArchChar(goarch string) (string, error)
