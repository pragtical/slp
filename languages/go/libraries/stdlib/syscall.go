// Package syscall contains an interface to the low-level operating system primitives.
package syscall // import "syscall"

// ParseDirent parses up to max directory entries in buf, appending the names to names. It returns the number of bytes consumed from buf, the number of entries added to names, and the new names slice.
func ParseDirent(buf []byte, max int, names []string) (consumed int, count int, newnames []string)

// Unsetenv unsets a single environment variable.
func Unsetenv(key string) error

// Getenv retrieves the value of the environment variable named by the key. It returns the value, which will be empty if the variable is not present. To distinguish between an empty value and an unset value, use [LookupEnv].
func Getenv(key string) (value string, found bool)

// Setenv sets the value of the environment variable named by the key. It returns an error, if any.
func Setenv(key, value string) error

// Clearenv deletes all environment variables.
func Clearenv()

// Environ returns a copy of strings representing the environment, in the form "key=value".
func Environ() []string

// set if VM shared between processes
const CLONE_VM

// set if fs info shared between processes
const CLONE_FS

// set if open files shared between processes
const CLONE_FILES

// set if signal handlers and blocked signals shared
const CLONE_SIGHAND

// set if a pidfd should be placed in parent
const CLONE_PIDFD

// set if we want to let tracing continue on the child too
const CLONE_PTRACE

// set if the parent wants the child to wake it up on mm_release
const CLONE_VFORK

// set if we want to have the same parent as the cloner
const CLONE_PARENT

// Same thread group?
const CLONE_THREAD

// New mount namespace group
const CLONE_NEWNS

// share system V SEM_UNDO semantics
const CLONE_SYSVSEM

// create a new TLS for the child
const CLONE_SETTLS

// set the TID in the parent
const CLONE_PARENT_SETTID

// clear the TID in the child
const CLONE_CHILD_CLEARTID

// Unused, ignored
const CLONE_DETACHED

// set if the tracing process can't force CLONE_PTRACE on this clone
const CLONE_UNTRACED

// set the TID in the child
const CLONE_CHILD_SETTID

// New cgroup namespace
const CLONE_NEWCGROUP

// New utsname namespace
const CLONE_NEWUTS

// New ipc namespace
const CLONE_NEWIPC

// New user namespace
const CLONE_NEWUSER

// New pid namespace
const CLONE_NEWPID

// New network namespace
const CLONE_NEWNET

// Clone io context
const CLONE_IO

// Clear any signal handler and reset to SIG_DFL.
const CLONE_CLEAR_SIGHAND

// Clone into a specific cgroup given the right permissions.
const CLONE_INTO_CGROUP

// New time namespace
const CLONE_NEWTIME

// SysProcIDMap holds Container ID to Host ID mappings used for User Namespaces in Linux. See user_namespaces(7).
type SysProcIDMap struct{}

  // Container ID.
  ContainerID int

  // Host ID.
  HostID int

  // Size.
  Size int

// Sys proc attribute representation used by `syscall`. Inspect `Chroot`, `Credential`, `Ptrace` and `Setsid` on the resulting value.
type SysProcAttr struct{}

  // Chroot.
  Chroot string

  // Credential.
  Credential *Credential

  // Ptrace tells the child to call ptrace(PTRACE_TRACEME). Call runtime.LockOSThread before starting a process with this set, and don't call UnlockOSThread until done with PtraceSyscall calls.
  Ptrace bool

  // Create session.
  Setsid bool

  // Setpgid sets the process group ID of the child to Pgid, or, if Pgid == 0, to the new child's process ID.
  Setpgid bool

  // Setctty sets the controlling terminal of the child to file descriptor Ctty. Ctty must be a descriptor number in the child process: an index into ProcAttr.Files. This is only meaningful if Setsid is true.
  Setctty bool

  // Detach fd 0 from controlling terminal.
  Noctty bool

  // Controlling TTY fd.
  Ctty int

  // Foreground places the child process group in the foreground. This implies Setpgid. The Ctty field must be set to the descriptor of the controlling TTY. Unlike Setctty, in this case Ctty must be a descriptor number in the parent process.
  Foreground bool

  // Child's process group ID if Setpgid.
  Pgid int

  // Pdeathsig, if non-zero, is a signal that the kernel will send to the child process when the creating thread dies. Note that the signal is sent on thread termination, which may happen before process termination. There are more details at https://go.dev/issue/27505.
  Pdeathsig Signal

  // Flags for clone calls.
  Cloneflags uintptr

  // Flags for unshare calls.
  Unshareflags uintptr

  // User ID mappings for user namespaces.
  UidMappings []SysProcIDMap

  // Group ID mappings for user namespaces.
  GidMappings []SysProcIDMap

  // GidMappingsEnableSetgroups enabling setgroups syscall. If false, then setgroups syscall will be disabled for the child process. This parameter is no-op if GidMappings == nil. Otherwise for unprivileged users this should be set to false for mappings work.
  GidMappingsEnableSetgroups bool

  // Ambient capabilities.
  AmbientCaps []uintptr

  // Whether to make use of the CgroupFD field.
  UseCgroupFD bool

  // File descriptor of a cgroup to put the new process into.
  CgroupFD int

  // PidFD, if not nil, is used to store the pidfd of a child, if the functionality is supported by the kernel, or -1. Note *PidFD is changed only if the process starts successfully.
  PidFD *int

// ForkLock is used to synchronize creation of new file descriptors with fork.
var ForkLock sync.RWMutex

// StringSlicePtr converts a slice of strings to a slice of pointers to NUL-terminated byte arrays. If any string contains a NUL byte this function panics instead of returning an error.
func StringSlicePtr(ss []string) []*byte

// SlicePtrFromStrings converts a slice of strings to a slice of pointers to NUL-terminated byte arrays. If any string contains a NUL byte, it returns (nil, [EINVAL]).
func SlicePtrFromStrings(ss []string) ([]*byte, error)

// Invoke the operating system’s `closeonexec` operation. [API reference](https://pkg.go.dev/syscall#CloseOnExec).
func CloseOnExec(fd int)

// Invoke the operating system’s `setnonblock` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#SetNonblock).
func SetNonblock(fd int, nonblocking bool) (err error)

// Credential holds user and group identities to be assumed by a child process started by [StartProcess].
type Credential struct{}

  // User ID.
  Uid uint32

  // Group ID.
  Gid uint32

  // Supplementary group IDs.
  Groups []uint32

  // If true, don't set supplementary groups
  NoSetGroups bool

// ProcAttr holds attributes that will be applied to a new process started by [StartProcess].
type ProcAttr struct{}

  // Current working directory.
  Dir string

  // Environment.
  Env []string

  // File descriptors.
  Files []uintptr

  // Sys in the kernel’s `ProcAttr` structure. The layout follows the target architecture’s ABI.
  Sys *SysProcAttr

// Combination of fork and exec, careful to be thread safe.
func ForkExec(argv0 string, argv []string, attr *ProcAttr) (pid int, err error)

// StartProcess wraps [ForkExec] for package os.
func StartProcess(argv0 string, argv []string, attr *ProcAttr) (pid int, handle uintptr, err error)

// Exec invokes the execve(2) system call.
func Exec(argv0 string, argv []string, envv []string) (err error)

// FcntlFlock performs a fcntl syscall for the [F_GETLK], [F_SETLK] or [F_SETLKW] command.
func FcntlFlock(fd uintptr, cmd int, lk *Flock_t) error

// Deprecated: Use golang.org/x/net/bpf instead.
func LsfStmt(code, k int) *SockFilter

// Deprecated: Use golang.org/x/net/bpf instead.
func LsfJump(code, k, jt, jf int) *SockFilter

// Deprecated: Use golang.org/x/net/bpf instead.
func LsfSocket(ifindex, proto int) (int, error)

// Deprecated: Use golang.org/x/net/bpf instead.
func SetLsfPromisc(name string, m bool) error

// Deprecated: Use golang.org/x/net/bpf instead.
func AttachLsf(fd int, i []SockFilter) error

// Deprecated: Use golang.org/x/net/bpf instead.
func DetachLsf(fd int) error

// A RawConn is a raw network connection.
type RawConn struct{}

  // Control invokes f on the underlying connection's file descriptor or handle. The file descriptor fd is guaranteed to remain valid while f executes but not after f returns.
  func (v RawConn) Control(f func(fd uintptr)) error

  // Read invokes f on the underlying connection's file descriptor or handle; f is expected to try to read from the file descriptor. If f returns true, Read returns. Otherwise Read blocks waiting for the connection to be ready for reading and tries again repeatedly. The file descriptor is guaranteed to remain valid while f executes but not after f returns.
  func (v RawConn) Read(f func(fd uintptr) (done bool)) error

  // Write is like Read but for writing.
  func (v RawConn) Write(f func(fd uintptr) (done bool)) error

// Conn is implemented by some types in the net and os packages to provide access to the underlying file descriptor or handle.
type Conn struct{}

  // SyscallConn returns a raw network connection.
  func (v Conn) SyscallConn() (RawConn, error)

// NetlinkRouteRequest represents a request message to receive routing and link states from the kernel.
type NetlinkRouteRequest struct{}

  // Metadata preceding the payload. Inspect its type and length before decoding the body.
  Header NlMsghdr

  // Data in the kernel’s `NetlinkRouteRequest` structure. Use the target platform’s definition when interpreting this value.
  Data RtGenmsg

// NetlinkRIB returns routing information base, as known as RIB, which consists of network facility information, states and parameters.
func NetlinkRIB(proto, family int) ([]byte, error)

// NetlinkMessage represents a netlink message.
type NetlinkMessage struct{}

  // Metadata preceding the payload. Inspect its type and length before decoding the body.
  Header NlMsghdr

  // Data in the kernel’s `NetlinkMessage` structure. The layout follows the target architecture’s ABI.
  Data []byte

// ParseNetlinkMessage parses b as an array of netlink messages and returns the slice containing the NetlinkMessage structures.
func ParseNetlinkMessage(b []byte) ([]NetlinkMessage, error)

// NetlinkRouteAttr represents a netlink route attribute.
type NetlinkRouteAttr struct{}

  // Attribute in the kernel’s `NetlinkRouteAttr` structure. Use the target platform’s definition when interpreting this value.
  Attr RtAttr

  // Value in the kernel’s `NetlinkRouteAttr` structure. The layout follows the target architecture’s ABI.
  Value []byte

// ParseNetlinkRouteAttr parses m's payload as an array of netlink route attributes and returns the slice containing the NetlinkRouteAttr structures.
func ParseNetlinkRouteAttr(m *NetlinkMessage) ([]NetlinkRouteAttr, error)

// Invoke the operating system’s `setrlimit` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setrlimit).
func Setrlimit(resource int, rlim *Rlimit) error

// UnixCredentials encodes credentials into a socket control message for sending to another process. This can be used for authentication.
func UnixCredentials(ucred *Ucred) []byte

// ParseUnixCredentials decodes a socket control message that contains credentials in a Ucred structure. To receive such a message, the SO_PASSCRED option must be enabled on the socket.
func ParseUnixCredentials(m *SocketControlMessage) (*Ucred, error)

// CmsgLen returns the value to store in the Len field of the [Cmsghdr] structure, taking into account any necessary alignment.
func CmsgLen(datalen int) int

// CmsgSpace returns the number of bytes an ancillary element with payload of the passed data length occupies.
func CmsgSpace(datalen int) int

// SocketControlMessage represents a socket control message.
type SocketControlMessage struct{}

  // Metadata preceding the payload. Inspect its type and length before decoding the body.
  Header Cmsghdr

  // Data in the kernel’s `SocketControlMessage` structure. The layout follows the target architecture’s ABI.
  Data []byte

// ParseSocketControlMessage parses b as an array of socket control messages.
func ParseSocketControlMessage(b []byte) ([]SocketControlMessage, error)

// UnixRights encodes a set of open file descriptors into a socket control message for sending to another process.
func UnixRights(fds ...int) []byte

// ParseUnixRights decodes a socket control message that contains an integer array of open file descriptors from another process.
func ParseUnixRights(m *SocketControlMessage) ([]int, error)

// StringByteSlice converts a string to a NUL-terminated []byte, If s contains a NUL byte this function panics instead of returning an error.
func StringByteSlice(s string) []byte

// ByteSliceFromString returns a NUL-terminated slice of bytes containing the text of s. If s contains a NUL byte at any location, it returns (nil, [EINVAL]).
func ByteSliceFromString(s string) ([]byte, error)

// StringBytePtr returns a pointer to a NUL-terminated array of bytes. If s contains a NUL byte this function panics instead of returning an error.
func StringBytePtr(s string) *byte

// BytePtrFromString returns a pointer to a NUL-terminated array of bytes containing the text of s. If s contains a NUL byte at any location, it returns (nil, [EINVAL]).
func BytePtrFromString(s string) (*byte, error)

// Timespec is an invented structure on Windows, but here for consistency with the syscall package for other operating systems.
type Timespec struct{}

  // Unix returns the time stored in ts as seconds plus nanoseconds.
  func (v Timespec) Unix() (sec int64, nsec int64)

  // Nano returns the time stored in ts as nanoseconds.
  func (v Timespec) Nano() int64

  // Whole seconds of the timestamp or duration. Combine with the fractional field for higher precision.
  Sec int64

  // Fractional part expressed in nanoseconds. One second contains one billion nanoseconds.
  Nsec int64

// Invented values to support what package os expects.
type Timeval struct{}

  // Unix returns the time stored in tv as seconds plus nanoseconds.
  func (v Timeval) Unix() (sec int64, nsec int64)

  // Nano returns the time stored in tv as nanoseconds.
  func (v Timeval) Nano() int64

  // Whole seconds of the timestamp or duration. Combine with the fractional field for higher precision.
  Sec int64

  // Fractional part expressed in microseconds. One second contains one million microseconds.
  Usec int64

// Getpagesize returns the underlying system's memory page size.
func Getpagesize() int

// Exit causes the current program to exit with the given status code. Conventionally, code zero indicates success, non-zero an error. The program terminates immediately; deferred functions are not run. For portability, the status code should be in the range [0, 125].
func Exit(code int)

// Invoke the operating system’s `rawsyscall` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#RawSyscall).
func RawSyscall(trap, a1, a2, a3 uintptr) (r1, r2 uintptr, err Errno)

// Invoke the operating system’s `rawsyscall6` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#RawSyscall6).
func RawSyscall6(trap, a1, a2, a3, a4, a5, a6 uintptr) (r1, r2 uintptr, err Errno)

// Indirect system call. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Syscall).
func Syscall(trap, a1, a2, a3 uintptr) (r1, r2 uintptr, err Errno)

// Invoke the operating system’s `syscall6` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Syscall6).
func Syscall6(trap, a1, a2, a3, a4, a5, a6 uintptr) (r1, r2 uintptr, err Errno)

// Check user's permissions for a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Access).
func Access(path string, mode uint32) (err error)

// Change permissions of a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Chmod).
func Chmod(path string, mode uint32) (err error)

// Change ownership of a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Chown).
func Chown(path string, uid int, gid int) (err error)

// Invoke the operating system’s `creat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Creat).
func Creat(path string, mode uint32) (fd int, err error)

// Invoke the operating system’s `epollcreate` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#EpollCreate).
func EpollCreate(size int) (fd int, err error)

// Invoke the operating system’s `faccessat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Faccessat).
func Faccessat(dirfd int, path string, mode uint32, flags int) (err error)

// Invoke the operating system’s `fchmodat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fchmodat).
func Fchmodat(dirfd int, path string, mode uint32, flags int) error

// Make a new name for a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Link).
func Link(oldpath string, newpath string) (err error)

// Create a directory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mkdir).
func Mkdir(path string, mode uint32) (err error)

// Create a special or ordinary file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mknod).
func Mknod(path string, mode uint32, dev int) (err error)

// Open and possibly create a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Open).
func Open(path string, mode int, perm uint32) (fd int, err error)

// Invoke the operating system’s `openat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Openat).
func Openat(dirfd int, path string, flags int, mode uint32) (fd int, err error)

// Create pipe. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Pipe).
func Pipe(p []int) error

// Invoke the operating system’s `pipe2` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Pipe2).
func Pipe2(p []int, flags int) error

// Readlink returns the destination of the named symbolic link.
func Readlink(path string, buf []byte) (n int, err error)

// Change the name or location of a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Rename).
func Rename(oldpath string, newpath string) (err error)

// Delete a directory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Rmdir).
func Rmdir(path string) error

// Make a new name for a file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Symlink).
func Symlink(oldpath string, newpath string) (err error)

// Delete a name and possibly the file it refers to. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Unlink).
func Unlink(path string) error

// Invoke the operating system’s `unlinkat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Unlinkat).
func Unlinkat(dirfd int, path string) error

// Invoke the operating system’s `utimes` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Utimes).
func Utimes(path string, tv []Timeval) (err error)

// Invoke the operating system’s `utimesnano` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#UtimesNano).
func UtimesNano(path string, ts []Timespec) (err error)

// Invoke the operating system’s `futimesat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Futimesat).
func Futimesat(dirfd int, path string, tv []Timeval) (err error)

// Invoke the operating system’s `futimes` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Futimes).
func Futimes(fd int, tv []Timeval) (err error)

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `true`.
const ImplementsGetwd

// Invoke the operating system’s `getwd` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Getwd).
func Getwd() (wd string, err error)

// Get/set list of supplementary group IDs. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getgroups).
func Getgroups() (gids []int, err error)

// Invoke the operating system’s `setgroups` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setgroups).
func Setgroups(gids []int) (err error)

// Wait status representation used by `syscall`. Pass to `syscall.Wait4()`.
type WaitStatus struct{}

  // Inspect the wait status for exited. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#Exited).
  func (v WaitStatus) Exited() bool

  // Inspect the wait status for signaled. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#Signaled).
  func (v WaitStatus) Signaled() bool

  // Inspect the wait status for stopped. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#Stopped).
  func (v WaitStatus) Stopped() bool

  // Inspect the wait status for continued. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#Continued).
  func (v WaitStatus) Continued() bool

  // Inspect the wait status for core dump. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#CoreDump).
  func (v WaitStatus) CoreDump() bool

  // Inspect the wait status for exit status. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#ExitStatus).
  func (v WaitStatus) ExitStatus() int

  // Inspect the wait status for signal. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#Signal).
  func (v WaitStatus) Signal() Signal

  // Inspect the wait status for stop signal. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#StopSignal).
  func (v WaitStatus) StopSignal() Signal

  // Inspect the wait status for trap cause. Test `Exited` or `Signaled` before reading the corresponding code. [Go reference](https://pkg.go.dev/syscall#TrapCause).
  func (v WaitStatus) TrapCause() int

// Wait for process to change state, BSD style. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Wait4).
func Wait4(pid int, wstatus *WaitStatus, options int, rusage *Rusage) (wpid int, err error)

// Invoke the operating system’s `mkfifo` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Mkfifo).
func Mkfifo(path string, mode uint32) (err error)

// Sockaddr linklayer representation used by `syscall`. Inspect `Protocol`, `Ifindex`, `Hatype` and `Pkttype` on the resulting value.
type SockaddrLinklayer struct{}

  // Protocol in the kernel’s `SockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Protocol uint16

  // Interface index identifying the network device in the current namespace.
  Ifindex int

  // Hatype in the kernel’s `SockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Hatype uint16

  // Pkttype in the kernel’s `SockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Pkttype uint8

  // Halen in the kernel’s `SockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Halen uint8

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr [8]byte

// Sockaddr netlink representation used by `syscall`. Inspect `Family`, `Pad`, `Pid` and `Groups` on the resulting value.
type SockaddrNetlink struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Reserved space preserving the binary layout of `SockaddrNetlink`. Leave this field at its zero value.
  Pad uint16

  // Process identifier associated with this record.
  Pid uint32

  // Groups in the kernel’s `SockaddrNetlink` structure. Use the target platform’s definition when interpreting this value.
  Groups uint32

// Accept a connection on a socket. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Accept).
func Accept(fd int) (nfd int, sa Sockaddr, err error)

// Invoke the operating system’s `accept4` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Accept4).
func Accept4(fd int, flags int) (nfd int, sa Sockaddr, err error)

// Get socket name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getsockname).
func Getsockname(fd int) (sa Sockaddr, err error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptInet4Addr).
func GetsockoptInet4Addr(fd, level, opt int) (value [4]byte, err error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptIPMreq).
func GetsockoptIPMreq(fd, level, opt int) (*IPMreq, error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptIPMreqn).
func GetsockoptIPMreqn(fd, level, opt int) (*IPMreqn, error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptIPv6Mreq).
func GetsockoptIPv6Mreq(fd, level, opt int) (*IPv6Mreq, error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptIPv6MTUInfo).
func GetsockoptIPv6MTUInfo(fd, level, opt int) (*IPv6MTUInfo, error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptICMPv6Filter).
func GetsockoptICMPv6Filter(fd, level, opt int) (*ICMPv6Filter, error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptUcred).
func GetsockoptUcred(fd, level, opt int) (*Ucred, error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptIPMreqn).
func SetsockoptIPMreqn(fd, level, opt int, mreq *IPMreqn) (err error)

// BindToDevice binds the socket associated with fd to device.
func BindToDevice(fd int, device string) (err error)

// Access the platform-specific process tracing API for `PeekText`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtracePeekText).
func PtracePeekText(pid int, addr uintptr, out []byte) (count int, err error)

// Access the platform-specific process tracing API for `PeekData`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtracePeekData).
func PtracePeekData(pid int, addr uintptr, out []byte) (count int, err error)

// Access the platform-specific process tracing API for `PokeText`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtracePokeText).
func PtracePokeText(pid int, addr uintptr, data []byte) (count int, err error)

// Access the platform-specific process tracing API for `PokeData`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtracePokeData).
func PtracePokeData(pid int, addr uintptr, data []byte) (count int, err error)

// Access the platform-specific process tracing API for `GetRegs`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceGetRegs).
func PtraceGetRegs(pid int, regsout *PtraceRegs) (err error)

// Access the platform-specific process tracing API for `SetRegs`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceSetRegs).
func PtraceSetRegs(pid int, regs *PtraceRegs) (err error)

// Access the platform-specific process tracing API for `SetOptions`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceSetOptions).
func PtraceSetOptions(pid int, options int) (err error)

// Access the platform-specific process tracing API for `GetEventMsg`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceGetEventMsg).
func PtraceGetEventMsg(pid int) (msg uint, err error)

// Access the platform-specific process tracing API for `Cont`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceCont).
func PtraceCont(pid int, signal int) (err error)

// Access the platform-specific process tracing API for `Syscall`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceSyscall).
func PtraceSyscall(pid int, signal int) (err error)

// Access the platform-specific process tracing API for `SingleStep`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceSingleStep).
func PtraceSingleStep(pid int) (err error)

// Access the platform-specific process tracing API for `Attach`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceAttach).
func PtraceAttach(pid int) (err error)

// Access the platform-specific process tracing API for `Detach`. Availability and permissions vary by system. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#PtraceDetach).
func PtraceDetach(pid int) (err error)

// Reboot or enable/disable Ctrl-Alt-Del. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Reboot).
func Reboot(cmd int) (err error)

// Invoke the operating system’s `readdirent` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#ReadDirent).
func ReadDirent(fd int, buf []byte) (n int, err error)

// Mount filesystem. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mount).
func Mount(source string, target string, fstype string, flags uintptr, data string) (err error)

// Invoke the operating system’s `getpgrp` operation. [API reference](https://pkg.go.dev/syscall#Getpgrp).
func Getpgrp() (pid int)

// AllThreadsSyscall performs a syscall on each OS thread of the Go runtime. It first invokes the syscall on one thread. Should that invocation fail, it returns immediately with the error status. Otherwise, it invokes the syscall on all of the remaining threads in parallel. It will terminate the program if it observes any invoked syscall's return value differs from that of the first invocation.
func AllThreadsSyscall(trap, a1, a2, a3 uintptr) (r1, r2 uintptr, err Errno)

// AllThreadsSyscall6 is like [AllThreadsSyscall], but extended to six arguments.
func AllThreadsSyscall6(trap, a1, a2, a3, a4, a5, a6 uintptr) (r1, r2 uintptr, err Errno)

// Invoke the operating system’s `setegid` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setegid).
func Setegid(egid int) (err error)

// Set effective user or group ID. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Seteuid).
func Seteuid(euid int) (err error)

// Set group identity. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setgid).
func Setgid(gid int) (err error)

// Invoke the operating system’s `setregid` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setregid).
func Setregid(rgid, egid int) (err error)

// Invoke the operating system’s `setresgid` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setresgid).
func Setresgid(rgid, egid, sgid int) (err error)

// Set real, effective, and saved user or group ID. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setresuid).
func Setresuid(ruid, euid, suid int) (err error)

// Set real and/or effective user or group ID. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setreuid).
func Setreuid(ruid, euid int) (err error)

// Set user identity. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setuid).
func Setuid(uid int) (err error)

// Map or unmap files or devices into memory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mmap).
func Mmap(fd int, offset int64, length int, prot int, flags int) (data []byte, err error)

// Invoke the operating system’s `munmap` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Munmap).
func Munmap(b []byte) (err error)

// Get/set resource limits. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getrlimit).
func Getrlimit(resource int, rlim *Rlimit) (err error)

// Get file status. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Stat).
func Stat(path string, stat *Stat_t) (err error)

// Invoke the operating system’s `lchown` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Lchown).
func Lchown(path string, uid int, gid int) (err error)

// Invoke the operating system’s `lstat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Lstat).
func Lstat(path string, stat *Stat_t) (err error)

// Get / set time. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Gettimeofday).
func Gettimeofday(tv *Timeval) (err error)

// Get time in seconds. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Time).
func Time(t *Time_t) (tt Time_t, err error)

// Register structures
type PtraceRegs struct{}

  // Invoke the operating system’s `pc` operation. [API reference](https://pkg.go.dev/syscall#PC).
  func (v PtraceRegs) PC() uint64

  // Invoke the operating system’s `setpc` operation. [API reference](https://pkg.go.dev/syscall#SetPC).
  func (v PtraceRegs) SetPC(pc uint64)

  // Saved `R15` register in the processor state for the target architecture.
  R15 uint64

  // Saved `R14` register in the processor state for the target architecture.
  R14 uint64

  // Saved `R13` register in the processor state for the target architecture.
  R13 uint64

  // Saved `R12` register in the processor state for the target architecture.
  R12 uint64

  // Saved `RBP` register in the processor state for the target architecture.
  Rbp uint64

  // Saved `RBX` register in the processor state for the target architecture.
  Rbx uint64

  // Saved `R11` register in the processor state for the target architecture.
  R11 uint64

  // Saved `R10` register in the processor state for the target architecture.
  R10 uint64

  // Saved `R9` register in the processor state for the target architecture.
  R9 uint64

  // Saved `R8` register in the processor state for the target architecture.
  R8 uint64

  // Saved `RAX` register in the processor state for the target architecture.
  Rax uint64

  // Saved `RCX` register in the processor state for the target architecture.
  Rcx uint64

  // Saved `RDX` register in the processor state for the target architecture.
  Rdx uint64

  // Saved `RSI` register in the processor state for the target architecture.
  Rsi uint64

  // Saved `RDI` register in the processor state for the target architecture.
  Rdi uint64

  // Saved `ORIG RAX` register in the processor state for the target architecture.
  Orig_rax uint64

  // Saved `RIP` register in the processor state for the target architecture.
  Rip uint64

  // Saved `CS` register in the processor state for the target architecture.
  Cs uint64

  // Saved `EFLAGS` register in the processor state for the target architecture.
  Eflags uint64

  // Saved `RSP` register in the processor state for the target architecture.
  Rsp uint64

  // Saved `SS` register in the processor state for the target architecture.
  Ss uint64

  // Saved `FS BASE` register in the processor state for the target architecture.
  Fs_base uint64

  // Saved `GS BASE` register in the processor state for the target architecture.
  Gs_base uint64

  // Saved `DS` register in the processor state for the target architecture.
  Ds uint64

  // Saved `ES` register in the processor state for the target architecture.
  Es uint64

  // Saved `FS` register in the processor state for the target architecture.
  Fs uint64

  // Saved `GS` register in the processor state for the target architecture.
  Gs uint64

// Iovec representation used by `syscall`. Inspect `SetLen`, `Base` and `Len` on the resulting value.
type Iovec struct{}

  // Invoke the operating system’s `setlen` operation. [API reference](https://pkg.go.dev/syscall#SetLen).
  func (v Iovec) SetLen(length int)

  // Base in the kernel’s `Iovec` structure. The layout follows the target architecture’s ABI.
  Base *byte

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint64

// Msghdr representation used by `syscall`. Inspect `SetControllen`, `Name`, `Namelen` and `Pad_cgo_0` on the resulting value.
type Msghdr struct{}

  // Invoke the operating system’s `setcontrollen` operation. [API reference](https://pkg.go.dev/syscall#SetControllen).
  func (v Msghdr) SetControllen(length int)

  // Name in the kernel’s `Msghdr` structure. The layout follows the target architecture’s ABI.
  Name *byte

  // Namelen in the kernel’s `Msghdr` structure. Use the target platform’s definition when interpreting this value.
  Namelen uint32

  // Reserved space preserving the binary layout of `Msghdr`. Leave this field at its zero value.
  Pad_cgo_0 [4]byte

  // Pointer to the vector of buffers used for scatter/gather I/O.
  Iov *Iovec

  // Number of entries in the buffer vector.
  Iovlen uint64

  // Control in the kernel’s `Msghdr` structure. The layout follows the target architecture’s ABI.
  Control *byte

  // Size of the ancillary data area in bytes.
  Controllen uint64

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags int32

  // Reserved space preserving the binary layout of `Msghdr`. Leave this field at its zero value.
  Pad_cgo_1 [4]byte

// Cmsghdr representation used by `syscall`. Inspect `SetLen`, `Len`, `Level` and `Type` on the resulting value.
type Cmsghdr struct{}

  // Invoke the operating system’s `setlen` operation. [API reference](https://pkg.go.dev/syscall#SetLen).
  func (v Cmsghdr) SetLen(length int)

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint64

  // Level in the kernel’s `Cmsghdr` structure. Use the target platform’s definition when interpreting this value.
  Level int32

  // Type in the kernel’s `Cmsghdr` structure. Use the target platform’s definition when interpreting this value.
  Type int32

// File descriptor inherited for standard input. Read it through `os.Stdin` when an `*os.File` is more convenient.
var Stdin

// File descriptor inherited for standard output. Use `os.Stdout` for the file interface.
var Stdout

// File descriptor inherited for diagnostics. Use `os.Stderr` for the file interface.
var Stderr

// An Errno is an unsigned number describing an error condition. It implements the error interface. The zero Errno is by convention a non-error, so code to convert from Errno to error should use:
type Errno struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v Errno) Error() string

  // Invoke the operating system’s `is` operation. [API reference](https://pkg.go.dev/syscall#Is).
  func (v Errno) Is(target error) bool

  // Invoke the operating system’s `temporary` operation. [API reference](https://pkg.go.dev/syscall#Temporary).
  func (v Errno) Temporary() bool

  // Invoke the operating system’s `timeout` operation. [API reference](https://pkg.go.dev/syscall#Timeout).
  func (v Errno) Timeout() bool

// A Signal is a number describing a process signal. It implements the [os.Signal] interface.
type Signal struct{}

  // ANSI C signal handling. [Go reference](https://pkg.go.dev/syscall#Signal).
  func (v Signal) Signal()

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Signal) String() string

// Read from a file descriptor. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Read).
func Read(fd int, p []byte) (n int, err error)

// Write to a file descriptor. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Write).
func Write(fd int, p []byte) (n int, err error)

// Read from or write to a file descriptor at a given offset. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Pread).
func Pread(fd int, p []byte, offset int64) (n int, err error)

// Invoke the operating system’s `pwrite` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Pwrite).
func Pwrite(fd int, p []byte, offset int64) (n int, err error)

// For testing: clients can set this flag to force creation of IPv6 sockets to return [EAFNOSUPPORT].
var SocketDisableIPv6 bool

// Sockaddr representation used by `syscall`. Pass to `syscall.Bind()` and `syscall.Connect()`.
type Sockaddr struct{}

// Sockaddr inet4 representation used by `syscall`. Inspect `Port` and `Addr` on the resulting value.
type SockaddrInet4 struct{}

  // Transport port number paired with the address.
  Port int

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr [4]byte

// Sockaddr inet6 representation used by `syscall`. Inspect `Port`, `ZoneId` and `Addr` on the resulting value.
type SockaddrInet6 struct{}

  // Transport port number paired with the address.
  Port int

  // Zone ID in the kernel’s `SockaddrInet6` structure. Use the target platform’s definition when interpreting this value.
  ZoneId uint32

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr [16]byte

// Sockaddr unix representation used by `syscall`. Inspect `Name` on the resulting value.
type SockaddrUnix struct{}

  // Name in the kernel’s `SockaddrUnix` structure. Use the target platform’s definition when interpreting this value.
  Name string

// Bind a name to a socket. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Bind).
func Bind(fd int, sa Sockaddr) (err error)

// Initiate a connection on a socket. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Connect).
func Connect(fd int, sa Sockaddr) (err error)

// Get name of connected peer socket. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getpeername).
func Getpeername(fd int) (sa Sockaddr, err error)

// Read a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#GetsockoptInt).
func GetsockoptInt(fd, level, opt int) (value int, err error)

// Invoke the operating system’s `recvfrom` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Recvfrom).
func Recvfrom(fd int, p []byte, flags int) (n int, from Sockaddr, err error)

// Invoke the operating system’s `recvmsg` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Recvmsg).
func Recvmsg(fd int, p, oob []byte, flags int) (n, oobn int, recvflags int, from Sockaddr, err error)

// Invoke the operating system’s `sendmsg` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Sendmsg).
func Sendmsg(fd int, p, oob []byte, to Sockaddr, flags int) (err error)

// Invoke the operating system’s `sendmsgn` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#SendmsgN).
func SendmsgN(fd int, p, oob []byte, to Sockaddr, flags int) (n int, err error)

// Invoke the operating system’s `sendto` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Sendto).
func Sendto(fd int, p []byte, flags int, to Sockaddr) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptByte).
func SetsockoptByte(fd, level, opt int, value byte) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptInt).
func SetsockoptInt(fd, level, opt int, value int) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptInet4Addr).
func SetsockoptInet4Addr(fd, level, opt int, value [4]byte) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptIPMreq).
func SetsockoptIPMreq(fd, level, opt int, mreq *IPMreq) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptIPv6Mreq).
func SetsockoptIPv6Mreq(fd, level, opt int, mreq *IPv6Mreq) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptICMPv6Filter).
func SetsockoptICMPv6Filter(fd, level, opt int, filter *ICMPv6Filter) error

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptLinger).
func SetsockoptLinger(fd, level, opt int, l *Linger) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptString).
func SetsockoptString(fd, level, opt int, s string) (err error)

// Update a socket option for the given protocol level and option name. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#SetsockoptTimeval).
func SetsockoptTimeval(fd, level, opt int, tv *Timeval) (err error)

// Create an endpoint for communication. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Socket).
func Socket(domain, typ, proto int) (fd int, err error)

// Create a pair of connected sockets. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Socketpair).
func Socketpair(domain, typ, proto int) (fd [2]int, err error)

// Sendfile copies up to count bytes from file descriptor infd to file descriptor outfd.
func Sendfile(outfd int, infd int, offset *int64, count int) (written int, err error)

// TimespecToNsec returns the time stored in ts as nanoseconds.
func TimespecToNsec(ts Timespec) int64

// NsecToTimespec converts a number of nanoseconds into a [Timespec].
func NsecToTimespec(nsec int64) Timespec

// TimevalToNsec returns the time stored in tv as nanoseconds.
func TimevalToNsec(tv Timeval) int64

// NsecToTimeval converts a number of nanoseconds into a [Timeval].
func NsecToTimeval(nsec int64) Timeval

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x26`.
const AF_ALG

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x5`.
const AF_APPLETALK

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x12`.
const AF_ASH

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x8`.
const AF_ATMPVC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x14`.
const AF_ATMSVC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x3`.
const AF_AX25

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1f`.
const AF_BLUETOOTH

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x7`.
const AF_BRIDGE

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x25`.
const AF_CAIF

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1d`.
const AF_CAN

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xc`.
const AF_DECnet

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x13`.
const AF_ECONET

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1`.
const AF_FILE

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x24`.
const AF_IEEE802154

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x2`.
const AF_INET

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xa`.
const AF_INET6

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x4`.
const AF_IPX

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x17`.
const AF_IRDA

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x22`.
const AF_ISDN

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x20`.
const AF_IUCV

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xf`.
const AF_KEY

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1a`.
const AF_LLC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1`.
const AF_LOCAL

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x27`.
const AF_MAX

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xd`.
const AF_NETBEUI

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x10`.
const AF_NETLINK

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x6`.
const AF_NETROM

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x11`.
const AF_PACKET

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x23`.
const AF_PHONET

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x18`.
const AF_PPPOX

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x15`.
const AF_RDS

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xb`.
const AF_ROSE

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x10`.
const AF_ROUTE

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x21`.
const AF_RXRPC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0xe`.
const AF_SECURITY

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x16`.
const AF_SNA

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1e`.
const AF_TIPC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x1`.
const AF_UNIX

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x0`.
const AF_UNSPEC

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x19`.
const AF_WANPIPE

// Address family for the domain argument of `syscall.Socket`. On linux/amd64 its value is `0x9`.
const AF_X25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x108`.
const ARPHRD_ADAPT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const ARPHRD_APPLETLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const ARPHRD_ARCNET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30d`.
const ARPHRD_ASH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const ARPHRD_ATM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const ARPHRD_AX25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x307`.
const ARPHRD_BIF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const ARPHRD_CHAOS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x201`.
const ARPHRD_CISCO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x101`.
const ARPHRD_CSLIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x103`.
const ARPHRD_CSLIP6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x205`.
const ARPHRD_DDCMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const ARPHRD_DLCI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30e`.
const ARPHRD_ECONET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const ARPHRD_EETHER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const ARPHRD_ETHER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1b`.
const ARPHRD_EUI64

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x311`.
const ARPHRD_FCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x313`.
const ARPHRD_FCFABRIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x312`.
const ARPHRD_FCPL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x310`.
const ARPHRD_FCPP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x306`.
const ARPHRD_FDDI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x302`.
const ARPHRD_FRAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x201`.
const ARPHRD_HDLC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30c`.
const ARPHRD_HIPPI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x110`.
const ARPHRD_HWX25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const ARPHRD_IEEE1394

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const ARPHRD_IEEE802

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x321`.
const ARPHRD_IEEE80211

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x322`.
const ARPHRD_IEEE80211_PRISM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x323`.
const ARPHRD_IEEE80211_RADIOTAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x324`.
const ARPHRD_IEEE802154

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x325`.
const ARPHRD_IEEE802154_PHY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x320`.
const ARPHRD_IEEE802_TR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const ARPHRD_INFINIBAND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x309`.
const ARPHRD_IPDDP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30a`.
const ARPHRD_IPGRE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30f`.
const ARPHRD_IRDA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x204`.
const ARPHRD_LAPB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x305`.
const ARPHRD_LOCALTLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x304`.
const ARPHRD_LOOPBACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x17`.
const ARPHRD_METRICOM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const ARPHRD_NETROM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfffe`.
const ARPHRD_NONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30b`.
const ARPHRD_PIMREG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const ARPHRD_PPP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const ARPHRD_PRONET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x206`.
const ARPHRD_RAWHDLC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10e`.
const ARPHRD_ROSE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x104`.
const ARPHRD_RSRVD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x308`.
const ARPHRD_SIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x303`.
const ARPHRD_SKIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const ARPHRD_SLIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x102`.
const ARPHRD_SLIP6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x300`.
const ARPHRD_TUNNEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x301`.
const ARPHRD_TUNNEL6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff`.
const ARPHRD_VOID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10f`.
const ARPHRD_X25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const BPF_A

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const BPF_ABS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_ADD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const BPF_ALU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x50`.
const BPF_AND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const BPF_B

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30`.
const BPF_DIV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const BPF_H

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_IMM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const BPF_IND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_JA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const BPF_JEQ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30`.
const BPF_JGE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const BPF_JGT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const BPF_JMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const BPF_JSET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_K

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_LD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const BPF_LDX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const BPF_LEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x60`.
const BPF_LSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const BPF_MAJOR_VERSION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const BPF_MAXINSNS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x60`.
const BPF_MEM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const BPF_MEMWORDS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const BPF_MINOR_VERSION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const BPF_MISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa0`.
const BPF_MSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const BPF_MUL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const BPF_NEG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const BPF_OR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const BPF_RET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x70`.
const BPF_RSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const BPF_ST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const BPF_STX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const BPF_SUB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_TAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const BPF_TXA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const BPF_W

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const BPF_X

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const DT_BLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const DT_CHR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const DT_DIR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const DT_FIFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const DT_LNK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const DT_REG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const DT_SOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const DT_UNKNOWN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const DT_WHT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const EPOLLERR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `-0x80000000`.
const EPOLLET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const EPOLLHUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const EPOLLIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const EPOLLMSG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const EPOLLONESHOT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const EPOLLOUT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const EPOLLPRI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const EPOLLRDBAND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const EPOLLRDHUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const EPOLLRDNORM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const EPOLLWRBAND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const EPOLLWRNORM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000`.
const EPOLL_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const EPOLL_CTL_ADD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const EPOLL_CTL_DEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const EPOLL_CTL_MOD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const EPOLL_NONBLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x88f7`.
const ETH_P_1588

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8100`.
const ETH_P_8021Q

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const ETH_P_802_2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const ETH_P_802_3

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80f3`.
const ETH_P_AARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const ETH_P_ALL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x88a2`.
const ETH_P_AOE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const ETH_P_ARCNET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x806`.
const ETH_P_ARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x809b`.
const ETH_P_ATALK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8884`.
const ETH_P_ATMFATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x884c`.
const ETH_P_ATMMPOA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const ETH_P_AX25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8ff`.
const ETH_P_BPQ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf7`.
const ETH_P_CAIF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const ETH_P_CAN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const ETH_P_CONTROL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6006`.
const ETH_P_CUST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const ETH_P_DDCMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6000`.
const ETH_P_DEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6005`.
const ETH_P_DIAG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6001`.
const ETH_P_DNA_DL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6002`.
const ETH_P_DNA_RC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6003`.
const ETH_P_DNA_RT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1b`.
const ETH_P_DSA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const ETH_P_ECONET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xdada`.
const ETH_P_EDSA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8906`.
const ETH_P_FCOE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8914`.
const ETH_P_FIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const ETH_P_HDLC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf6`.
const ETH_P_IEEE802154

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa00`.
const ETH_P_IEEEPUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa01`.
const ETH_P_IEEEPUPAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const ETH_P_IP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x86dd`.
const ETH_P_IPV6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8137`.
const ETH_P_IPX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x17`.
const ETH_P_IRDA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6004`.
const ETH_P_LAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x886c`.
const ETH_P_LINK_CTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const ETH_P_LOCALTALK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x60`.
const ETH_P_LOOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const ETH_P_MOBITEX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8848`.
const ETH_P_MPLS_MC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8847`.
const ETH_P_MPLS_UC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x888e`.
const ETH_P_PAE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8808`.
const ETH_P_PAUSE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf5`.
const ETH_P_PHONET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const ETH_P_PPPTALK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8863`.
const ETH_P_PPP_DISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const ETH_P_PPP_MP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8864`.
const ETH_P_PPP_SES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const ETH_P_PUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x201`.
const ETH_P_PUPAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8035`.
const ETH_P_RARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6007`.
const ETH_P_SCA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8809`.
const ETH_P_SLOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const ETH_P_SNAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6558`.
const ETH_P_TEB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x88ca`.
const ETH_P_TIPC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const ETH_P_TRAILER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const ETH_P_TR_802_2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const ETH_P_WAN_PPP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x883e`.
const ETH_P_WCCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x805`.
const ETH_P_X25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const FD_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const FD_SETSIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const F_DUPFD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x406`.
const F_DUPFD_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const F_EXLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const F_GETFD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const F_GETFL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x401`.
const F_GETLEASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const F_GETLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const F_GETLK64

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const F_GETOWN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const F_GETOWN_EX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x408`.
const F_GETPIPE_SZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const F_GETSIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const F_LOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x402`.
const F_NOTIFY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const F_OK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const F_RDLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const F_SETFD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const F_SETFL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const F_SETLEASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const F_SETLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const F_SETLK64

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const F_SETLKW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const F_SETLKW64

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const F_SETOWN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const F_SETOWN_EX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x407`.
const F_SETPIPE_SZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const F_SETSIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const F_SHLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const F_TEST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const F_TLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const F_ULOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const F_UNLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const F_WRLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const ICMPV6_FILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IFA_F_DADFAILED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const IFA_F_DEPRECATED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IFA_F_HOMEADDRESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IFA_F_NODAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IFA_F_OPTIMISTIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const IFA_F_PERMANENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFA_F_SECONDARY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFA_F_TEMPORARY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const IFA_F_TENTATIVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IFA_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const IFF_ALLMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const IFF_AUTOMEDIA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IFF_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IFF_DEBUG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const IFF_DYNAMIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IFF_LOOPBACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const IFF_MASTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const IFF_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const IFF_NOARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const IFF_NOTRAILERS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const IFF_NO_PI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const IFF_ONE_QUEUE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IFF_POINTOPOINT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const IFF_PORTSEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const IFF_PROMISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const IFF_RUNNING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const IFF_SLAVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IFF_TAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFF_TUN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const IFF_TUN_EXCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFF_UP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const IFF_VNET_HDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IFNAMSIZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IN_ACCESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfff`.
const IN_ALL_EVENTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IN_ATTRIB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffffff`.
const IN_CLASSA_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const IN_CLASSA_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff000000`.
const IN_CLASSA_NET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const IN_CLASSA_NSHIFT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff`.
const IN_CLASSB_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const IN_CLASSB_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff0000`.
const IN_CLASSB_NET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IN_CLASSB_NSHIFT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const IN_CLASSC_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffffff00`.
const IN_CLASSC_NET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IN_CLASSC_NSHIFT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000`.
const IN_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const IN_CLOSE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IN_CLOSE_NOWRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IN_CLOSE_WRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const IN_CREATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const IN_DELETE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const IN_DELETE_SELF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000000`.
const IN_DONT_FOLLOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000000`.
const IN_EXCL_UNLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const IN_IGNORED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const IN_ISDIR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7f`.
const IN_LOOPBACKNET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000000`.
const IN_MASK_ADD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IN_MODIFY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc0`.
const IN_MOVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const IN_MOVED_FROM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const IN_MOVED_TO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const IN_MOVE_SELF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const IN_NONBLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000000`.
const IN_ONESHOT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000000`.
const IN_ONLYDIR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const IN_OPEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const IN_Q_OVERFLOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const IN_UNMOUNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x33`.
const IPPROTO_AH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6c`.
const IPPROTO_COMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const IPPROTO_DCCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3c`.
const IPPROTO_DSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IPPROTO_EGP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x62`.
const IPPROTO_ENCAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x32`.
const IPPROTO_ESP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2c`.
const IPPROTO_FRAGMENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2f`.
const IPPROTO_GRE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IPPROTO_HOPOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IPPROTO_ICMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3a`.
const IPPROTO_ICMPV6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const IPPROTO_IDP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IPPROTO_IGMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IPPROTO_IP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IPPROTO_IPIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x29`.
const IPPROTO_IPV6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5c`.
const IPPROTO_MTP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3b`.
const IPPROTO_NONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x67`.
const IPPROTO_PIM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const IPPROTO_PUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const IPPROTO_RAW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2b`.
const IPPROTO_ROUTING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2e`.
const IPPROTO_RSVP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x84`.
const IPPROTO_SCTP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const IPPROTO_TCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const IPPROTO_TP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const IPPROTO_UDP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x88`.
const IPPROTO_UDPLITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IPV6_2292DSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IPV6_2292HOPLIMIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IPV6_2292HOPOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IPV6_2292PKTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const IPV6_2292PKTOPTIONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const IPV6_2292RTHDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IPV6_ADDRFORM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IPV6_ADD_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const IPV6_AUTHHDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IPV6_CHECKSUM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const IPV6_DROP_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3b`.
const IPV6_DSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x34`.
const IPV6_HOPLIMIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x36`.
const IPV6_HOPOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x22`.
const IPV6_IPSEC_POLICY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1b`.
const IPV6_JOIN_ANYCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IPV6_JOIN_GROUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const IPV6_LEAVE_ANYCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const IPV6_LEAVE_GROUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const IPV6_MTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x17`.
const IPV6_MTU_DISCOVER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const IPV6_MULTICAST_HOPS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const IPV6_MULTICAST_IF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const IPV6_MULTICAST_LOOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const IPV6_NEXTHOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x32`.
const IPV6_PKTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IPV6_PMTUDISC_DO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IPV6_PMTUDISC_DONT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IPV6_PMTUDISC_PROBE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IPV6_PMTUDISC_WANT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3a`.
const IPV6_RECVDSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const IPV6_RECVERR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x33`.
const IPV6_RECVHOPLIMIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x35`.
const IPV6_RECVHOPOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x31`.
const IPV6_RECVPKTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x38`.
const IPV6_RECVRTHDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x42`.
const IPV6_RECVTCLASS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const IPV6_ROUTER_ALERT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x39`.
const IPV6_RTHDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x37`.
const IPV6_RTHDRDSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IPV6_RTHDR_LOOSE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IPV6_RTHDR_STRICT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IPV6_RTHDR_TYPE_0

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3b`.
const IPV6_RXDSTOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x36`.
const IPV6_RXHOPOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x43`.
const IPV6_TCLASS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IPV6_UNICAST_HOPS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const IPV6_V6ONLY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x23`.
const IPV6_XFRM_POLICY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x23`.
const IP_ADD_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x27`.
const IP_ADD_SOURCE_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x26`.
const IP_BLOCK_SOURCE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IP_DEFAULT_MULTICAST_LOOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IP_DEFAULT_MULTICAST_TTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const IP_DF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x24`.
const IP_DROP_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x28`.
const IP_DROP_SOURCE_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const IP_FREEBIND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IP_HDRINCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IP_IPSEC_POLICY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff`.
const IP_MAXPACKET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IP_MAX_MEMBERSHIPS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const IP_MF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const IP_MINTTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x29`.
const IP_MSFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x240`.
const IP_MSS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const IP_MTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const IP_MTU_DISCOVER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const IP_MULTICAST_IF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x22`.
const IP_MULTICAST_LOOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const IP_MULTICAST_TTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1fff`.
const IP_OFFMASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IP_OPTIONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IP_ORIGDSTADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const IP_PASSSEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IP_PKTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const IP_PKTOPTIONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const IP_PMTUDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IP_PMTUDISC_DO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IP_PMTUDISC_DONT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IP_PMTUDISC_PROBE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IP_PMTUDISC_WANT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const IP_RECVERR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const IP_RECVOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IP_RECVORIGDSTADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IP_RECVRETOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const IP_RECVTOS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const IP_RECVTTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IP_RETOPTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const IP_RF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const IP_ROUTER_ALERT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IP_TOS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const IP_TRANSPARENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IP_TTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x25`.
const IP_UNBLOCK_SOURCE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const IP_XFRM_POLICY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const LINUX_REBOOT_CMD_CAD_OFF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x89abcdef`.
const LINUX_REBOOT_CMD_CAD_ON

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xcdef0123`.
const LINUX_REBOOT_CMD_HALT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x45584543`.
const LINUX_REBOOT_CMD_KEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4321fedc`.
const LINUX_REBOOT_CMD_POWER_OFF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1234567`.
const LINUX_REBOOT_CMD_RESTART

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa1b2c3d4`.
const LINUX_REBOOT_CMD_RESTART2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd000fce2`.
const LINUX_REBOOT_CMD_SW_SUSPEND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfee1dead`.
const LINUX_REBOOT_MAGIC1

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x28121969`.
const LINUX_REBOOT_MAGIC2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const LOCK_EX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const LOCK_NB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const LOCK_SH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const LOCK_UN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const MADV_DOFORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const MADV_DONTFORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MADV_DONTNEED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const MADV_HUGEPAGE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x64`.
const MADV_HWPOISON

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const MADV_MERGEABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const MADV_NOHUGEPAGE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const MADV_NORMAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MADV_RANDOM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const MADV_REMOVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MADV_SEQUENTIAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const MADV_UNMERGEABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const MADV_WILLNEED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const MAP_32BIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const MAP_ANON

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const MAP_ANONYMOUS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const MAP_DENYWRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const MAP_EXECUTABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const MAP_FILE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const MAP_FIXED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const MAP_GROWSDOWN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000`.
const MAP_HUGETLB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const MAP_LOCKED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const MAP_NONBLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const MAP_NORESERVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const MAP_POPULATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MAP_PRIVATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MAP_SHARED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000`.
const MAP_STACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const MAP_TYPE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MCL_CURRENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MCL_FUTURE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MNT_DETACH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MNT_EXPIRE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MNT_FORCE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const MSG_CMSG_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const MSG_CONFIRM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const MSG_CTRUNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MSG_DONTROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const MSG_DONTWAIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const MSG_EOR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const MSG_ERRQUEUE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000000`.
const MSG_FASTOPEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const MSG_FIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const MSG_MORE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const MSG_NOSIGNAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MSG_OOB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MSG_PEEK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const MSG_PROXY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const MSG_RST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const MSG_SYN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const MSG_TRUNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MSG_TRYHARD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const MSG_WAITALL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const MSG_WAITFORONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const MS_ACTIVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MS_ASYNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const MS_BIND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const MS_DIRSYNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MS_INVALIDATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800000`.
const MS_I_VERSION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400000`.
const MS_KERNMOUNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const MS_MANDLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff0000`.
const MS_MGC_MSK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc0ed0000`.
const MS_MGC_VAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const MS_MOVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const MS_NOATIME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MS_NODEV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const MS_NODIRATIME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const MS_NOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const MS_NOSUID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `-0x80000000`.
const MS_NOUSER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const MS_POSIXACL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000`.
const MS_PRIVATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const MS_RDONLY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const MS_REC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200000`.
const MS_RELATIME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const MS_REMOUNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800051`.
const MS_RMT_MASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100000`.
const MS_SHARED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const MS_SILENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000`.
const MS_SLAVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000000`.
const MS_STRICTATIME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const MS_SYNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const MS_SYNCHRONOUS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000`.
const MS_UNBINDABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const NAME_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const NETLINK_ADD_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const NETLINK_AUDIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NETLINK_BROADCAST_ERROR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const NETLINK_CONNECTOR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const NETLINK_DNRTMSG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const NETLINK_DROP_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const NETLINK_ECRYPTFS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const NETLINK_FIB_LOOKUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const NETLINK_FIREWALL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const NETLINK_GENERIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NETLINK_INET_DIAG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const NETLINK_IP6_FW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const NETLINK_ISCSI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const NETLINK_KOBJECT_UEVENT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const NETLINK_NETFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const NETLINK_NFLOG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const NETLINK_NO_ENOBUFS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const NETLINK_PKTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const NETLINK_ROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const NETLINK_SCSITRANSPORT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const NETLINK_SELINUX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const NETLINK_UNUSED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const NETLINK_USERSOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const NETLINK_XFRM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NLA_ALIGNTO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const NLA_F_NESTED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const NLA_F_NET_BYTEORDER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NLA_HDRLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NLMSG_ALIGNTO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const NLMSG_DONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const NLMSG_ERROR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const NLMSG_HDRLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const NLMSG_MIN_TYPE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const NLMSG_NOOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NLMSG_OVERRUN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const NLM_F_ACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const NLM_F_APPEND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const NLM_F_ATOMIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const NLM_F_CREATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x300`.
const NLM_F_DUMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const NLM_F_ECHO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const NLM_F_EXCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const NLM_F_MATCH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const NLM_F_MULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const NLM_F_REPLACE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const NLM_F_REQUEST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const NLM_F_ROOT

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x3`.
const O_ACCMODE

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x400`.
const O_APPEND

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x2000`.
const O_ASYNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x80000`.
const O_CLOEXEC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x40`.
const O_CREAT

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x4000`.
const O_DIRECT

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x10000`.
const O_DIRECTORY

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x1000`.
const O_DSYNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x80`.
const O_EXCL

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x101000`.
const O_FSYNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x0`.
const O_LARGEFILE

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x800`.
const O_NDELAY

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x40000`.
const O_NOATIME

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x100`.
const O_NOCTTY

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x20000`.
const O_NOFOLLOW

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x800`.
const O_NONBLOCK

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x0`.
const O_RDONLY

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x2`.
const O_RDWR

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x101000`.
const O_RSYNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x101000`.
const O_SYNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x200`.
const O_TRUNC

// File open flag. Combine compatible flags with `|` when calling `syscall.Open`. On linux/amd64 its value is `0x1`.
const O_WRONLY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PACKET_ADD_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PACKET_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PACKET_DROP_MEMBERSHIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const PACKET_FASTROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PACKET_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const PACKET_LOOPBACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PACKET_MR_ALLMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PACKET_MR_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PACKET_MR_PROMISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PACKET_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PACKET_OTHERHOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const PACKET_OUTGOING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PACKET_RECV_OUTPUT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const PACKET_RX_RING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const PACKET_STATISTICS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PRIO_PGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PRIO_PROCESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PRIO_USER

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x4`.
const PROT_EXEC

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x1000000`.
const PROT_GROWSDOWN

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x2000000`.
const PROT_GROWSUP

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x0`.
const PROT_NONE

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x1`.
const PROT_READ

// Page protection flag for a memory mapping. Combine compatible flags with `|`. On linux/amd64 its value is `0x2`.
const PROT_WRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const PR_CAPBSET_DROP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x17`.
const PR_CAPBSET_READ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PR_ENDIAN_BIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_ENDIAN_LITTLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_ENDIAN_PPC_LITTLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_FPEMU_NOPRINT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_FPEMU_SIGFPE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_FP_EXC_ASYNC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PR_FP_EXC_DISABLED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const PR_FP_EXC_DIV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100000`.
const PR_FP_EXC_INV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_FP_EXC_NONRECOV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000`.
const PR_FP_EXC_OVF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PR_FP_EXC_PRECISE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000`.
const PR_FP_EXC_RES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const PR_FP_EXC_SW_ENABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000`.
const PR_FP_EXC_UND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PR_GET_DUMPABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const PR_GET_ENDIAN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const PR_GET_FPEMU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const PR_GET_FPEXC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const PR_GET_KEEPCAPS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const PR_GET_NAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_GET_PDEATHSIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const PR_GET_SECCOMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1b`.
const PR_GET_SECUREBITS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1e`.
const PR_GET_TIMERSLACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const PR_GET_TIMING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const PR_GET_TSC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const PR_GET_UNALIGN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const PR_MCE_KILL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PR_MCE_KILL_CLEAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_MCE_KILL_DEFAULT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_MCE_KILL_EARLY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x22`.
const PR_MCE_KILL_GET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PR_MCE_KILL_LATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_MCE_KILL_SET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const PR_SET_DUMPABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const PR_SET_ENDIAN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const PR_SET_FPEMU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const PR_SET_FPEXC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const PR_SET_KEEPCAPS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const PR_SET_NAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_SET_PDEATHSIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x59616d61`.
const PR_SET_PTRACER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const PR_SET_SECCOMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const PR_SET_SECUREBITS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const PR_SET_TIMERSLACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const PR_SET_TIMING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const PR_SET_TSC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const PR_SET_UNALIGN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1f`.
const PR_TASK_PERF_EVENTS_DISABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const PR_TASK_PERF_EVENTS_ENABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PR_TIMING_STATISTICAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_TIMING_TIMESTAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_TSC_ENABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_TSC_SIGSEGV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PR_UNALIGN_NOPRINT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PR_UNALIGN_SIGBUS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1e`.
const PTRACE_ARCH_PRCTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const PTRACE_ATTACH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const PTRACE_CONT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const PTRACE_DETACH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PTRACE_EVENT_CLONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const PTRACE_EVENT_EXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const PTRACE_EVENT_EXIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PTRACE_EVENT_FORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PTRACE_EVENT_VFORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const PTRACE_EVENT_VFORK_DONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4201`.
const PTRACE_GETEVENTMSG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const PTRACE_GETFPREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const PTRACE_GETFPXREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const PTRACE_GETREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4204`.
const PTRACE_GETREGSET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4202`.
const PTRACE_GETSIGINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const PTRACE_GET_THREAD_AREA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const PTRACE_KILL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const PTRACE_OLDSETOPTIONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7f`.
const PTRACE_O_MASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const PTRACE_O_TRACECLONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const PTRACE_O_TRACEEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const PTRACE_O_TRACEEXIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PTRACE_O_TRACEFORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PTRACE_O_TRACESYSGOOD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const PTRACE_O_TRACEVFORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const PTRACE_O_TRACEVFORKDONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const PTRACE_PEEKDATA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const PTRACE_PEEKTEXT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const PTRACE_PEEKUSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const PTRACE_POKEDATA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const PTRACE_POKETEXT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const PTRACE_POKEUSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const PTRACE_SETFPREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const PTRACE_SETFPXREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4200`.
const PTRACE_SETOPTIONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const PTRACE_SETREGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4205`.
const PTRACE_SETREGSET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4203`.
const PTRACE_SETSIGINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const PTRACE_SET_THREAD_AREA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const PTRACE_SINGLEBLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const PTRACE_SINGLESTEP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const PTRACE_SYSCALL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1f`.
const PTRACE_SYSEMU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const PTRACE_SYSEMU_SINGLESTEP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const PTRACE_TRACEME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RLIMIT_AS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RLIMIT_CORE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RLIMIT_CPU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RLIMIT_DATA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RLIMIT_FSIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const RLIMIT_NOFILE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RLIMIT_STACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `-0x1`.
const RLIM_INFINITY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTAX_ADVMSS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const RTAX_CWND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const RTAX_FEATURES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTAX_FEATURE_ALLFRAG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTAX_FEATURE_ECN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTAX_FEATURE_SACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTAX_FEATURE_TIMESTAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const RTAX_HOPLIMIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTAX_INITCWND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const RTAX_INITRWND

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTAX_LOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const RTAX_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTAX_MTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RTAX_REORDERING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const RTAX_RTO_MIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTAX_RTT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const RTAX_RTTVAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const RTAX_SSTHRESH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RTAX_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RTAX_WINDOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTA_ALIGNTO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTA_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000000`.
const RTCF_DIRECTSRC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000000`.
const RTCF_DOREDIRECT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000000`.
const RTCF_LOG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400000`.
const RTCF_MASQ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800000`.
const RTCF_NAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200000`.
const RTCF_VALVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf8000000`.
const RTF_ADDRCLASSMASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000`.
const RTF_ADDRCONF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000`.
const RTF_ALLONLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000000`.
const RTF_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000000`.
const RTF_CACHE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10000`.
const RTF_DEFAULT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTF_DYNAMIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000000`.
const RTF_FLOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTF_GATEWAY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTF_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const RTF_INTERFACE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const RTF_IRTT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100000`.
const RTF_LINKRT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000000`.
const RTF_LOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const RTF_MODIFIED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const RTF_MSS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const RTF_MTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000000`.
const RTF_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000000`.
const RTF_NAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const RTF_NOFORWARD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200000`.
const RTF_NONEXTHOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const RTF_NOPMTUDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000000`.
const RTF_POLICY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTF_REINSTATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const RTF_REJECT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const RTF_STATIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const RTF_THROW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTF_UP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const RTF_WINDOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const RTF_XRESOLVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTM_BASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x31`.
const RTM_DELACTION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const RTM_DELADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x49`.
const RTM_DELADDRLABEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const RTM_DELLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const RTM_DELNEIGH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x25`.
const RTM_DELQDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const RTM_DELROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const RTM_DELRULE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x29`.
const RTM_DELTCLASS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2d`.
const RTM_DELTFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const RTM_F_CLONED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const RTM_F_EQUALIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const RTM_F_NOTIFY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const RTM_F_PREFIX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x32`.
const RTM_GETACTION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const RTM_GETADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4a`.
const RTM_GETADDRLABEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3e`.
const RTM_GETANYCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4e`.
const RTM_GETDCB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const RTM_GETLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3a`.
const RTM_GETMULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1e`.
const RTM_GETNEIGH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x42`.
const RTM_GETNEIGHTBL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x26`.
const RTM_GETQDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const RTM_GETROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x22`.
const RTM_GETRULE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2a`.
const RTM_GETTCLASS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2e`.
const RTM_GETTFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4f`.
const RTM_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30`.
const RTM_NEWACTION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const RTM_NEWADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x48`.
const RTM_NEWADDRLABEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTM_NEWLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x44`.
const RTM_NEWNDUSEROPT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const RTM_NEWNEIGH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const RTM_NEWNEIGHTBL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x34`.
const RTM_NEWPREFIX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x24`.
const RTM_NEWQDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const RTM_NEWROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const RTM_NEWRULE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x28`.
const RTM_NEWTCLASS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2c`.
const RTM_NEWTFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTM_NR_FAMILIES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const RTM_NR_MSGTYPES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4f`.
const RTM_SETDCB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const RTM_SETLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x43`.
const RTM_SETNEIGHTBL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTNH_ALIGNTO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTNH_F_DEAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTNH_F_ONLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTNH_F_PERVASIVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTN_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const RTPROT_BIRD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RTPROT_BOOT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const RTPROT_DHCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const RTPROT_DNROUTED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTPROT_GATED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTPROT_KERNEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const RTPROT_MRT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const RTPROT_NTK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RTPROT_RA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTPROT_REDIRECT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTPROT_STATIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RTPROT_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const RTPROT_XORP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTPROT_ZEBRA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfd`.
const RT_CLASS_DEFAULT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const RT_CLASS_LOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfe`.
const RT_CLASS_MAIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const RT_CLASS_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RT_CLASS_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `-0x1`.
const RUSAGE_CHILDREN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RUSAGE_SELF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RUSAGE_THREAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const SCM_CREDENTIALS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SCM_RIGHTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const SCM_TIMESTAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x25`.
const SCM_TIMESTAMPING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x23`.
const SCM_TIMESTAMPNS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const SHUT_RD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const SHUT_RDWR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SHUT_WR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8980`.
const SIOCADDDLCI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8931`.
const SIOCADDMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x890b`.
const SIOCADDRT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8905`.
const SIOCATMARK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8953`.
const SIOCDARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8981`.
const SIOCDELDLCI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8932`.
const SIOCDELMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x890c`.
const SIOCDELRT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x89f0`.
const SIOCDEVPRIVATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8936`.
const SIOCDIFADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8960`.
const SIOCDRARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8954`.
const SIOCGARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8915`.
const SIOCGIFADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8940`.
const SIOCGIFBR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8919`.
const SIOCGIFBRDADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8912`.
const SIOCGIFCONF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8938`.
const SIOCGIFCOUNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8917`.
const SIOCGIFDSTADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8925`.
const SIOCGIFENCAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8913`.
const SIOCGIFFLAGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8927`.
const SIOCGIFHWADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8933`.
const SIOCGIFINDEX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8970`.
const SIOCGIFMAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891f`.
const SIOCGIFMEM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891d`.
const SIOCGIFMETRIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8921`.
const SIOCGIFMTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8910`.
const SIOCGIFNAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891b`.
const SIOCGIFNETMASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8935`.
const SIOCGIFPFLAGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8929`.
const SIOCGIFSLAVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8942`.
const SIOCGIFTXQLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8904`.
const SIOCGPGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8961`.
const SIOCGRARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8906`.
const SIOCGSTAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8907`.
const SIOCGSTAMPNS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x89e0`.
const SIOCPROTOPRIVATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x890d`.
const SIOCRTMSG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8955`.
const SIOCSARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8916`.
const SIOCSIFADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8941`.
const SIOCSIFBR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891a`.
const SIOCSIFBRDADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8918`.
const SIOCSIFDSTADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8926`.
const SIOCSIFENCAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8914`.
const SIOCSIFFLAGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8924`.
const SIOCSIFHWADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8937`.
const SIOCSIFHWBROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8911`.
const SIOCSIFLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8971`.
const SIOCSIFMAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8920`.
const SIOCSIFMEM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891e`.
const SIOCSIFMETRIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8922`.
const SIOCSIFMTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8923`.
const SIOCSIFNAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x891c`.
const SIOCSIFNETMASK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8934`.
const SIOCSIFPFLAGS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8930`.
const SIOCSIFSLAVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8943`.
const SIOCSIFTXQLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8902`.
const SIOCSPGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8962`.
const SIOCSRARP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000`.
const SOCK_CLOEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const SOCK_DCCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const SOCK_DGRAM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const SOCK_NONBLOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const SOCK_PACKET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const SOCK_RAW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const SOCK_RDM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const SOCK_SEQPACKET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SOCK_STREAM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x109`.
const SOL_AAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x108`.
const SOL_ATM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x105`.
const SOL_DECNET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3a`.
const SOL_ICMPV6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const SOL_IP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x29`.
const SOL_IPV6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10a`.
const SOL_IRDA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x107`.
const SOL_PACKET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const SOL_RAW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SOL_SOCKET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const SOL_TCP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x106`.
const SOL_X25

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const SOMAXCONN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1e`.
const SO_ACCEPTCONN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1a`.
const SO_ATTACH_FILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x19`.
const SO_BINDTODEVICE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const SO_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const SO_BSDCOMPAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SO_DEBUG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1b`.
const SO_DETACH_FILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x27`.
const SO_DOMAIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const SO_DONTROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const SO_ERROR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const SO_KEEPALIVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const SO_LINGER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x24`.
const SO_MARK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const SO_NO_CHECK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const SO_OOBINLINE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SO_PASSCRED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x22`.
const SO_PASSSEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const SO_PEERCRED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const SO_PEERNAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1f`.
const SO_PEERSEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SO_PRIORITY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x26`.
const SO_PROTOCOL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SO_RCVBUF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x21`.
const SO_RCVBUFFORCE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const SO_RCVLOWAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const SO_RCVTIMEO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const SO_REUSEADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x28`.
const SO_RXQ_OVFL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x16`.
const SO_SECURITY_AUTHENTICATION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x18`.
const SO_SECURITY_ENCRYPTION_NETWORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x17`.
const SO_SECURITY_ENCRYPTION_TRANSPORT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const SO_SNDBUF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const SO_SNDBUFFORCE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const SO_SNDLOWAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x15`.
const SO_SNDTIMEO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const SO_TIMESTAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x25`.
const SO_TIMESTAMPING

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x23`.
const SO_TIMESTAMPNS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const SO_TYPE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const S_BLKSIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const S_IEXEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6000`.
const S_IFBLK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const S_IFCHR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const S_IFDIR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const S_IFIFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa000`.
const S_IFLNK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf000`.
const S_IFMT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const S_IFREG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc000`.
const S_IFSOCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const S_IREAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const S_IRGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const S_IROTH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const S_IRUSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x38`.
const S_IRWXG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const S_IRWXO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c0`.
const S_IRWXU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const S_ISGID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const S_ISUID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const S_ISVTX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const S_IWGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const S_IWOTH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const S_IWRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const S_IWUSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const S_IXGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const S_IXOTH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const S_IXUSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const TCIFLUSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const TCIOFLUSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const TCOFLUSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const TCP_CONGESTION

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const TCP_CORK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const TCP_DEFER_ACCEPT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const TCP_INFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const TCP_KEEPCNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const TCP_KEEPIDLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const TCP_KEEPINTVL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const TCP_LINGER2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const TCP_MAXSEG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffff`.
const TCP_MAXWIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const TCP_MAX_WINSHIFT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const TCP_MD5SIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x50`.
const TCP_MD5SIG_MAXKEYLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const TCP_MSS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const TCP_NODELAY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const TCP_QUICKACK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const TCP_SYNCNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const TCP_WINDOW_CLAMP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5428`.
const TIOCCBRK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541d`.
const TIOCCONS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x540c`.
const TIOCEXCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80045432`.
const TIOCGDEV

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5424`.
const TIOCGETD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x545d`.
const TIOCGICOUNT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5456`.
const TIOCGLCKTRMIOS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x540f`.
const TIOCGPGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80045430`.
const TIOCGPTN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x542e`.
const TIOCGRS485

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541e`.
const TIOCGSERIAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5429`.
const TIOCGSID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5419`.
const TIOCGSOFTCAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5413`.
const TIOCGWINSZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541b`.
const TIOCINQ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541c`.
const TIOCLINUX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5417`.
const TIOCMBIC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5416`.
const TIOCMBIS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5415`.
const TIOCMGET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x545c`.
const TIOCMIWAIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5418`.
const TIOCMSET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const TIOCM_CAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const TIOCM_CD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const TIOCM_CTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const TIOCM_DSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const TIOCM_DTR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const TIOCM_LE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const TIOCM_RI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const TIOCM_RNG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const TIOCM_RTS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const TIOCM_SR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const TIOCM_ST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5422`.
const TIOCNOTTY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x540d`.
const TIOCNXCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5411`.
const TIOCOUTQ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5420`.
const TIOCPKT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const TIOCPKT_DATA

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const TIOCPKT_DOSTOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const TIOCPKT_FLUSHREAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const TIOCPKT_FLUSHWRITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const TIOCPKT_IOCTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const TIOCPKT_NOSTOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const TIOCPKT_START

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const TIOCPKT_STOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5427`.
const TIOCSBRK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x540e`.
const TIOCSCTTY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5453`.
const TIOCSERCONFIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5459`.
const TIOCSERGETLSR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x545a`.
const TIOCSERGETMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5458`.
const TIOCSERGSTRUCT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5454`.
const TIOCSERGWILD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x545b`.
const TIOCSERSETMULTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5455`.
const TIOCSERSWILD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const TIOCSER_TEMT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5423`.
const TIOCSETD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40045436`.
const TIOCSIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5457`.
const TIOCSLCKTRMIOS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5410`.
const TIOCSPGRP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40045431`.
const TIOCSPTLCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x542f`.
const TIOCSRS485

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541f`.
const TIOCSSERIAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x541a`.
const TIOCSSOFTCAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5412`.
const TIOCSTI

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5414`.
const TIOCSWINSZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x401054d5`.
const TUNATTACHFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x401054d6`.
const TUNDETACHFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800454cf`.
const TUNGETFEATURES

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800454d2`.
const TUNGETIFF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800454d3`.
const TUNGETSNDBUF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800454d7`.
const TUNGETVNETHDRSZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454c9`.
const TUNSETDEBUG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454ce`.
const TUNSETGROUP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454ca`.
const TUNSETIFF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454cd`.
const TUNSETLINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454c8`.
const TUNSETNOCSUM

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454d0`.
const TUNSETOFFLOAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454cc`.
const TUNSETOWNER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454cb`.
const TUNSETPERSIST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454d4`.
const TUNSETSNDBUF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454d1`.
const TUNSETTXFILTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400454d8`.
const TUNSETVNETHDRSZ

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40000000`.
const WALL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80000000`.
const WCLONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const WCONTINUED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const WEXITED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const WNOHANG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20000000`.
const WNOTHREAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000000`.
const WNOWAIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const WORDSIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const WSTOPPED

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const WUNTRACED

// Errors
const E2BIG Errno

// Errors
const EACCES Errno

// Errors
const EADDRINUSE Errno

// Errors
const EADDRNOTAVAIL Errno

// Errors
const EADV Errno

// Errors
const EAFNOSUPPORT Errno

// Errors
const EAGAIN Errno

// Errors
const EALREADY Errno

// Errors
const EBADE Errno

// Errors
const EBADF Errno

// Errors
const EBADFD Errno

// Errors
const EBADMSG Errno

// Errors
const EBADR Errno

// Errors
const EBADRQC Errno

// Errors
const EBADSLT Errno

// Errors
const EBFONT Errno

// Errors
const EBUSY Errno

// Errors
const ECANCELED Errno

// Errors
const ECHILD Errno

// Errors
const ECHRNG Errno

// Errors
const ECOMM Errno

// Errors
const ECONNABORTED Errno

// Errors
const ECONNREFUSED Errno

// Errors
const ECONNRESET Errno

// Errors
const EDEADLK Errno

// Errors
const EDEADLOCK Errno

// Errors
const EDESTADDRREQ Errno

// Errors
const EDOM Errno

// Errors
const EDOTDOT Errno

// Errors
const EDQUOT Errno

// Errors
const EEXIST Errno

// Errors
const EFAULT Errno

// Errors
const EFBIG Errno

// Errors
const EHOSTDOWN Errno

// Errors
const EHOSTUNREACH Errno

// Errors
const EIDRM Errno

// Errors
const EILSEQ Errno

// Errors
const EINPROGRESS Errno

// Errors
const EINTR Errno

// Errors
const EINVAL Errno

// Errors
const EIO Errno

// Errors
const EISCONN Errno

// Errors
const EISDIR Errno

// Errors
const EISNAM Errno

// Errors
const EKEYEXPIRED Errno

// Errors
const EKEYREJECTED Errno

// Errors
const EKEYREVOKED Errno

// Errors
const EL2HLT Errno

// Errors
const EL2NSYNC Errno

// Errors
const EL3HLT Errno

// Errors
const EL3RST Errno

// Errors
const ELIBACC Errno

// Errors
const ELIBBAD Errno

// Errors
const ELIBEXEC Errno

// Errors
const ELIBMAX Errno

// Errors
const ELIBSCN Errno

// Errors
const ELNRNG Errno

// Errors
const ELOOP Errno

// Errors
const EMEDIUMTYPE Errno

// Errors
const EMFILE Errno

// Errors
const EMLINK Errno

// Errors
const EMSGSIZE Errno

// Errors
const EMULTIHOP Errno

// Errors
const ENAMETOOLONG Errno

// Errors
const ENAVAIL Errno

// Errors
const ENETDOWN Errno

// Errors
const ENETRESET Errno

// Errors
const ENETUNREACH Errno

// Errors
const ENFILE Errno

// Errors
const ENOANO Errno

// Errors
const ENOBUFS Errno

// Errors
const ENOCSI Errno

// Errors
const ENODATA Errno

// Errors
const ENODEV Errno

// Errors
const ENOENT Errno

// Errors
const ENOEXEC Errno

// Errors
const ENOKEY Errno

// Errors
const ENOLCK Errno

// Errors
const ENOLINK Errno

// Errors
const ENOMEDIUM Errno

// Errors
const ENOMEM Errno

// Errors
const ENOMSG Errno

// Errors
const ENONET Errno

// Errors
const ENOPKG Errno

// Errors
const ENOPROTOOPT Errno

// Errors
const ENOSPC Errno

// Errors
const ENOSR Errno

// Errors
const ENOSTR Errno

// Errors
const ENOSYS Errno

// Errors
const ENOTBLK Errno

// Errors
const ENOTCONN Errno

// Errors
const ENOTDIR Errno

// Errors
const ENOTEMPTY Errno

// Errors
const ENOTNAM Errno

// Errors
const ENOTRECOVERABLE Errno

// Errors
const ENOTSOCK Errno

// Errors
const ENOTSUP Errno

// Errors
const ENOTTY Errno

// Errors
const ENOTUNIQ Errno

// Errors
const ENXIO Errno

// Errors
const EOPNOTSUPP Errno

// Errors
const EOVERFLOW Errno

// Errors
const EOWNERDEAD Errno

// Errors
const EPERM Errno

// Errors
const EPFNOSUPPORT Errno

// Errors
const EPIPE Errno

// Errors
const EPROTO Errno

// Errors
const EPROTONOSUPPORT Errno

// Errors
const EPROTOTYPE Errno

// Errors
const ERANGE Errno

// Errors
const EREMCHG Errno

// Errors
const EREMOTE Errno

// Errors
const EREMOTEIO Errno

// Errors
const ERESTART Errno

// Errors
const ERFKILL Errno

// Errors
const EROFS Errno

// Errors
const ESHUTDOWN Errno

// Errors
const ESOCKTNOSUPPORT Errno

// Errors
const ESPIPE Errno

// Errors
const ESRCH Errno

// Errors
const ESRMNT Errno

// Errors
const ESTALE Errno

// Errors
const ESTRPIPE Errno

// Errors
const ETIME Errno

// Errors
const ETIMEDOUT Errno

// Errors
const ETOOMANYREFS Errno

// Errors
const ETXTBSY Errno

// Errors
const EUCLEAN Errno

// Errors
const EUNATCH Errno

// Errors
const EUSERS Errno

// Errors
const EWOULDBLOCK Errno

// Errors
const EXDEV Errno

// Errors
const EXFULL Errno

// Signals
const SIGABRT Signal

// Signals
const SIGALRM Signal

// Signals
const SIGBUS Signal

// Signals
const SIGCHLD Signal

// Signals
const SIGCLD Signal

// Signals
const SIGCONT Signal

// Signals
const SIGFPE Signal

// Signals
const SIGHUP Signal

// Signals
const SIGILL Signal

// Signals
const SIGINT Signal

// Signals
const SIGIO Signal

// Signals
const SIGIOT Signal

// Signals
const SIGKILL Signal

// Signals
const SIGPIPE Signal

// Signals
const SIGPOLL Signal

// Signals
const SIGPROF Signal

// Signals
const SIGPWR Signal

// Signals
const SIGQUIT Signal

// Signals
const SIGSEGV Signal

// Signals
const SIGSTKFLT Signal

// Signals
const SIGSTOP Signal

// Signals
const SIGSYS Signal

// Signals
const SIGTERM Signal

// Signals
const SIGTRAP Signal

// Signals
const SIGTSTP Signal

// Signals
const SIGTTIN Signal

// Signals
const SIGTTOU Signal

// Signals
const SIGUNUSED Signal

// Signals
const SIGURG Signal

// Signals
const SIGUSR1 Signal

// Signals
const SIGUSR2 Signal

// Signals
const SIGVTALRM Signal

// Signals
const SIGWINCH Signal

// Signals
const SIGXCPU Signal

// Signals
const SIGXFSZ Signal

// Invoke the operating system’s `getcwd` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Getcwd).
func Getcwd(buf []byte) (n int, err error)

// Switch process accounting on or off. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Acct).
func Acct(path string) (err error)

// Tune kernel clock. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Adjtimex).
func Adjtimex(buf *Timex) (state int, err error)

// Change working directory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Chdir).
func Chdir(path string) (err error)

// Change root directory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Chroot).
func Chroot(path string) (err error)

// Close a file descriptor. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Close).
func Close(fd int) (err error)

// Duplicate a file descriptor. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Dup).
func Dup(oldfd int) (fd int, err error)

// Invoke the operating system’s `dup3` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Dup3).
func Dup3(oldfd int, newfd int, flags int) (err error)

// Invoke the operating system’s `epollcreate1` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#EpollCreate1).
func EpollCreate1(flag int) (fd int, err error)

// Invoke the operating system’s `epollctl` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#EpollCtl).
func EpollCtl(epfd int, op int, fd int, event *EpollEvent) (err error)

// Manipulate file space. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Fallocate).
func Fallocate(fd int, mode uint32, off int64, len int64) (err error)

// Invoke the operating system’s `fchdir` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fchdir).
func Fchdir(fd int) (err error)

// Invoke the operating system’s `fchmod` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fchmod).
func Fchmod(fd int, mode uint32) (err error)

// Invoke the operating system’s `fchownat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fchownat).
func Fchownat(dirfd int, path string, uid int, gid int, flags int) (err error)

// Invoke the operating system’s `fdatasync` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fdatasync).
func Fdatasync(fd int) (err error)

// Apply or remove an advisory lock on an open file. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Flock).
func Flock(fd int, how int) (err error)

// Synchronize a file's in-core state with storage device. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Fsync).
func Fsync(fd int) (err error)

// Get directory entries. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getdents).
func Getdents(fd int, buf []byte) (n int, err error)

// Invoke the operating system’s `getpgid` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Getpgid).
func Getpgid(pid int) (pgid int, err error)

// Get process identification. [Go reference](https://pkg.go.dev/syscall#Getpid).
func Getpid() (pid int)

// Invoke the operating system’s `getppid` operation. [API reference](https://pkg.go.dev/syscall#Getppid).
func Getppid() (ppid int)

// Get/set program scheduling priority. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getpriority).
func Getpriority(which int, who int) (prio int, err error)

// Get resource usage. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getrusage).
func Getrusage(who int, rusage *Rusage) (err error)

// Get thread identification. [Go reference](https://pkg.go.dev/syscall#Gettid).
func Gettid() (tid int)

// Retrieve an extended attribute value. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Getxattr).
func Getxattr(path string, attr string, dest []byte) (sz int, err error)

// Invoke the operating system’s `inotifyaddwatch` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#InotifyAddWatch).
func InotifyAddWatch(fd int, pathname string, mask uint32) (watchdesc int, err error)

// Invoke the operating system’s `inotifyinit1` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#InotifyInit1).
func InotifyInit1(flags int) (fd int, err error)

// Invoke the operating system’s `inotifyrmwatch` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#InotifyRmWatch).
func InotifyRmWatch(fd int, watchdesc uint32) (success int, err error)

// Send signal to a process. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Kill).
func Kill(pid int, sig Signal) (err error)

// Invoke the operating system’s `klogctl` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Klogctl).
func Klogctl(typ int, buf []byte) (n int, err error)

// List extended attribute names. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Listxattr).
func Listxattr(path string, dest []byte) (sz int, err error)

// Invoke the operating system’s `mkdirat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Mkdirat).
func Mkdirat(dirfd int, path string, mode uint32) (err error)

// Invoke the operating system’s `mknodat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Mknodat).
func Mknodat(dirfd int, path string, mode uint32, dev int) (err error)

// High-resolution sleep. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Nanosleep).
func Nanosleep(time *Timespec, leftover *Timespec) (err error)

// Invoke the operating system’s `pivotroot` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#PivotRoot).
func PivotRoot(newroot string, putold string) (err error)

// Remove an extended attribute. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Removexattr).
func Removexattr(path string, attr string) (err error)

// Invoke the operating system’s `setdomainname` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setdomainname).
func Setdomainname(p []byte) (err error)

// Invoke the operating system’s `sethostname` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Sethostname).
func Sethostname(p []byte) (err error)

// Set/get process group. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setpgid).
func Setpgid(pid int, pgid int) (err error)

// Creates a session and sets the process group ID. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setsid).
func Setsid() (pid int, err error)

// Invoke the operating system’s `settimeofday` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Settimeofday).
func Settimeofday(tv *Timeval) (err error)

// Invoke the operating system’s `setpriority` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Setpriority).
func Setpriority(which int, who int, prio int) (err error)

// Set an extended attribute value. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setxattr).
func Setxattr(path string, attr string, data []byte, flags int) (err error)

// Commit filesystem caches to disk. [Go reference](https://pkg.go.dev/syscall#Sync).
func Sync()

// Return system information. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Sysinfo).
func Sysinfo(info *Sysinfo_t) (err error)

// Duplicating pipe content. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Tee).
func Tee(rfd int, wfd int, len int, flags int) (n int64, err error)

// Invoke the operating system’s `tgkill` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Tgkill).
func Tgkill(tgid int, tid int, sig Signal) (err error)

// Get process times. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Times).
func Times(tms *Tms) (ticks uintptr, err error)

// Set file mode creation mask. [Go reference](https://pkg.go.dev/syscall#Umask).
func Umask(mask int) (oldmask int)

// Get name and information about current kernel. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Uname).
func Uname(buf *Utsname) (err error)

// Invoke the operating system’s `unmount` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Unmount).
func Unmount(target string, flags int) (err error)

// Disassociate parts of the process execution context. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Unshare).
func Unshare(flags int) (err error)

// Give advice about use of memory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Madvise).
func Madvise(b []byte, advice int) (err error)

// Set protection on a region of memory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mprotect).
func Mprotect(b []byte, prot int) (err error)

// Lock and unlock memory. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Mlock).
func Mlock(b []byte) (err error)

// Invoke the operating system’s `munlock` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Munlock).
func Munlock(b []byte) (err error)

// Invoke the operating system’s `mlockall` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Mlockall).
func Mlockall(flags int) (err error)

// Invoke the operating system’s `munlockall` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Munlockall).
func Munlockall() (err error)

// Invoke the operating system’s `dup2` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Dup2).
func Dup2(oldfd int, newfd int) (err error)

// Invoke the operating system’s `fchown` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fchown).
func Fchown(fd int, uid int, gid int) (err error)

// Invoke the operating system’s `fstat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fstat).
func Fstat(fd int, stat *Stat_t) (err error)

// Invoke the operating system’s `fstatfs` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Fstatfs).
func Fstatfs(fd int, buf *Statfs_t) (err error)

// Invoke the operating system’s `ftruncate` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Ftruncate).
func Ftruncate(fd int, length int64) (err error)

// Invoke the operating system’s `getegid` operation. [API reference](https://pkg.go.dev/syscall#Getegid).
func Getegid() (egid int)

// Invoke the operating system’s `geteuid` operation. [API reference](https://pkg.go.dev/syscall#Geteuid).
func Geteuid() (euid int)

// Get group identity. [Go reference](https://pkg.go.dev/syscall#Getgid).
func Getgid() (gid int)

// Get user identity. [Go reference](https://pkg.go.dev/syscall#Getuid).
func Getuid() (uid int)

// Invoke the operating system’s `inotifyinit` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#InotifyInit).
func InotifyInit() (fd int, err error)

// Set I/O port permissions. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Ioperm).
func Ioperm(from int, num int, on int) (err error)

// Change I/O privilege level. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Iopl).
func Iopl(level int) (err error)

// Listen for connections on a socket. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Listen).
func Listen(s int, n int) (err error)

// Wait for signal. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Pause).
func Pause() (err error)

// Invoke the operating system’s `renameat` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Renameat).
func Renameat(olddirfd int, oldpath string, newdirfd int, newpath string) (err error)

// Invoke the operating system’s `seek` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#Seek).
func Seek(fd int, offset int64, whence int) (off int64, err error)

// Synchronous I/O multiplexing. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Select).
func Select(nfd int, r *FdSet, w *FdSet, e *FdSet, timeout *Timeval) (n int, err error)

// Set group identity used for filesystem checks. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setfsgid).
func Setfsgid(gid int) (err error)

// Set user identity used for filesystem checks. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Setfsuid).
func Setfsuid(uid int) (err error)

// Shut down part of a full-duplex connection. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Shutdown).
func Shutdown(fd int, how int) (err error)

// Splice data to/from a pipe. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Splice).
func Splice(rfd int, roff *int64, wfd int, woff *int64, len int, flags int) (n int64, err error)

// Get filesystem statistics. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Statfs).
func Statfs(path string, buf *Statfs_t) (err error)

// Invoke the operating system’s `syncfilerange` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#SyncFileRange).
func SyncFileRange(fd int, off int64, n int64, flags int) (err error)

// Truncate a file to a specified length. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Truncate).
func Truncate(path string, length int64) (err error)

// Get filesystem statistics. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Ustat).
func Ustat(dev int, ubuf *Ustat_t) (err error)

// Invoke the operating system’s `epollwait` operation. Check the returned error before using output values. [API reference](https://pkg.go.dev/syscall#EpollWait).
func EpollWait(epfd int, events []EpollEvent, msec int) (n int, err error)

// Change file last access and modification times. Check the returned error before using the results. [Go reference](https://pkg.go.dev/syscall#Utime).
func Utime(path string, buf *Utimbuf) (err error)

// System call number for `read`. The number and ABI are target-specific. On linux/amd64 its value is `0`.
const SYS_READ

// System call number for `write`. The number and ABI are target-specific. On linux/amd64 its value is `1`.
const SYS_WRITE

// System call number for `open`. The number and ABI are target-specific. On linux/amd64 its value is `2`.
const SYS_OPEN

// System call number for `close`. The number and ABI are target-specific. On linux/amd64 its value is `3`.
const SYS_CLOSE

// System call number for `stat`. The number and ABI are target-specific. On linux/amd64 its value is `4`.
const SYS_STAT

// System call number for `fstat`. The number and ABI are target-specific. On linux/amd64 its value is `5`.
const SYS_FSTAT

// System call number for `lstat`. The number and ABI are target-specific. On linux/amd64 its value is `6`.
const SYS_LSTAT

// System call number for `poll`. The number and ABI are target-specific. On linux/amd64 its value is `7`.
const SYS_POLL

// System call number for `lseek`. The number and ABI are target-specific. On linux/amd64 its value is `8`.
const SYS_LSEEK

// System call number for `mmap`. The number and ABI are target-specific. On linux/amd64 its value is `9`.
const SYS_MMAP

// System call number for `mprotect`. The number and ABI are target-specific. On linux/amd64 its value is `10`.
const SYS_MPROTECT

// System call number for `munmap`. The number and ABI are target-specific. On linux/amd64 its value is `11`.
const SYS_MUNMAP

// System call number for `brk`. The number and ABI are target-specific. On linux/amd64 its value is `12`.
const SYS_BRK

// System call number for `rt_sigaction`. The number and ABI are target-specific. On linux/amd64 its value is `13`.
const SYS_RT_SIGACTION

// System call number for `rt_sigprocmask`. The number and ABI are target-specific. On linux/amd64 its value is `14`.
const SYS_RT_SIGPROCMASK

// System call number for `rt_sigreturn`. The number and ABI are target-specific. On linux/amd64 its value is `15`.
const SYS_RT_SIGRETURN

// System call number for `ioctl`. The number and ABI are target-specific. On linux/amd64 its value is `16`.
const SYS_IOCTL

// System call number for `pread64`. The number and ABI are target-specific. On linux/amd64 its value is `17`.
const SYS_PREAD64

// System call number for `pwrite64`. The number and ABI are target-specific. On linux/amd64 its value is `18`.
const SYS_PWRITE64

// System call number for `readv`. The number and ABI are target-specific. On linux/amd64 its value is `19`.
const SYS_READV

// System call number for `writev`. The number and ABI are target-specific. On linux/amd64 its value is `20`.
const SYS_WRITEV

// System call number for `access`. The number and ABI are target-specific. On linux/amd64 its value is `21`.
const SYS_ACCESS

// System call number for `pipe`. The number and ABI are target-specific. On linux/amd64 its value is `22`.
const SYS_PIPE

// System call number for `select`. The number and ABI are target-specific. On linux/amd64 its value is `23`.
const SYS_SELECT

// System call number for `sched_yield`. The number and ABI are target-specific. On linux/amd64 its value is `24`.
const SYS_SCHED_YIELD

// System call number for `mremap`. The number and ABI are target-specific. On linux/amd64 its value is `25`.
const SYS_MREMAP

// System call number for `msync`. The number and ABI are target-specific. On linux/amd64 its value is `26`.
const SYS_MSYNC

// System call number for `mincore`. The number and ABI are target-specific. On linux/amd64 its value is `27`.
const SYS_MINCORE

// System call number for `madvise`. The number and ABI are target-specific. On linux/amd64 its value is `28`.
const SYS_MADVISE

// System call number for `shmget`. The number and ABI are target-specific. On linux/amd64 its value is `29`.
const SYS_SHMGET

// System call number for `shmat`. The number and ABI are target-specific. On linux/amd64 its value is `30`.
const SYS_SHMAT

// System call number for `shmctl`. The number and ABI are target-specific. On linux/amd64 its value is `31`.
const SYS_SHMCTL

// System call number for `dup`. The number and ABI are target-specific. On linux/amd64 its value is `32`.
const SYS_DUP

// System call number for `dup2`. The number and ABI are target-specific. On linux/amd64 its value is `33`.
const SYS_DUP2

// System call number for `pause`. The number and ABI are target-specific. On linux/amd64 its value is `34`.
const SYS_PAUSE

// System call number for `nanosleep`. The number and ABI are target-specific. On linux/amd64 its value is `35`.
const SYS_NANOSLEEP

// System call number for `getitimer`. The number and ABI are target-specific. On linux/amd64 its value is `36`.
const SYS_GETITIMER

// System call number for `alarm`. The number and ABI are target-specific. On linux/amd64 its value is `37`.
const SYS_ALARM

// System call number for `setitimer`. The number and ABI are target-specific. On linux/amd64 its value is `38`.
const SYS_SETITIMER

// System call number for `getpid`. The number and ABI are target-specific. On linux/amd64 its value is `39`.
const SYS_GETPID

// System call number for `sendfile`. The number and ABI are target-specific. On linux/amd64 its value is `40`.
const SYS_SENDFILE

// System call number for `socket`. The number and ABI are target-specific. On linux/amd64 its value is `41`.
const SYS_SOCKET

// System call number for `connect`. The number and ABI are target-specific. On linux/amd64 its value is `42`.
const SYS_CONNECT

// System call number for `accept`. The number and ABI are target-specific. On linux/amd64 its value is `43`.
const SYS_ACCEPT

// System call number for `sendto`. The number and ABI are target-specific. On linux/amd64 its value is `44`.
const SYS_SENDTO

// System call number for `recvfrom`. The number and ABI are target-specific. On linux/amd64 its value is `45`.
const SYS_RECVFROM

// System call number for `sendmsg`. The number and ABI are target-specific. On linux/amd64 its value is `46`.
const SYS_SENDMSG

// System call number for `recvmsg`. The number and ABI are target-specific. On linux/amd64 its value is `47`.
const SYS_RECVMSG

// System call number for `shutdown`. The number and ABI are target-specific. On linux/amd64 its value is `48`.
const SYS_SHUTDOWN

// System call number for `bind`. The number and ABI are target-specific. On linux/amd64 its value is `49`.
const SYS_BIND

// System call number for `listen`. The number and ABI are target-specific. On linux/amd64 its value is `50`.
const SYS_LISTEN

// System call number for `getsockname`. The number and ABI are target-specific. On linux/amd64 its value is `51`.
const SYS_GETSOCKNAME

// System call number for `getpeername`. The number and ABI are target-specific. On linux/amd64 its value is `52`.
const SYS_GETPEERNAME

// System call number for `socketpair`. The number and ABI are target-specific. On linux/amd64 its value is `53`.
const SYS_SOCKETPAIR

// System call number for `setsockopt`. The number and ABI are target-specific. On linux/amd64 its value is `54`.
const SYS_SETSOCKOPT

// System call number for `getsockopt`. The number and ABI are target-specific. On linux/amd64 its value is `55`.
const SYS_GETSOCKOPT

// System call number for `clone`. The number and ABI are target-specific. On linux/amd64 its value is `56`.
const SYS_CLONE

// System call number for `fork`. The number and ABI are target-specific. On linux/amd64 its value is `57`.
const SYS_FORK

// System call number for `vfork`. The number and ABI are target-specific. On linux/amd64 its value is `58`.
const SYS_VFORK

// System call number for `execve`. The number and ABI are target-specific. On linux/amd64 its value is `59`.
const SYS_EXECVE

// System call number for `exit`. The number and ABI are target-specific. On linux/amd64 its value is `60`.
const SYS_EXIT

// System call number for `wait4`. The number and ABI are target-specific. On linux/amd64 its value is `61`.
const SYS_WAIT4

// System call number for `kill`. The number and ABI are target-specific. On linux/amd64 its value is `62`.
const SYS_KILL

// System call number for `uname`. The number and ABI are target-specific. On linux/amd64 its value is `63`.
const SYS_UNAME

// System call number for `semget`. The number and ABI are target-specific. On linux/amd64 its value is `64`.
const SYS_SEMGET

// System call number for `semop`. The number and ABI are target-specific. On linux/amd64 its value is `65`.
const SYS_SEMOP

// System call number for `semctl`. The number and ABI are target-specific. On linux/amd64 its value is `66`.
const SYS_SEMCTL

// System call number for `shmdt`. The number and ABI are target-specific. On linux/amd64 its value is `67`.
const SYS_SHMDT

// System call number for `msgget`. The number and ABI are target-specific. On linux/amd64 its value is `68`.
const SYS_MSGGET

// System call number for `msgsnd`. The number and ABI are target-specific. On linux/amd64 its value is `69`.
const SYS_MSGSND

// System call number for `msgrcv`. The number and ABI are target-specific. On linux/amd64 its value is `70`.
const SYS_MSGRCV

// System call number for `msgctl`. The number and ABI are target-specific. On linux/amd64 its value is `71`.
const SYS_MSGCTL

// System call number for `fcntl`. The number and ABI are target-specific. On linux/amd64 its value is `72`.
const SYS_FCNTL

// System call number for `flock`. The number and ABI are target-specific. On linux/amd64 its value is `73`.
const SYS_FLOCK

// System call number for `fsync`. The number and ABI are target-specific. On linux/amd64 its value is `74`.
const SYS_FSYNC

// System call number for `fdatasync`. The number and ABI are target-specific. On linux/amd64 its value is `75`.
const SYS_FDATASYNC

// System call number for `truncate`. The number and ABI are target-specific. On linux/amd64 its value is `76`.
const SYS_TRUNCATE

// System call number for `ftruncate`. The number and ABI are target-specific. On linux/amd64 its value is `77`.
const SYS_FTRUNCATE

// System call number for `getdents`. The number and ABI are target-specific. On linux/amd64 its value is `78`.
const SYS_GETDENTS

// System call number for `getcwd`. The number and ABI are target-specific. On linux/amd64 its value is `79`.
const SYS_GETCWD

// System call number for `chdir`. The number and ABI are target-specific. On linux/amd64 its value is `80`.
const SYS_CHDIR

// System call number for `fchdir`. The number and ABI are target-specific. On linux/amd64 its value is `81`.
const SYS_FCHDIR

// System call number for `rename`. The number and ABI are target-specific. On linux/amd64 its value is `82`.
const SYS_RENAME

// System call number for `mkdir`. The number and ABI are target-specific. On linux/amd64 its value is `83`.
const SYS_MKDIR

// System call number for `rmdir`. The number and ABI are target-specific. On linux/amd64 its value is `84`.
const SYS_RMDIR

// System call number for `creat`. The number and ABI are target-specific. On linux/amd64 its value is `85`.
const SYS_CREAT

// System call number for `link`. The number and ABI are target-specific. On linux/amd64 its value is `86`.
const SYS_LINK

// System call number for `unlink`. The number and ABI are target-specific. On linux/amd64 its value is `87`.
const SYS_UNLINK

// System call number for `symlink`. The number and ABI are target-specific. On linux/amd64 its value is `88`.
const SYS_SYMLINK

// System call number for `readlink`. The number and ABI are target-specific. On linux/amd64 its value is `89`.
const SYS_READLINK

// System call number for `chmod`. The number and ABI are target-specific. On linux/amd64 its value is `90`.
const SYS_CHMOD

// System call number for `fchmod`. The number and ABI are target-specific. On linux/amd64 its value is `91`.
const SYS_FCHMOD

// System call number for `chown`. The number and ABI are target-specific. On linux/amd64 its value is `92`.
const SYS_CHOWN

// System call number for `fchown`. The number and ABI are target-specific. On linux/amd64 its value is `93`.
const SYS_FCHOWN

// System call number for `lchown`. The number and ABI are target-specific. On linux/amd64 its value is `94`.
const SYS_LCHOWN

// System call number for `umask`. The number and ABI are target-specific. On linux/amd64 its value is `95`.
const SYS_UMASK

// System call number for `gettimeofday`. The number and ABI are target-specific. On linux/amd64 its value is `96`.
const SYS_GETTIMEOFDAY

// System call number for `getrlimit`. The number and ABI are target-specific. On linux/amd64 its value is `97`.
const SYS_GETRLIMIT

// System call number for `getrusage`. The number and ABI are target-specific. On linux/amd64 its value is `98`.
const SYS_GETRUSAGE

// System call number for `sysinfo`. The number and ABI are target-specific. On linux/amd64 its value is `99`.
const SYS_SYSINFO

// System call number for `times`. The number and ABI are target-specific. On linux/amd64 its value is `100`.
const SYS_TIMES

// System call number for `ptrace`. The number and ABI are target-specific. On linux/amd64 its value is `101`.
const SYS_PTRACE

// System call number for `getuid`. The number and ABI are target-specific. On linux/amd64 its value is `102`.
const SYS_GETUID

// System call number for `syslog`. The number and ABI are target-specific. On linux/amd64 its value is `103`.
const SYS_SYSLOG

// System call number for `getgid`. The number and ABI are target-specific. On linux/amd64 its value is `104`.
const SYS_GETGID

// System call number for `setuid`. The number and ABI are target-specific. On linux/amd64 its value is `105`.
const SYS_SETUID

// System call number for `setgid`. The number and ABI are target-specific. On linux/amd64 its value is `106`.
const SYS_SETGID

// System call number for `geteuid`. The number and ABI are target-specific. On linux/amd64 its value is `107`.
const SYS_GETEUID

// System call number for `getegid`. The number and ABI are target-specific. On linux/amd64 its value is `108`.
const SYS_GETEGID

// System call number for `setpgid`. The number and ABI are target-specific. On linux/amd64 its value is `109`.
const SYS_SETPGID

// System call number for `getppid`. The number and ABI are target-specific. On linux/amd64 its value is `110`.
const SYS_GETPPID

// System call number for `getpgrp`. The number and ABI are target-specific. On linux/amd64 its value is `111`.
const SYS_GETPGRP

// System call number for `setsid`. The number and ABI are target-specific. On linux/amd64 its value is `112`.
const SYS_SETSID

// System call number for `setreuid`. The number and ABI are target-specific. On linux/amd64 its value is `113`.
const SYS_SETREUID

// System call number for `setregid`. The number and ABI are target-specific. On linux/amd64 its value is `114`.
const SYS_SETREGID

// System call number for `getgroups`. The number and ABI are target-specific. On linux/amd64 its value is `115`.
const SYS_GETGROUPS

// System call number for `setgroups`. The number and ABI are target-specific. On linux/amd64 its value is `116`.
const SYS_SETGROUPS

// System call number for `setresuid`. The number and ABI are target-specific. On linux/amd64 its value is `117`.
const SYS_SETRESUID

// System call number for `getresuid`. The number and ABI are target-specific. On linux/amd64 its value is `118`.
const SYS_GETRESUID

// System call number for `setresgid`. The number and ABI are target-specific. On linux/amd64 its value is `119`.
const SYS_SETRESGID

// System call number for `getresgid`. The number and ABI are target-specific. On linux/amd64 its value is `120`.
const SYS_GETRESGID

// System call number for `getpgid`. The number and ABI are target-specific. On linux/amd64 its value is `121`.
const SYS_GETPGID

// System call number for `setfsuid`. The number and ABI are target-specific. On linux/amd64 its value is `122`.
const SYS_SETFSUID

// System call number for `setfsgid`. The number and ABI are target-specific. On linux/amd64 its value is `123`.
const SYS_SETFSGID

// System call number for `getsid`. The number and ABI are target-specific. On linux/amd64 its value is `124`.
const SYS_GETSID

// System call number for `capget`. The number and ABI are target-specific. On linux/amd64 its value is `125`.
const SYS_CAPGET

// System call number for `capset`. The number and ABI are target-specific. On linux/amd64 its value is `126`.
const SYS_CAPSET

// System call number for `rt_sigpending`. The number and ABI are target-specific. On linux/amd64 its value is `127`.
const SYS_RT_SIGPENDING

// System call number for `rt_sigtimedwait`. The number and ABI are target-specific. On linux/amd64 its value is `128`.
const SYS_RT_SIGTIMEDWAIT

// System call number for `rt_sigqueueinfo`. The number and ABI are target-specific. On linux/amd64 its value is `129`.
const SYS_RT_SIGQUEUEINFO

// System call number for `rt_sigsuspend`. The number and ABI are target-specific. On linux/amd64 its value is `130`.
const SYS_RT_SIGSUSPEND

// System call number for `sigaltstack`. The number and ABI are target-specific. On linux/amd64 its value is `131`.
const SYS_SIGALTSTACK

// System call number for `utime`. The number and ABI are target-specific. On linux/amd64 its value is `132`.
const SYS_UTIME

// System call number for `mknod`. The number and ABI are target-specific. On linux/amd64 its value is `133`.
const SYS_MKNOD

// System call number for `uselib`. The number and ABI are target-specific. On linux/amd64 its value is `134`.
const SYS_USELIB

// System call number for `personality`. The number and ABI are target-specific. On linux/amd64 its value is `135`.
const SYS_PERSONALITY

// System call number for `ustat`. The number and ABI are target-specific. On linux/amd64 its value is `136`.
const SYS_USTAT

// System call number for `statfs`. The number and ABI are target-specific. On linux/amd64 its value is `137`.
const SYS_STATFS

// System call number for `fstatfs`. The number and ABI are target-specific. On linux/amd64 its value is `138`.
const SYS_FSTATFS

// System call number for `sysfs`. The number and ABI are target-specific. On linux/amd64 its value is `139`.
const SYS_SYSFS

// System call number for `getpriority`. The number and ABI are target-specific. On linux/amd64 its value is `140`.
const SYS_GETPRIORITY

// System call number for `setpriority`. The number and ABI are target-specific. On linux/amd64 its value is `141`.
const SYS_SETPRIORITY

// System call number for `sched_setparam`. The number and ABI are target-specific. On linux/amd64 its value is `142`.
const SYS_SCHED_SETPARAM

// System call number for `sched_getparam`. The number and ABI are target-specific. On linux/amd64 its value is `143`.
const SYS_SCHED_GETPARAM

// System call number for `sched_setscheduler`. The number and ABI are target-specific. On linux/amd64 its value is `144`.
const SYS_SCHED_SETSCHEDULER

// System call number for `sched_getscheduler`. The number and ABI are target-specific. On linux/amd64 its value is `145`.
const SYS_SCHED_GETSCHEDULER

// System call number for `sched_get_priority_max`. The number and ABI are target-specific. On linux/amd64 its value is `146`.
const SYS_SCHED_GET_PRIORITY_MAX

// System call number for `sched_get_priority_min`. The number and ABI are target-specific. On linux/amd64 its value is `147`.
const SYS_SCHED_GET_PRIORITY_MIN

// System call number for `sched_rr_get_interval`. The number and ABI are target-specific. On linux/amd64 its value is `148`.
const SYS_SCHED_RR_GET_INTERVAL

// System call number for `mlock`. The number and ABI are target-specific. On linux/amd64 its value is `149`.
const SYS_MLOCK

// System call number for `munlock`. The number and ABI are target-specific. On linux/amd64 its value is `150`.
const SYS_MUNLOCK

// System call number for `mlockall`. The number and ABI are target-specific. On linux/amd64 its value is `151`.
const SYS_MLOCKALL

// System call number for `munlockall`. The number and ABI are target-specific. On linux/amd64 its value is `152`.
const SYS_MUNLOCKALL

// System call number for `vhangup`. The number and ABI are target-specific. On linux/amd64 its value is `153`.
const SYS_VHANGUP

// System call number for `modify_ldt`. The number and ABI are target-specific. On linux/amd64 its value is `154`.
const SYS_MODIFY_LDT

// System call number for `pivot_root`. The number and ABI are target-specific. On linux/amd64 its value is `155`.
const SYS_PIVOT_ROOT

// System call number for `_sysctl`. The number and ABI are target-specific. On linux/amd64 its value is `156`.
const SYS__SYSCTL

// System call number for `prctl`. The number and ABI are target-specific. On linux/amd64 its value is `157`.
const SYS_PRCTL

// System call number for `arch_prctl`. The number and ABI are target-specific. On linux/amd64 its value is `158`.
const SYS_ARCH_PRCTL

// System call number for `adjtimex`. The number and ABI are target-specific. On linux/amd64 its value is `159`.
const SYS_ADJTIMEX

// System call number for `setrlimit`. The number and ABI are target-specific. On linux/amd64 its value is `160`.
const SYS_SETRLIMIT

// System call number for `chroot`. The number and ABI are target-specific. On linux/amd64 its value is `161`.
const SYS_CHROOT

// System call number for `sync`. The number and ABI are target-specific. On linux/amd64 its value is `162`.
const SYS_SYNC

// System call number for `acct`. The number and ABI are target-specific. On linux/amd64 its value is `163`.
const SYS_ACCT

// System call number for `settimeofday`. The number and ABI are target-specific. On linux/amd64 its value is `164`.
const SYS_SETTIMEOFDAY

// System call number for `mount`. The number and ABI are target-specific. On linux/amd64 its value is `165`.
const SYS_MOUNT

// System call number for `umount2`. The number and ABI are target-specific. On linux/amd64 its value is `166`.
const SYS_UMOUNT2

// System call number for `swapon`. The number and ABI are target-specific. On linux/amd64 its value is `167`.
const SYS_SWAPON

// System call number for `swapoff`. The number and ABI are target-specific. On linux/amd64 its value is `168`.
const SYS_SWAPOFF

// System call number for `reboot`. The number and ABI are target-specific. On linux/amd64 its value is `169`.
const SYS_REBOOT

// System call number for `sethostname`. The number and ABI are target-specific. On linux/amd64 its value is `170`.
const SYS_SETHOSTNAME

// System call number for `setdomainname`. The number and ABI are target-specific. On linux/amd64 its value is `171`.
const SYS_SETDOMAINNAME

// System call number for `iopl`. The number and ABI are target-specific. On linux/amd64 its value is `172`.
const SYS_IOPL

// System call number for `ioperm`. The number and ABI are target-specific. On linux/amd64 its value is `173`.
const SYS_IOPERM

// System call number for `create_module`. The number and ABI are target-specific. On linux/amd64 its value is `174`.
const SYS_CREATE_MODULE

// System call number for `init_module`. The number and ABI are target-specific. On linux/amd64 its value is `175`.
const SYS_INIT_MODULE

// System call number for `delete_module`. The number and ABI are target-specific. On linux/amd64 its value is `176`.
const SYS_DELETE_MODULE

// System call number for `get_kernel_syms`. The number and ABI are target-specific. On linux/amd64 its value is `177`.
const SYS_GET_KERNEL_SYMS

// System call number for `query_module`. The number and ABI are target-specific. On linux/amd64 its value is `178`.
const SYS_QUERY_MODULE

// System call number for `quotactl`. The number and ABI are target-specific. On linux/amd64 its value is `179`.
const SYS_QUOTACTL

// System call number for `nfsservctl`. The number and ABI are target-specific. On linux/amd64 its value is `180`.
const SYS_NFSSERVCTL

// System call number for `getpmsg`. The number and ABI are target-specific. On linux/amd64 its value is `181`.
const SYS_GETPMSG

// System call number for `putpmsg`. The number and ABI are target-specific. On linux/amd64 its value is `182`.
const SYS_PUTPMSG

// System call number for `afs_syscall`. The number and ABI are target-specific. On linux/amd64 its value is `183`.
const SYS_AFS_SYSCALL

// System call number for `tuxcall`. The number and ABI are target-specific. On linux/amd64 its value is `184`.
const SYS_TUXCALL

// System call number for `security`. The number and ABI are target-specific. On linux/amd64 its value is `185`.
const SYS_SECURITY

// System call number for `gettid`. The number and ABI are target-specific. On linux/amd64 its value is `186`.
const SYS_GETTID

// System call number for `readahead`. The number and ABI are target-specific. On linux/amd64 its value is `187`.
const SYS_READAHEAD

// System call number for `setxattr`. The number and ABI are target-specific. On linux/amd64 its value is `188`.
const SYS_SETXATTR

// System call number for `lsetxattr`. The number and ABI are target-specific. On linux/amd64 its value is `189`.
const SYS_LSETXATTR

// System call number for `fsetxattr`. The number and ABI are target-specific. On linux/amd64 its value is `190`.
const SYS_FSETXATTR

// System call number for `getxattr`. The number and ABI are target-specific. On linux/amd64 its value is `191`.
const SYS_GETXATTR

// System call number for `lgetxattr`. The number and ABI are target-specific. On linux/amd64 its value is `192`.
const SYS_LGETXATTR

// System call number for `fgetxattr`. The number and ABI are target-specific. On linux/amd64 its value is `193`.
const SYS_FGETXATTR

// System call number for `listxattr`. The number and ABI are target-specific. On linux/amd64 its value is `194`.
const SYS_LISTXATTR

// System call number for `llistxattr`. The number and ABI are target-specific. On linux/amd64 its value is `195`.
const SYS_LLISTXATTR

// System call number for `flistxattr`. The number and ABI are target-specific. On linux/amd64 its value is `196`.
const SYS_FLISTXATTR

// System call number for `removexattr`. The number and ABI are target-specific. On linux/amd64 its value is `197`.
const SYS_REMOVEXATTR

// System call number for `lremovexattr`. The number and ABI are target-specific. On linux/amd64 its value is `198`.
const SYS_LREMOVEXATTR

// System call number for `fremovexattr`. The number and ABI are target-specific. On linux/amd64 its value is `199`.
const SYS_FREMOVEXATTR

// System call number for `tkill`. The number and ABI are target-specific. On linux/amd64 its value is `200`.
const SYS_TKILL

// System call number for `time`. The number and ABI are target-specific. On linux/amd64 its value is `201`.
const SYS_TIME

// System call number for `futex`. The number and ABI are target-specific. On linux/amd64 its value is `202`.
const SYS_FUTEX

// System call number for `sched_setaffinity`. The number and ABI are target-specific. On linux/amd64 its value is `203`.
const SYS_SCHED_SETAFFINITY

// System call number for `sched_getaffinity`. The number and ABI are target-specific. On linux/amd64 its value is `204`.
const SYS_SCHED_GETAFFINITY

// System call number for `set_thread_area`. The number and ABI are target-specific. On linux/amd64 its value is `205`.
const SYS_SET_THREAD_AREA

// System call number for `io_setup`. The number and ABI are target-specific. On linux/amd64 its value is `206`.
const SYS_IO_SETUP

// System call number for `io_destroy`. The number and ABI are target-specific. On linux/amd64 its value is `207`.
const SYS_IO_DESTROY

// System call number for `io_getevents`. The number and ABI are target-specific. On linux/amd64 its value is `208`.
const SYS_IO_GETEVENTS

// System call number for `io_submit`. The number and ABI are target-specific. On linux/amd64 its value is `209`.
const SYS_IO_SUBMIT

// System call number for `io_cancel`. The number and ABI are target-specific. On linux/amd64 its value is `210`.
const SYS_IO_CANCEL

// System call number for `get_thread_area`. The number and ABI are target-specific. On linux/amd64 its value is `211`.
const SYS_GET_THREAD_AREA

// System call number for `lookup_dcookie`. The number and ABI are target-specific. On linux/amd64 its value is `212`.
const SYS_LOOKUP_DCOOKIE

// System call number for `epoll_create`. The number and ABI are target-specific. On linux/amd64 its value is `213`.
const SYS_EPOLL_CREATE

// System call number for `epoll_ctl_old`. The number and ABI are target-specific. On linux/amd64 its value is `214`.
const SYS_EPOLL_CTL_OLD

// System call number for `epoll_wait_old`. The number and ABI are target-specific. On linux/amd64 its value is `215`.
const SYS_EPOLL_WAIT_OLD

// System call number for `remap_file_pages`. The number and ABI are target-specific. On linux/amd64 its value is `216`.
const SYS_REMAP_FILE_PAGES

// System call number for `getdents64`. The number and ABI are target-specific. On linux/amd64 its value is `217`.
const SYS_GETDENTS64

// System call number for `set_tid_address`. The number and ABI are target-specific. On linux/amd64 its value is `218`.
const SYS_SET_TID_ADDRESS

// System call number for `restart_syscall`. The number and ABI are target-specific. On linux/amd64 its value is `219`.
const SYS_RESTART_SYSCALL

// System call number for `semtimedop`. The number and ABI are target-specific. On linux/amd64 its value is `220`.
const SYS_SEMTIMEDOP

// System call number for `fadvise64`. The number and ABI are target-specific. On linux/amd64 its value is `221`.
const SYS_FADVISE64

// System call number for `timer_create`. The number and ABI are target-specific. On linux/amd64 its value is `222`.
const SYS_TIMER_CREATE

// System call number for `timer_settime`. The number and ABI are target-specific. On linux/amd64 its value is `223`.
const SYS_TIMER_SETTIME

// System call number for `timer_gettime`. The number and ABI are target-specific. On linux/amd64 its value is `224`.
const SYS_TIMER_GETTIME

// System call number for `timer_getoverrun`. The number and ABI are target-specific. On linux/amd64 its value is `225`.
const SYS_TIMER_GETOVERRUN

// System call number for `timer_delete`. The number and ABI are target-specific. On linux/amd64 its value is `226`.
const SYS_TIMER_DELETE

// System call number for `clock_settime`. The number and ABI are target-specific. On linux/amd64 its value is `227`.
const SYS_CLOCK_SETTIME

// System call number for `clock_gettime`. The number and ABI are target-specific. On linux/amd64 its value is `228`.
const SYS_CLOCK_GETTIME

// System call number for `clock_getres`. The number and ABI are target-specific. On linux/amd64 its value is `229`.
const SYS_CLOCK_GETRES

// System call number for `clock_nanosleep`. The number and ABI are target-specific. On linux/amd64 its value is `230`.
const SYS_CLOCK_NANOSLEEP

// System call number for `exit_group`. The number and ABI are target-specific. On linux/amd64 its value is `231`.
const SYS_EXIT_GROUP

// System call number for `epoll_wait`. The number and ABI are target-specific. On linux/amd64 its value is `232`.
const SYS_EPOLL_WAIT

// System call number for `epoll_ctl`. The number and ABI are target-specific. On linux/amd64 its value is `233`.
const SYS_EPOLL_CTL

// System call number for `tgkill`. The number and ABI are target-specific. On linux/amd64 its value is `234`.
const SYS_TGKILL

// System call number for `utimes`. The number and ABI are target-specific. On linux/amd64 its value is `235`.
const SYS_UTIMES

// System call number for `vserver`. The number and ABI are target-specific. On linux/amd64 its value is `236`.
const SYS_VSERVER

// System call number for `mbind`. The number and ABI are target-specific. On linux/amd64 its value is `237`.
const SYS_MBIND

// System call number for `set_mempolicy`. The number and ABI are target-specific. On linux/amd64 its value is `238`.
const SYS_SET_MEMPOLICY

// System call number for `get_mempolicy`. The number and ABI are target-specific. On linux/amd64 its value is `239`.
const SYS_GET_MEMPOLICY

// System call number for `mq_open`. The number and ABI are target-specific. On linux/amd64 its value is `240`.
const SYS_MQ_OPEN

// System call number for `mq_unlink`. The number and ABI are target-specific. On linux/amd64 its value is `241`.
const SYS_MQ_UNLINK

// System call number for `mq_timedsend`. The number and ABI are target-specific. On linux/amd64 its value is `242`.
const SYS_MQ_TIMEDSEND

// System call number for `mq_timedreceive`. The number and ABI are target-specific. On linux/amd64 its value is `243`.
const SYS_MQ_TIMEDRECEIVE

// System call number for `mq_notify`. The number and ABI are target-specific. On linux/amd64 its value is `244`.
const SYS_MQ_NOTIFY

// System call number for `mq_getsetattr`. The number and ABI are target-specific. On linux/amd64 its value is `245`.
const SYS_MQ_GETSETATTR

// System call number for `kexec_load`. The number and ABI are target-specific. On linux/amd64 its value is `246`.
const SYS_KEXEC_LOAD

// System call number for `waitid`. The number and ABI are target-specific. On linux/amd64 its value is `247`.
const SYS_WAITID

// System call number for `add_key`. The number and ABI are target-specific. On linux/amd64 its value is `248`.
const SYS_ADD_KEY

// System call number for `request_key`. The number and ABI are target-specific. On linux/amd64 its value is `249`.
const SYS_REQUEST_KEY

// System call number for `keyctl`. The number and ABI are target-specific. On linux/amd64 its value is `250`.
const SYS_KEYCTL

// System call number for `ioprio_set`. The number and ABI are target-specific. On linux/amd64 its value is `251`.
const SYS_IOPRIO_SET

// System call number for `ioprio_get`. The number and ABI are target-specific. On linux/amd64 its value is `252`.
const SYS_IOPRIO_GET

// System call number for `inotify_init`. The number and ABI are target-specific. On linux/amd64 its value is `253`.
const SYS_INOTIFY_INIT

// System call number for `inotify_add_watch`. The number and ABI are target-specific. On linux/amd64 its value is `254`.
const SYS_INOTIFY_ADD_WATCH

// System call number for `inotify_rm_watch`. The number and ABI are target-specific. On linux/amd64 its value is `255`.
const SYS_INOTIFY_RM_WATCH

// System call number for `migrate_pages`. The number and ABI are target-specific. On linux/amd64 its value is `256`.
const SYS_MIGRATE_PAGES

// System call number for `openat`. The number and ABI are target-specific. On linux/amd64 its value is `257`.
const SYS_OPENAT

// System call number for `mkdirat`. The number and ABI are target-specific. On linux/amd64 its value is `258`.
const SYS_MKDIRAT

// System call number for `mknodat`. The number and ABI are target-specific. On linux/amd64 its value is `259`.
const SYS_MKNODAT

// System call number for `fchownat`. The number and ABI are target-specific. On linux/amd64 its value is `260`.
const SYS_FCHOWNAT

// System call number for `futimesat`. The number and ABI are target-specific. On linux/amd64 its value is `261`.
const SYS_FUTIMESAT

// System call number for `newfstatat`. The number and ABI are target-specific. On linux/amd64 its value is `262`.
const SYS_NEWFSTATAT

// System call number for `unlinkat`. The number and ABI are target-specific. On linux/amd64 its value is `263`.
const SYS_UNLINKAT

// System call number for `renameat`. The number and ABI are target-specific. On linux/amd64 its value is `264`.
const SYS_RENAMEAT

// System call number for `linkat`. The number and ABI are target-specific. On linux/amd64 its value is `265`.
const SYS_LINKAT

// System call number for `symlinkat`. The number and ABI are target-specific. On linux/amd64 its value is `266`.
const SYS_SYMLINKAT

// System call number for `readlinkat`. The number and ABI are target-specific. On linux/amd64 its value is `267`.
const SYS_READLINKAT

// System call number for `fchmodat`. The number and ABI are target-specific. On linux/amd64 its value is `268`.
const SYS_FCHMODAT

// System call number for `faccessat`. The number and ABI are target-specific. On linux/amd64 its value is `269`.
const SYS_FACCESSAT

// System call number for `pselect6`. The number and ABI are target-specific. On linux/amd64 its value is `270`.
const SYS_PSELECT6

// System call number for `ppoll`. The number and ABI are target-specific. On linux/amd64 its value is `271`.
const SYS_PPOLL

// System call number for `unshare`. The number and ABI are target-specific. On linux/amd64 its value is `272`.
const SYS_UNSHARE

// System call number for `set_robust_list`. The number and ABI are target-specific. On linux/amd64 its value is `273`.
const SYS_SET_ROBUST_LIST

// System call number for `get_robust_list`. The number and ABI are target-specific. On linux/amd64 its value is `274`.
const SYS_GET_ROBUST_LIST

// System call number for `splice`. The number and ABI are target-specific. On linux/amd64 its value is `275`.
const SYS_SPLICE

// System call number for `tee`. The number and ABI are target-specific. On linux/amd64 its value is `276`.
const SYS_TEE

// System call number for `sync_file_range`. The number and ABI are target-specific. On linux/amd64 its value is `277`.
const SYS_SYNC_FILE_RANGE

// System call number for `vmsplice`. The number and ABI are target-specific. On linux/amd64 its value is `278`.
const SYS_VMSPLICE

// System call number for `move_pages`. The number and ABI are target-specific. On linux/amd64 its value is `279`.
const SYS_MOVE_PAGES

// System call number for `utimensat`. The number and ABI are target-specific. On linux/amd64 its value is `280`.
const SYS_UTIMENSAT

// System call number for `epoll_pwait`. The number and ABI are target-specific. On linux/amd64 its value is `281`.
const SYS_EPOLL_PWAIT

// System call number for `signalfd`. The number and ABI are target-specific. On linux/amd64 its value is `282`.
const SYS_SIGNALFD

// System call number for `timerfd_create`. The number and ABI are target-specific. On linux/amd64 its value is `283`.
const SYS_TIMERFD_CREATE

// System call number for `eventfd`. The number and ABI are target-specific. On linux/amd64 its value is `284`.
const SYS_EVENTFD

// System call number for `fallocate`. The number and ABI are target-specific. On linux/amd64 its value is `285`.
const SYS_FALLOCATE

// System call number for `timerfd_settime`. The number and ABI are target-specific. On linux/amd64 its value is `286`.
const SYS_TIMERFD_SETTIME

// System call number for `timerfd_gettime`. The number and ABI are target-specific. On linux/amd64 its value is `287`.
const SYS_TIMERFD_GETTIME

// System call number for `accept4`. The number and ABI are target-specific. On linux/amd64 its value is `288`.
const SYS_ACCEPT4

// System call number for `signalfd4`. The number and ABI are target-specific. On linux/amd64 its value is `289`.
const SYS_SIGNALFD4

// System call number for `eventfd2`. The number and ABI are target-specific. On linux/amd64 its value is `290`.
const SYS_EVENTFD2

// System call number for `epoll_create1`. The number and ABI are target-specific. On linux/amd64 its value is `291`.
const SYS_EPOLL_CREATE1

// System call number for `dup3`. The number and ABI are target-specific. On linux/amd64 its value is `292`.
const SYS_DUP3

// System call number for `pipe2`. The number and ABI are target-specific. On linux/amd64 its value is `293`.
const SYS_PIPE2

// System call number for `inotify_init1`. The number and ABI are target-specific. On linux/amd64 its value is `294`.
const SYS_INOTIFY_INIT1

// System call number for `preadv`. The number and ABI are target-specific. On linux/amd64 its value is `295`.
const SYS_PREADV

// System call number for `pwritev`. The number and ABI are target-specific. On linux/amd64 its value is `296`.
const SYS_PWRITEV

// System call number for `rt_tgsigqueueinfo`. The number and ABI are target-specific. On linux/amd64 its value is `297`.
const SYS_RT_TGSIGQUEUEINFO

// System call number for `perf_event_open`. The number and ABI are target-specific. On linux/amd64 its value is `298`.
const SYS_PERF_EVENT_OPEN

// System call number for `recvmmsg`. The number and ABI are target-specific. On linux/amd64 its value is `299`.
const SYS_RECVMMSG

// System call number for `fanotify_init`. The number and ABI are target-specific. On linux/amd64 its value is `300`.
const SYS_FANOTIFY_INIT

// System call number for `fanotify_mark`. The number and ABI are target-specific. On linux/amd64 its value is `301`.
const SYS_FANOTIFY_MARK

// System call number for `prlimit64`. The number and ABI are target-specific. On linux/amd64 its value is `302`.
const SYS_PRLIMIT64

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const PathMax

// Timex representation used by `syscall`. Pass to `syscall.Adjtimex()`.
type Timex struct{}

  // Modes in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Modes uint32

  // Reserved space preserving the binary layout of `Timex`. Leave this field at its zero value.
  Pad_cgo_0 [4]byte

  // Byte offset of this record or its contents within the enclosing file.
  Offset int64

  // Freq in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Freq int64

  // Maxerror in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Maxerror int64

  // Esterror in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Esterror int64

  // Status in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Status int32

  // Reserved space preserving the binary layout of `Timex`. Leave this field at its zero value.
  Pad_cgo_1 [4]byte

  // Constant in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Constant int64

  // Precision in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Precision int64

  // Tolerance in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Tolerance int64

  // Time in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Time Timeval

  // Tick in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Tick int64

  // Ppsfreq in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Ppsfreq int64

  // Jitter in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Jitter int64

  // Shift in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Shift int32

  // Reserved space preserving the binary layout of `Timex`. Leave this field at its zero value.
  Pad_cgo_2 [4]byte

  // Stabil in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Stabil int64

  // Jitcnt in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Jitcnt int64

  // Calcnt in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Calcnt int64

  // Errcnt in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Errcnt int64

  // Stbcnt in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Stbcnt int64

  // Tai in the kernel’s `Timex` structure. Use the target platform’s definition when interpreting this value.
  Tai int32

  // Reserved space preserving the binary layout of `Timex`. Leave this field at its zero value.
  Pad_cgo_3 [44]byte

// Time t representation used by `syscall`. Pass to `syscall.Time()`.
type Time_t struct{}

// Tms representation used by `syscall`. Pass to `syscall.Times()`.
type Tms struct{}

  // CPU time spent executing user code.
  Utime int64

  // CPU time spent in the kernel on behalf of this process.
  Stime int64

  // Cutime in the kernel’s `Tms` structure. Use the target platform’s definition when interpreting this value.
  Cutime int64

  // Cstime in the kernel’s `Tms` structure. Use the target platform’s definition when interpreting this value.
  Cstime int64

// Utimbuf representation used by `syscall`. Pass to `syscall.Utime()`.
type Utimbuf struct{}

  // Actime in the kernel’s `Utimbuf` structure. Use the target platform’s definition when interpreting this value.
  Actime int64

  // Modtime in the kernel’s `Utimbuf` structure. Use the target platform’s definition when interpreting this value.
  Modtime int64

// Rusage representation used by `syscall`. Pass to `syscall.Wait4()` and `syscall.Getrusage()`.
type Rusage struct{}

  // CPU time spent executing user code.
  Utime Timeval

  // CPU time spent in the kernel on behalf of this process.
  Stime Timeval

  // Peak resident memory use. The operating system determines the units.
  Maxrss int64

  // Ixrss in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Ixrss int64

  // Idrss in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Idrss int64

  // Isrss in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Isrss int64

  // Page fault count. Minor faults avoid a disk read while major faults require one.
  Minflt int64

  // Page fault count. Minor faults avoid a disk read while major faults require one.
  Majflt int64

  // Nswap in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Nswap int64

  // Inblock in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Inblock int64

  // Oublock in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Oublock int64

  // Msgsnd in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Msgsnd int64

  // Msgrcv in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Msgrcv int64

  // Nsignals in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Nsignals int64

  // Nvcsw in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Nvcsw int64

  // Nivcsw in the kernel’s `Rusage` structure. Use the target platform’s definition when interpreting this value.
  Nivcsw int64

// Rlimit representation used by `syscall`. Pass to `syscall.Setrlimit()` and `syscall.Getrlimit()`.
type Rlimit struct{}

  // Cur in the kernel’s `Rlimit` structure. Use the target platform’s definition when interpreting this value.
  Cur uint64

  // Maximum in the kernel’s `Rlimit` structure. Use the target platform’s definition when interpreting this value.
  Max uint64

// Stat t representation used by `syscall`. Pass to `syscall.Stat()` and `syscall.Lstat()`.
type Stat_t struct{}

  // Device identifier of the filesystem holding this file.
  Dev uint64

  // Inode number on this device. Compare both `Dev` and `Ino` to identify a file.
  Ino uint64

  // Number of directory links to the inode.
  Nlink uint64

  // Mode in the kernel’s `Stat_t` structure. Use the target platform’s definition when interpreting this value.
  Mode uint32

  // Uid and Gid are always zero on wasip1 platforms
  Uid uint32

  // Numeric owner identifier from the operating system. Resolve the account or group separately for display.
  Gid uint32

  // Reserved space preserving the binary layout of `Stat_t`. Leave this field at its zero value.
  X__pad0 int32

  // Device identifier represented by this special file.
  Rdev uint64

  // Size in the kernel’s `Stat_t` structure. Use the target platform’s definition when interpreting this value.
  Size int64

  // Preferred transfer size for file I/O, in bytes.
  Blksize int64

  // Blocks in the kernel’s `Stat_t` structure. Use the target platform’s definition when interpreting this value.
  Blocks int64

  // Time of the most recent file access, in seconds and nanoseconds.
  Atim Timespec

  // Time of the last modification to file contents.
  Mtim Timespec

  // Time of the last change to inode metadata, which can differ from the content modification time.
  Ctim Timespec

  // Reserved space preserving the binary layout of `Stat_t`. Leave this field at its zero value.
  X__unused [3]int64

// Statfs t representation used by `syscall`. Pass to `syscall.Fstatfs()` and `syscall.Statfs()`.
type Statfs_t struct{}

  // Type in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Type int64

  // Bsize in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Bsize int64

  // Blocks in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Blocks uint64

  // Free blocks on the filesystem, including space reserved for privileged users.
  Bfree uint64

  // Blocks available to an unprivileged process.
  Bavail uint64

  // Files in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Files uint64

  // Ffree in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Ffree uint64

  // Fsid in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Fsid Fsid

  // Namelen in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Namelen int64

  // Frsize in the kernel’s `Statfs_t` structure. Use the target platform’s definition when interpreting this value.
  Frsize int64

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags int64

  // Reserved space preserving the binary layout of `Statfs_t`. Leave this field at its zero value.
  Spare [4]int64

// Dirent representation used by `syscall`. Inspect `Ino`, `Off`, `Reclen` and `Type` on the resulting value.
type Dirent struct{}

  // The serial number of the file referred to by this directory entry.
  Ino uint64

  // Off in the kernel’s `Dirent` structure. Use the target platform’s definition when interpreting this value.
  Off int64

  // Reclen in the kernel’s `Dirent` structure. Use the target platform’s definition when interpreting this value.
  Reclen uint16

  // The type of the file referred to by this directory entry.
  Type uint8

  // Name of the directory entry.
  Name [256]int8

  // Reserved space preserving the binary layout of `Dirent`. Leave this field at its zero value.
  Pad_cgo_0 [5]byte

// Fsid representation used by `syscall`. Inspect `X__val` on the resulting value.
type Fsid struct{}

  // Reserved space preserving the binary layout of `Fsid`. Leave this field at its zero value.
  X__val [2]int32

// Flock t representation used by `syscall`. Pass to `syscall.FcntlFlock()`.
type Flock_t struct{}

  // Type in the kernel’s `Flock_t` structure. Use the target platform’s definition when interpreting this value.
  Type int16

  // Reference point for the start of the lock, such as `SEEK_SET`.
  Whence int16

  // Reserved space preserving the binary layout of `Flock_t`. Leave this field at its zero value.
  Pad_cgo_0 [4]byte

  // Start in the kernel’s `Flock_t` structure. Use the target platform’s definition when interpreting this value.
  Start int64

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len int64

  // Process identifier associated with this record.
  Pid int32

  // Reserved space preserving the binary layout of `Flock_t`. Leave this field at its zero value.
  Pad_cgo_1 [4]byte

// Raw sockaddr inet4 representation used by `syscall`. Inspect `Family`, `Port`, `Addr` and `Zero` on the resulting value.
type RawSockaddrInet4 struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Transport port number paired with the address.
  Port uint16

  // in_addr
  Addr [4]byte

  // Zero in the kernel’s `RawSockaddrInet4` structure. The layout follows the target architecture’s ABI.
  Zero [8]uint8

// Raw sockaddr inet6 representation used by `syscall`. Inspect `Family`, `Port`, `Flowinfo` and `Addr` on the resulting value.
type RawSockaddrInet6 struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Transport port number paired with the address.
  Port uint16

  // Flowinfo in the kernel’s `RawSockaddrInet6` structure. Use the target platform’s definition when interpreting this value.
  Flowinfo uint32

  // in6_addr
  Addr [16]byte

  // Scope ID in the kernel’s `RawSockaddrInet6` structure. Use the target platform’s definition when interpreting this value.
  Scope_id uint32

// Raw sockaddr unix representation used by `syscall`. Inspect `Family` and `Path` on the resulting value.
type RawSockaddrUnix struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Path in the kernel’s `RawSockaddrUnix` structure. The layout follows the target architecture’s ABI.
  Path [108]int8

// Raw sockaddr linklayer representation used by `syscall`. Inspect `Family`, `Protocol`, `Ifindex` and `Hatype` on the resulting value.
type RawSockaddrLinklayer struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Protocol in the kernel’s `RawSockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Protocol uint16

  // Interface index identifying the network device in the current namespace.
  Ifindex int32

  // Hatype in the kernel’s `RawSockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Hatype uint16

  // Pkttype in the kernel’s `RawSockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Pkttype uint8

  // Halen in the kernel’s `RawSockaddrLinklayer` structure. Use the target platform’s definition when interpreting this value.
  Halen uint8

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr [8]uint8

// Raw sockaddr netlink representation used by `syscall`. Inspect `Family`, `Pad`, `Pid` and `Groups` on the resulting value.
type RawSockaddrNetlink struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Reserved space preserving the binary layout of `RawSockaddrNetlink`. Leave this field at its zero value.
  Pad uint16

  // Process identifier associated with this record.
  Pid uint32

  // Groups in the kernel’s `RawSockaddrNetlink` structure. Use the target platform’s definition when interpreting this value.
  Groups uint32

// Raw sockaddr representation used by `syscall`. Inspect `Family` and `Data` on the resulting value.
type RawSockaddr struct{}

  // Address family identifying the layout of the socket address.
  Family uint16

  // Data in the kernel’s `RawSockaddr` structure. The layout follows the target architecture’s ABI.
  Data [14]int8

// Raw sockaddr any representation used by `syscall`. Inspect `Addr` and `Pad` on the resulting value.
type RawSockaddrAny struct{}

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr RawSockaddr

  // Reserved space preserving the binary layout of `RawSockaddrAny`. Leave this field at its zero value.
  Pad [96]int8

// Linger representation used by `syscall`. Pass to `syscall.SetsockoptLinger()`.
type Linger struct{}

  // Onoff in the kernel’s `Linger` structure. Use the target platform’s definition when interpreting this value.
  Onoff int32

  // Linger in the kernel’s `Linger` structure. Use the target platform’s definition when interpreting this value.
  Linger int32

// IP mreq representation used by `syscall`. Pass to `syscall.SetsockoptIPMreq()`.
type IPMreq struct{}

  // in_addr
  Multiaddr [4]byte

  // in_addr
  Interface [4]byte

// IP mreqn representation used by `syscall`. Pass to `syscall.SetsockoptIPMreqn()`.
type IPMreqn struct{}

  // in_addr
  Multiaddr [4]byte

  // in_addr
  Address [4]byte

  // Interface index identifying the network device in the current namespace.
  Ifindex int32

// I pv6 mreq representation used by `syscall`. Pass to `syscall.SetsockoptIPv6Mreq()`.
type IPv6Mreq struct{}

  // in6_addr
  Multiaddr [16]byte

  // Interface in the kernel’s `IPv6Mreq` structure. Use the target platform’s definition when interpreting this value.
  Interface uint32

// Inet4 pktinfo representation used by `syscall`. Inspect `Ifindex`, `Spec_dst` and `Addr` on the resulting value.
type Inet4Pktinfo struct{}

  // Interface index identifying the network device in the current namespace.
  Ifindex int32

  // in_addr
  Spec_dst [4]byte

  // in_addr
  Addr [4]byte

// Inet6 pktinfo representation used by `syscall`. Inspect `Addr` and `Ifindex` on the resulting value.
type Inet6Pktinfo struct{}

  // in6_addr
  Addr [16]byte

  // Interface index identifying the network device in the current namespace.
  Ifindex uint32

// I pv6 mtu info representation used by `syscall`. Returned by `syscall.GetsockoptIPv6MTUInfo()`.
type IPv6MTUInfo struct{}

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr RawSockaddrInet6

  // Mtu in the kernel’s `IPv6MTUInfo` structure. Use the target platform’s definition when interpreting this value.
  Mtu uint32

// Icm pv6 filter representation used by `syscall`. Pass to `syscall.SetsockoptICMPv6Filter()`.
type ICMPv6Filter struct{}

  // Data in the kernel’s `ICMPv6Filter` structure. The layout follows the target architecture’s ABI.
  Data [8]uint32

// Ucred representation used by `syscall`. Pass to `syscall.UnixCredentials()`.
type Ucred struct{}

  // Process identifier associated with this record.
  Pid int32

  // Numeric owner identifier from the operating system. Resolve the account or group separately for display.
  Uid uint32

  // Numeric owner identifier from the operating system. Resolve the account or group separately for display.
  Gid uint32

// TCP info representation used by `syscall`. Inspect `State`, `Ca_state`, `Retransmits` and `Probes` on the resulting value.
type TCPInfo struct{}

  // State in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  State uint8

  // Ca state in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Ca_state uint8

  // Retransmits in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Retransmits uint8

  // Probes in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Probes uint8

  // Backoff in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Backoff uint8

  // Options in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Options uint8

  // Reserved space preserving the binary layout of `TCPInfo`. Leave this field at its zero value.
  Pad_cgo_0 [2]byte

  // Rto in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Rto uint32

  // Ato in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Ato uint32

  // Snd mss in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Snd_mss uint32

  // Rcv mss in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Rcv_mss uint32

  // Unacked in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Unacked uint32

  // Sacked in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Sacked uint32

  // Lost in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Lost uint32

  // Retrans in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Retrans uint32

  // Fackets in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Fackets uint32

  // Last data sent in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Last_data_sent uint32

  // Last ack sent in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Last_ack_sent uint32

  // Last data recv in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Last_data_recv uint32

  // Last ack recv in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Last_ack_recv uint32

  // Pmtu in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Pmtu uint32

  // Rcv ssthresh in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Rcv_ssthresh uint32

  // Smoothed estimate of the round-trip time for this connection.
  Rtt uint32

  // Estimated variation of the connection’s round-trip time.
  Rttvar uint32

  // Snd ssthresh in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Snd_ssthresh uint32

  // Snd cwnd in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Snd_cwnd uint32

  // Advmss in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Advmss uint32

  // Reordering in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Reordering uint32

  // Rcv rtt in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Rcv_rtt uint32

  // Rcv space in the kernel’s `TCPInfo` structure. Use the target platform’s definition when interpreting this value.
  Rcv_space uint32

  // Total retransmitted segments over this connection.
  Total_retrans uint32

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofSockaddrInet4

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1c`.
const SizeofSockaddrInet6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x70`.
const SizeofSockaddrAny

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6e`.
const SizeofSockaddrUnix

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const SizeofSockaddrLinklayer

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SizeofSockaddrNetlink

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SizeofLinger

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SizeofIPMreq

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SizeofIPMreqn

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const SizeofIPv6Mreq

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x38`.
const SizeofMsghdr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofCmsghdr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SizeofInet4Pktinfo

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const SizeofInet6Pktinfo

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const SizeofIPv6MTUInfo

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const SizeofICMPv6Filter

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SizeofUcred

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x68`.
const SizeofTCPInfo

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IFA_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFA_ADDRESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IFA_LOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IFA_LABEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IFA_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const IFA_ANYCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const IFA_CACHEINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IFA_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const IFLA_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IFLA_ADDRESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const IFLA_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const IFLA_IFNAME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IFLA_MTU

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const IFLA_LINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const IFLA_QDISC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const IFLA_STATS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const IFLA_COST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const IFLA_PRIORITY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const IFLA_MASTER

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const IFLA_WIRELESS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const IFLA_PROTINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const IFLA_TXQLEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const IFLA_MAP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const IFLA_WEIGHT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const IFLA_OPERSTATE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x11`.
const IFLA_LINKMODE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const IFLA_LINKINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const IFLA_NET_NS_PID

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const IFLA_IFALIAS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1d`.
const IFLA_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RT_SCOPE_UNIVERSE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc8`.
const RT_SCOPE_SITE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfd`.
const RT_SCOPE_LINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfe`.
const RT_SCOPE_HOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const RT_SCOPE_NOWHERE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RT_TABLE_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfc`.
const RT_TABLE_COMPAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfd`.
const RT_TABLE_DEFAULT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xfe`.
const RT_TABLE_MAIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xff`.
const RT_TABLE_LOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xffffffff`.
const RT_TABLE_MAX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RTA_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTA_DST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTA_SRC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RTA_IIF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTA_OIF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const RTA_GATEWAY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const RTA_PRIORITY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const RTA_PREFSRC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTA_METRICS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RTA_MULTIPATH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTA_FLOW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const RTA_CACHEINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const RTA_TABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RTN_UNSPEC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTN_UNICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTN_LOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RTN_BROADCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTN_ANYCAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const RTN_MULTICAST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const RTN_BLACKHOLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const RTN_UNREACHABLE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTN_PROHIBIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RTN_THROW

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const RTN_NAT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTN_XRESOLVE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const RTNLGRP_NONE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const RTNLGRP_LINK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const RTNLGRP_NOTIFY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const RTNLGRP_NEIGH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const RTNLGRP_TC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const RTNLGRP_IPV4_IFADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const RTNLGRP_IPV4_MROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const RTNLGRP_IPV4_ROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const RTNLGRP_IPV4_RULE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const RTNLGRP_IPV6_IFADDR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const RTNLGRP_IPV6_MROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const RTNLGRP_IPV6_ROUTE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const RTNLGRP_IPV6_IFINFO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x12`.
const RTNLGRP_IPV6_PREFIX

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x13`.
const RTNLGRP_IPV6_RULE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const RTNLGRP_ND_USEROPT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofNlMsghdr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x14`.
const SizeofNlMsgerr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const SizeofRtGenmsg

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const SizeofNlAttr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const SizeofRtAttr

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofIfInfomsg

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SizeofIfAddrmsg

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const SizeofRtMsg

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SizeofRtNexthop

// Nl msghdr representation used by `syscall`. Inspect `Len`, `Type`, `Flags` and `Seq` on the resulting value.
type NlMsghdr struct{}

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Type in the kernel’s `NlMsghdr` structure. Use the target platform’s definition when interpreting this value.
  Type uint16

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint16

  // Seq in the kernel’s `NlMsghdr` structure. Use the target platform’s definition when interpreting this value.
  Seq uint32

  // Process identifier associated with this record.
  Pid uint32

// Nl msgerr representation used by `syscall`. Inspect `Error` and `Msg` on the resulting value.
type NlMsgerr struct{}

  // Error in the kernel’s `NlMsgerr` structure. Use the target platform’s definition when interpreting this value.
  Error int32

  // Message in the kernel’s `NlMsgerr` structure. Use the target platform’s definition when interpreting this value.
  Msg NlMsghdr

// Rt genmsg representation used by `syscall`. Inspect `Family` on the resulting value.
type RtGenmsg struct{}

  // Address family identifying the layout of the socket address.
  Family uint8

// Nl attribute representation used by `syscall`. Inspect `Len` and `Type` on the resulting value.
type NlAttr struct{}

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint16

  // Type in the kernel’s `NlAttr` structure. Use the target platform’s definition when interpreting this value.
  Type uint16

// Rt attribute representation used by `syscall`. Inspect `Len` and `Type` on the resulting value.
type RtAttr struct{}

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint16

  // Type in the kernel’s `RtAttr` structure. Use the target platform’s definition when interpreting this value.
  Type uint16

// If infomsg representation used by `syscall`. Inspect `Family`, `X__ifi_pad`, `Type` and `Index` on the resulting value.
type IfInfomsg struct{}

  // Address family identifying the layout of the socket address.
  Family uint8

  // Reserved space preserving the binary layout of `IfInfomsg`. Leave this field at its zero value.
  X__ifi_pad uint8

  // Type in the kernel’s `IfInfomsg` structure. Use the target platform’s definition when interpreting this value.
  Type uint16

  // Index in the kernel’s `IfInfomsg` structure. Use the target platform’s definition when interpreting this value.
  Index int32

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

  // Change in the kernel’s `IfInfomsg` structure. Use the target platform’s definition when interpreting this value.
  Change uint32

// If addrmsg representation used by `syscall`. Inspect `Family`, `Prefixlen`, `Flags` and `Scope` on the resulting value.
type IfAddrmsg struct{}

  // Address family identifying the layout of the socket address.
  Family uint8

  // Prefixlen in the kernel’s `IfAddrmsg` structure. Use the target platform’s definition when interpreting this value.
  Prefixlen uint8

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint8

  // Scope in the kernel’s `IfAddrmsg` structure. Use the target platform’s definition when interpreting this value.
  Scope uint8

  // Index in the kernel’s `IfAddrmsg` structure. Use the target platform’s definition when interpreting this value.
  Index uint32

// Rt message representation used by `syscall`. Inspect `Family`, `Dst_len`, `Src_len` and `Tos` on the resulting value.
type RtMsg struct{}

  // Address family identifying the layout of the socket address.
  Family uint8

  // Destination length in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Dst_len uint8

  // Source length in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Src_len uint8

  // Tos in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Tos uint8

  // Table in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Table uint8

  // Protocol in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Protocol uint8

  // Scope in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Scope uint8

  // Type in the kernel’s `RtMsg` structure. Use the target platform’s definition when interpreting this value.
  Type uint8

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

// Rt nexthop representation used by `syscall`. Inspect `Len`, `Flags`, `Hops` and `Ifindex` on the resulting value.
type RtNexthop struct{}

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint16

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint8

  // Hops in the kernel’s `RtNexthop` structure. Use the target platform’s definition when interpreting this value.
  Hops uint8

  // Interface index identifying the network device in the current namespace.
  Ifindex int32

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const SizeofSockFilter

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofSockFprog

// Sock filter representation used by `syscall`. Pass to `syscall.AttachLsf()`.
type SockFilter struct{}

  // Code in the kernel’s `SockFilter` structure. Use the target platform’s definition when interpreting this value.
  Code uint16

  // Jt in the kernel’s `SockFilter` structure. Use the target platform’s definition when interpreting this value.
  Jt uint8

  // Jf in the kernel’s `SockFilter` structure. Use the target platform’s definition when interpreting this value.
  Jf uint8

  // K in the kernel’s `SockFilter` structure. Use the target platform’s definition when interpreting this value.
  K uint32

// Sock fprog representation used by `syscall`. Inspect `Len`, `Pad_cgo_0` and `Filter` on the resulting value.
type SockFprog struct{}

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint16

  // Reserved space preserving the binary layout of `SockFprog`. Leave this field at its zero value.
  Pad_cgo_0 [6]byte

  // Filter in the kernel’s `SockFprog` structure. The layout follows the target architecture’s ABI.
  Filter *SockFilter

// Inotify event representation used by `syscall`. Inspect `Wd`, `Mask`, `Cookie` and `Len` on the resulting value.
type InotifyEvent struct{}

  // Wd in the kernel’s `InotifyEvent` structure. Use the target platform’s definition when interpreting this value.
  Wd int32

  // Mask in the kernel’s `InotifyEvent` structure. Use the target platform’s definition when interpreting this value.
  Mask uint32

  // Cookie in the kernel’s `InotifyEvent` structure. Use the target platform’s definition when interpreting this value.
  Cookie uint32

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Name in the kernel’s `InotifyEvent` structure. The layout follows the target architecture’s ABI.
  Name [0]uint8

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const SizeofInotifyEvent

// Fd set representation used by `syscall`. Pass to `syscall.Select()`.
type FdSet struct{}

  // Bits in the kernel’s `FdSet` structure. The layout follows the target architecture’s ABI.
  Bits [16]int64

// Sysinfo t representation used by `syscall`. Pass to `syscall.Sysinfo()`.
type Sysinfo_t struct{}

  // Uptime in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Uptime int64

  // Loads in the kernel’s `Sysinfo_t` structure. The layout follows the target architecture’s ABI.
  Loads [3]uint64

  // Totalram in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Totalram uint64

  // Freeram in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Freeram uint64

  // Sharedram in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Sharedram uint64

  // Bufferram in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Bufferram uint64

  // Totalswap in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Totalswap uint64

  // Freeswap in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Freeswap uint64

  // Procs in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Procs uint16

  // Reserved space preserving the binary layout of `Sysinfo_t`. Leave this field at its zero value.
  Pad uint16

  // Reserved space preserving the binary layout of `Sysinfo_t`. Leave this field at its zero value.
  Pad_cgo_0 [4]byte

  // Totalhigh in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Totalhigh uint64

  // Freehigh in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Freehigh uint64

  // Unit in the kernel’s `Sysinfo_t` structure. Use the target platform’s definition when interpreting this value.
  Unit uint32

  // X f in the kernel’s `Sysinfo_t` structure. The layout follows the target architecture’s ABI.
  X_f [0]byte

  // Reserved space preserving the binary layout of `Sysinfo_t`. Leave this field at its zero value.
  Pad_cgo_1 [4]byte

// Utsname representation used by `syscall`. Pass to `syscall.Uname()`.
type Utsname struct{}

  // Sysname in the kernel’s `Utsname` structure. The layout follows the target architecture’s ABI.
  Sysname [65]int8

  // Nodename in the kernel’s `Utsname` structure. The layout follows the target architecture’s ABI.
  Nodename [65]int8

  // Release in the kernel’s `Utsname` structure. The layout follows the target architecture’s ABI.
  Release [65]int8

  // Version in the kernel’s `Utsname` structure. The layout follows the target architecture’s ABI.
  Version [65]int8

  // Target machine architecture encoded in the COFF file header.
  Machine [65]int8

  // Domainname in the kernel’s `Utsname` structure. The layout follows the target architecture’s ABI.
  Domainname [65]int8

// Ustat t representation used by `syscall`. Pass to `syscall.Ustat()`.
type Ustat_t struct{}

  // Tfree in the kernel’s `Ustat_t` structure. Use the target platform’s definition when interpreting this value.
  Tfree int32

  // Reserved space preserving the binary layout of `Ustat_t`. Leave this field at its zero value.
  Pad_cgo_0 [4]byte

  // Tinode in the kernel’s `Ustat_t` structure. Use the target platform’s definition when interpreting this value.
  Tinode uint64

  // Fname in the kernel’s `Ustat_t` structure. The layout follows the target architecture’s ABI.
  Fname [6]int8

  // Fpack in the kernel’s `Ustat_t` structure. The layout follows the target architecture’s ABI.
  Fpack [6]int8

  // Reserved space preserving the binary layout of `Ustat_t`. Leave this field at its zero value.
  Pad_cgo_1 [4]byte

// Epoll event representation used by `syscall`. Pass to `syscall.EpollCtl()` and `syscall.EpollWait()`.
type EpollEvent struct{}

  // Events in the kernel’s `EpollEvent` structure. Use the target platform’s definition when interpreting this value.
  Events uint32

  // File descriptor tracked by the operating system.
  Fd int32

  // Reserved space preserving the binary layout of `EpollEvent`. Leave this field at its zero value.
  Pad int32

// Termios representation used by `syscall`. Inspect `Iflag`, `Oflag`, `Cflag` and `Lflag` on the resulting value.
type Termios struct{}

  // Iflag in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Iflag uint32

  // Oflag in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Oflag uint32

  // Cflag in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Cflag uint32

  // Lflag in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Lflag uint32

  // Line in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Line uint8

  // Cc in the kernel’s `Termios` structure. The layout follows the target architecture’s ABI.
  Cc [32]uint8

  // Reserved space preserving the binary layout of `Termios`. Leave this field at its zero value.
  Pad_cgo_0 [3]byte

  // Ispeed in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Ispeed uint32

  // Ospeed in the kernel’s `Termios` structure. Use the target platform’s definition when interpreting this value.
  Ospeed uint32

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const VINTR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const VQUIT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const VERASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const VKILL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const VEOF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const VTIME

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const VMIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const VSWTC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const VSTART

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const VSTOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const VSUSP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const VEOL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const VREPRINT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const VDISCARD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const VWERASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const VLNEXT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const VEOL2

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const IGNBRK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const BRKINT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const IGNPAR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const PARMRK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const INPCK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const ISTRIP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const INLCR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const IGNCR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const ICRNL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const IUCLC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const IXON

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const IXANY

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const IXOFF

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2000`.
const IMAXBEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const IUTF8

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const OPOST

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const OLCUC

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const ONLCR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const OCRNL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const ONOCR

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const ONLRET

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const OFILL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const OFDEL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const B0

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const B50

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const B75

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x3`.
const B110

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const B134

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5`.
const B150

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x6`.
const B200

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x7`.
const B300

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const B600

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x9`.
const B1200

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xa`.
const B1800

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xb`.
const B2400

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xc`.
const B4800

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xd`.
const B9600

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xe`.
const B19200

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0xf`.
const B38400

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30`.
const CSIZE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x0`.
const CS5

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const CS6

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const CS7

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x30`.
const CS8

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const CSTOPB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const CREAD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const PARENB

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const PARODD

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const HUPCL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const CLOCAL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1001`.
const B57600

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1002`.
const B115200

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1003`.
const B230400

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1004`.
const B460800

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1005`.
const B500000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1006`.
const B576000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1007`.
const B921600

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1008`.
const B1000000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1009`.
const B1152000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100a`.
const B1500000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100b`.
const B2000000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100c`.
const B2500000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100d`.
const B3000000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100e`.
const B3500000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100f`.
const B4000000

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1`.
const ISIG

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x2`.
const ICANON

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4`.
const XCASE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8`.
const ECHO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x10`.
const ECHOE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x20`.
const ECHOK

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x40`.
const ECHONL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x80`.
const NOFLSH

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x100`.
const TOSTOP

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x200`.
const ECHOCTL

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x400`.
const ECHOPRT

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x800`.
const ECHOKE

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x1000`.
const FLUSHO

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x4000`.
const PENDIN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x8000`.
const IEXTEN

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5401`.
const TCGETS

// Use the symbolic name because the value can vary by target. On linux/amd64 its value is `0x5402`.
const TCSETS
