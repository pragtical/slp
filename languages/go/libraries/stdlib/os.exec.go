// Package exec runs external commands.
package exec // import "os/exec"

// Error is returned by [LookPath] when it fails to classify a file as an executable.
type Error struct{}

  // Name is the file name for which the error occurred.
  Name string

  // Err is the underlying error.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v Error) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v Error) Unwrap() error

// ErrWaitDelay is returned by [Cmd.Wait] if the process exits with a successful status code but its output pipes are not closed before the command's WaitDelay expires.
var ErrWaitDelay

// Cmd represents an external command being prepared or run.
type Cmd struct{}

  // Path is the path of the command to run.
  Path string

  // Args holds command line arguments, including the command as Args[0]. If the Args field is empty or nil, Run uses {Path}.
  Args []string

  // Env specifies the environment of the process. Each entry is of the form "key=value". If Env is nil, the new process uses the current process's environment. If Env contains duplicate environment keys, only the last value in the slice for each duplicate key is used. As a special case on Windows, SYSTEMROOT is always added if missing and not explicitly set to the empty string.
  Env []string

  // Dir specifies the working directory of the command. If Dir is the empty string, Run runs the command in the calling process's current directory.
  Dir string

  // Stdin specifies the process's standard input.
  Stdin io.Reader

  // Stdout and Stderr specify the process's standard output and error.
  Stdout io.Writer

  // Stderr recorded by `Cmd`. Access this field on the exec package’s `Cmd` value.
  Stderr io.Writer

  // ExtraFiles specifies additional open files to be inherited by the new process. It does not include standard input, standard output, or standard error. If non-nil, entry i becomes file descriptor 3+i.
  ExtraFiles []*os.File

  // SysProcAttr holds optional, operating system-specific attributes. Run passes it to os.StartProcess as the os.ProcAttr's Sys field.
  SysProcAttr *syscall.SysProcAttr

  // Process is the underlying process, once started.
  Process *os.Process

  // ProcessState contains information about an exited process. If the process was started successfully, Wait or Run will populate its ProcessState when the command completes.
  ProcessState *os.ProcessState

  // LookPath error, if any.
  Err error

  // If Cancel is non-nil, the command must have been created with CommandContext and Cancel will be called when the command's Context is done. By default, CommandContext sets Cancel to call the Kill method on the command's Process.
  Cancel func() error

  // If WaitDelay is non-zero, it bounds the time spent waiting on two sources of unexpected delay in Wait: a child process that fails to exit after the associated Context is canceled, and a child process that exits but leaves its I/O pipes unclosed.
  WaitDelay time.Duration

  // String returns a human-readable description of c. It is intended only for debugging. In particular, it is not suitable for use as input to a shell. The output of String may vary across Go releases.
  func (v Cmd) String() string

  // Run starts the specified command and waits for it to complete.
  func (v Cmd) Run() error

  // Start starts the specified command but does not wait for it to complete.
  func (v Cmd) Start() error

  // Wait waits for the command to exit and waits for any copying to stdin or copying from stdout or stderr to complete.
  func (v Cmd) Wait() error

  // Output runs the command and returns its standard output. Any returned error will usually be of type [*ExitError]. If c.Stderr was nil and the returned error is of type [*ExitError], Output populates the Stderr field of the returned error.
  func (v Cmd) Output() ([]byte, error)

  // CombinedOutput runs the command and returns its combined standard output and standard error.
  func (v Cmd) CombinedOutput() ([]byte, error)

  // StdinPipe returns a pipe that will be connected to the command's standard input when the command starts. The pipe will be closed automatically after [Cmd.Wait] sees the command exit. A caller need only call Close to force the pipe to close sooner. For example, if the command being run will not exit until standard input is closed, the caller must close the pipe.
  func (v Cmd) StdinPipe() (io.WriteCloser, error)

  // StdoutPipe returns a pipe that will be connected to the command's standard output when the command starts.
  func (v Cmd) StdoutPipe() (io.ReadCloser, error)

  // StderrPipe returns a pipe that will be connected to the command's standard error when the command starts.
  func (v Cmd) StderrPipe() (io.ReadCloser, error)

  // Environ returns a copy of the environment in which the command would be run as it is currently configured.
  func (v Cmd) Environ() []string

// Command returns the [Cmd] struct to execute the named program with the given arguments.
func Command(name string, arg ...string) *Cmd

// CommandContext is like [Command] but includes a context.
func CommandContext(ctx context.Context, name string, arg ...string) *Cmd

// An ExitError reports an unsuccessful exit by a command.
type ExitError struct{}

  // Embedded field `*os.ProcessState`. Access it with `v.ProcessState` to select this component explicitly.
  ProcessState *os.ProcessState

  // Stderr holds a subset of the standard error output from the Cmd.Output method if standard error was not otherwise being collected.
  Stderr []byte

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ExitError) Error() string

// ErrDot indicates that a path lookup resolved to an executable in the current directory due to ‘.’ being in the path, either implicitly or explicitly. See the package documentation for details.
var ErrDot

// LookPath searches for an executable named file in the current path, following the conventions of the host operating system. If file contains a slash, it is tried directly and the default path is not consulted. Otherwise, on success the result is an absolute path.
func LookPath(file string) (string, error)

// ErrNotFound is the error resulting if a path search failed to find an executable file.
var ErrNotFound
