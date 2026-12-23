"""
Standard errno system symbols.
"""

errorcode: Mapping[int, str]
"""
Dictionary providing a mapping from the errno value to the string name in the underlying system.  For instance, `errno.errorcode[errno.EPERM]` maps to `'EPERM'`.
"""

EPERM: int
"""
Operation not permitted. This error is mapped to the exception
"""

ENOENT: int
"""
No such file or directory. This error is mapped to the exception
"""

ESRCH: int
"""
No such process. This error is mapped to the exception
"""

EINTR: int
"""
Interrupted system call. This error is mapped to the exception
"""

EIO: int
"""
Compare `exc.errno` with `errno.EIO` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENXIO: int
"""
No such device or address
"""

E2BIG: int
"""
Arg list too long
"""

ENOEXEC: int
"""
Exec format error
"""

EBADF: int
"""
Bad file number
"""

ECHILD: int
"""
No child processes. This error is mapped to the exception
"""

EAGAIN: int
"""
Try again. This error is mapped to the exception `BlockingIOError`.
"""

ENOMEM: int
"""
Compare `exc.errno` with `errno.ENOMEM` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EACCES: int
"""
Permission denied.  This error is mapped to the exception
"""

EFAULT: int
"""
Compare `exc.errno` with `errno.EFAULT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EBUSY: int
"""
Device or resource busy
"""

EEXIST: int
"""
File exists. This error is mapped to the exception
"""

EXDEV: int
"""
Cross-device link
"""

ENODEV: int
"""
Compare `exc.errno` with `errno.ENODEV` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENOTDIR: int
"""
Not a directory. This error is mapped to the exception
"""

EISDIR: int
"""
Is a directory. This error is mapped to the exception
"""

EINVAL: int
"""
Invalid argument
"""

ENFILE: int
"""
File table overflow
"""

EMFILE: int
"""
Too many open files
"""

ENOTTY: int
"""
Not a typewriter
"""

ETXTBSY: int
"""
Compare `exc.errno` with `errno.ETXTBSY` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EFBIG: int
"""
Compare `exc.errno` with `errno.EFBIG` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENOSPC: int
"""
No space left on device
"""

ESPIPE: int
"""
Compare `exc.errno` with `errno.ESPIPE` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EROFS: int
"""
Read-only file system
"""

EMLINK: int
"""
Compare `exc.errno` with `errno.EMLINK` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EPIPE: int
"""
Broken pipe. This error is mapped to the exception
"""

EDOM: int
"""
Math argument out of domain of func
"""

ERANGE: int
"""
Math result not representable
"""

EDEADLK: int
"""
Resource deadlock would occur
"""

ENAMETOOLONG: int
"""
File name too long
"""

ENOLCK: int
"""
No record locks available
"""

ENOSYS: int
"""
Function not implemented
"""

ENOTEMPTY: int
"""
Directory not empty
"""

ELOOP: int
"""
Too many symbolic links encountered
"""

EWOULDBLOCK: int
"""
Operation would block. This error is mapped to the exception
"""

ENOMSG: int
"""
No message of desired type
"""

EIDRM: int
"""
Identifier removed
"""

ENOSTR: int
"""
Device not a stream
"""

ENODATA: int
"""
No data available
"""

ETIME: int
"""
Compare `exc.errno` with `errno.ETIME` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENOSR: int
"""
Out of streams resources
"""

EREMOTE: int
"""
Object is remote
"""

ENOLINK: int
"""
Link has been severed
"""

EPROTO: int
"""
Compare `exc.errno` with `errno.EPROTO` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EBADMSG: int
"""
Not a data message
"""

EOVERFLOW: int
"""
Value too large for defined data type
"""

EILSEQ: int
"""
Illegal byte sequence
"""

EUSERS: int
"""
Compare `exc.errno` with `errno.EUSERS` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENOTSOCK: int
"""
Socket operation on non-socket
"""

EDESTADDRREQ: int
"""
Destination address required
"""

EMSGSIZE: int
"""
Message too long
"""

EPROTOTYPE: int
"""
Protocol wrong type for socket
"""

ENOPROTOOPT: int
"""
Protocol not available
"""

EPROTONOSUPPORT: int
"""
Protocol not supported
"""

ESOCKTNOSUPPORT: int
"""
Socket type not supported
"""

ENOTSUP: int
"""
Operation not supported
"""

EOPNOTSUPP: int
"""
Operation not supported on transport endpoint
"""

EPFNOSUPPORT: int
"""
Protocol family not supported
"""

EAFNOSUPPORT: int
"""
Address family not supported by protocol
"""

EADDRINUSE: int
"""
Address already in use
"""

EADDRNOTAVAIL: int
"""
Cannot assign requested address
"""

ENETDOWN: int
"""
Network is down
"""

ENETUNREACH: int
"""
Network is unreachable
"""

ENETRESET: int
"""
Network dropped connection because of reset
"""

ECONNABORTED: int
"""
Software caused connection abort. This error is mapped to the exception `ConnectionAbortedError`.
"""

ECONNRESET: int
"""
Connection reset by peer. This error is mapped to the exception
"""

ENOBUFS: int
"""
No buffer space available
"""

EISCONN: int
"""
Transport endpoint is already connected
"""

ENOTCONN: int
"""
Transport endpoint is not connected
"""

ESHUTDOWN: int
"""
Cannot send after transport endpoint shutdown. This error is mapped to the exception `BrokenPipeError`.
"""

ETOOMANYREFS: int
"""
Too many references: cannot splice
"""

ETIMEDOUT: int
"""
Connection timed out. This error is mapped to the exception
"""

ECONNREFUSED: int
"""
Connection refused. This error is mapped to the exception
"""

EHOSTDOWN: int
"""
Compare `exc.errno` with `errno.EHOSTDOWN` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EHOSTUNREACH: int
"""
No route to host
"""

EALREADY: int
"""
Operation already in progress. This error is mapped to the exception `BlockingIOError`.
"""

EINPROGRESS: int
"""
Operation now in progress. This error is mapped to the exception
"""

ESTALE: int
"""
Stale NFS file handle
"""

EDQUOT: int
"""
Compare `exc.errno` with `errno.EDQUOT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ECANCELED: int
"""
Operation canceled
"""

ENOTRECOVERABLE: int
"""
State not recoverable
"""

EOWNERDEAD: int
"""
Compare `exc.errno` with `errno.EOWNERDEAD` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ELOCKUNMAPPED: int
"""
Locked lock was unmapped
"""

ENOTACTIVE: int
"""
Facility is not active
"""

ENOTBLK: int
"""
Block device required
"""

EMULTIHOP: int
"""
Multihop attempted
"""

EAUTH: int
"""
Authentication error
"""

EBADARCH: int
"""
Bad CPU type in executable
"""

EBADEXEC: int
"""
Bad executable (or shared library)
"""

EBADMACHO: int
"""
Malformed Mach-o file
"""

EBADRPC: int
"""
RPC struct is bad
"""

EDEVERR: int
"""
Compare `exc.errno` with `errno.EDEVERR` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EFTYPE: int
"""
Inappropriate file type or format
"""

ENEEDAUTH: int
"""
Need authenticator
"""

ENOATTR: int
"""
Attribute not found
"""

ENOPOLICY: int
"""
Policy not found
"""

EPROCLIM: int
"""
Too many processes
"""

EPROCUNAVAIL: int
"""
Bad procedure for program
"""

EPROGMISMATCH: int
"""
Program version wrong
"""

EPROGUNAVAIL: int
"""
RPC prog. not avail
"""

EPWROFF: int
"""
Device power is off
"""

ERPCMISMATCH: int
"""
RPC version wrong
"""

ESHLIBVERS: int
"""
Shared library version mismatch
"""

EQFULL: int
"""
Interface output queue is full
"""

ENOTCAPABLE: int
"""
Capabilities insufficient. This error is mapped to the exception
"""

EDEADLOCK: int
"""
File locking deadlock error
"""

ECHRNG: int
"""
Channel number out of range
"""

EL2NSYNC: int
"""
Level 2 not synchronized
"""

EL3HLT: int
"""
Compare `exc.errno` with `errno.EL3HLT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EL3RST: int
"""
Compare `exc.errno` with `errno.EL3RST` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ELNRNG: int
"""
Link number out of range
"""

EUNATCH: int
"""
Protocol driver not attached
"""

ENOCSI: int
"""
No CSI structure available
"""

EL2HLT: int
"""
Compare `exc.errno` with `errno.EL2HLT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EBADE: int
"""
Invalid exchange
"""

EBADR: int
"""
Invalid request descriptor
"""

EXFULL: int
"""
Compare `exc.errno` with `errno.EXFULL` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ENOANO: int
"""
Compare `exc.errno` with `errno.ENOANO` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EBADRQC: int
"""
Invalid request code
"""

EBADSLT: int
"""
Compare `exc.errno` with `errno.EBADSLT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

EBFONT: int
"""
Bad font file format
"""

ENONET: int
"""
Machine is not on the network
"""

ENOPKG: int
"""
Package not installed
"""

EADV: int
"""
Advertise error
"""

ESRMNT: int
"""
Compare `exc.errno` with `errno.ESRMNT` when handling `OSError`. Use `os.strerror(exc.errno)` for the system message.
"""

ECOMM: int
"""
Communication error on send
"""

EDOTDOT: int
"""
RFS specific error
"""

ENOTUNIQ: int
"""
Name not unique on network
"""

EBADFD: int
"""
File descriptor in bad state
"""

EREMCHG: int
"""
Remote address changed
"""

ELIBACC: int
"""
Can not access a needed shared library
"""

ELIBBAD: int
"""
Accessing a corrupted shared library
"""

ELIBSCN: int
"""
.lib section in a.out corrupted
"""

ELIBMAX: int
"""
Attempting to link in too many shared libraries
"""

ELIBEXEC: int
"""
Cannot exec a shared library directly
"""

ERESTART: int
"""
Interrupted system call should be restarted
"""

ESTRPIPE: int
"""
Streams pipe error
"""

EUCLEAN: int
"""
Structure needs cleaning
"""

ENOTNAM: int
"""
Not a XENIX named type file
"""

ENAVAIL: int
"""
No XENIX semaphores available
"""

EISNAM: int
"""
Is a named type file
"""

EREMOTEIO: int
"""
Remote I/O error
"""

EKEYEXPIRED: int
"""
Key has expired
"""

EKEYREJECTED: int
"""
Key was rejected by service
"""

EKEYREVOKED: int
"""
Key has been revoked
"""

EMEDIUMTYPE: int
"""
Wrong medium type
"""

ENOKEY: int
"""
Required key not available
"""

ENOMEDIUM: int
"""
No medium found
"""

ERFKILL: int
"""
Operation not possible due to RF-kill
"""

EHWPOISON: int
"""
Memory page has hardware error.
"""

WSABASEERR: int
"""
Reference `errno.WSABASEERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSABASEERR')` on other platforms.
"""

WSAEACCES: int
"""
Reference `errno.WSAEACCES` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEACCES')` on other platforms.
"""

WSAEADDRINUSE: int
"""
Reference `errno.WSAEADDRINUSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEADDRINUSE')` on other platforms.
"""

WSAEADDRNOTAVAIL: int
"""
Reference `errno.WSAEADDRNOTAVAIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEADDRNOTAVAIL')` on other platforms.
"""

WSAEAFNOSUPPORT: int
"""
Reference `errno.WSAEAFNOSUPPORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEAFNOSUPPORT')` on other platforms.
"""

WSAEALREADY: int
"""
Reference `errno.WSAEALREADY` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEALREADY')` on other platforms.
"""

WSAEBADF: int
"""
Reference `errno.WSAEBADF` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEBADF')` on other platforms.
"""

WSAECONNABORTED: int
"""
Reference `errno.WSAECONNABORTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAECONNABORTED')` on other platforms.
"""

WSAECONNREFUSED: int
"""
Reference `errno.WSAECONNREFUSED` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAECONNREFUSED')` on other platforms.
"""

WSAECONNRESET: int
"""
Reference `errno.WSAECONNRESET` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAECONNRESET')` on other platforms.
"""

WSAEDESTADDRREQ: int
"""
Reference `errno.WSAEDESTADDRREQ` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEDESTADDRREQ')` on other platforms.
"""

WSAEDISCON: int
"""
Reference `errno.WSAEDISCON` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEDISCON')` on other platforms.
"""

WSAEDQUOT: int
"""
Reference `errno.WSAEDQUOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEDQUOT')` on other platforms.
"""

WSAEFAULT: int
"""
Reference `errno.WSAEFAULT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEFAULT')` on other platforms.
"""

WSAEHOSTDOWN: int
"""
Reference `errno.WSAEHOSTDOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEHOSTDOWN')` on other platforms.
"""

WSAEHOSTUNREACH: int
"""
Reference `errno.WSAEHOSTUNREACH` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEHOSTUNREACH')` on other platforms.
"""

WSAEINPROGRESS: int
"""
Reference `errno.WSAEINPROGRESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEINPROGRESS')` on other platforms.
"""

WSAEINTR: int
"""
Reference `errno.WSAEINTR` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEINTR')` on other platforms.
"""

WSAEINVAL: int
"""
Reference `errno.WSAEINVAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEINVAL')` on other platforms.
"""

WSAEISCONN: int
"""
Reference `errno.WSAEISCONN` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEISCONN')` on other platforms.
"""

WSAELOOP: int
"""
Reference `errno.WSAELOOP` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAELOOP')` on other platforms.
"""

WSAEMFILE: int
"""
Reference `errno.WSAEMFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEMFILE')` on other platforms.
"""

WSAEMSGSIZE: int
"""
Reference `errno.WSAEMSGSIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEMSGSIZE')` on other platforms.
"""

WSAENAMETOOLONG: int
"""
Reference `errno.WSAENAMETOOLONG` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENAMETOOLONG')` on other platforms.
"""

WSAENETDOWN: int
"""
Reference `errno.WSAENETDOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENETDOWN')` on other platforms.
"""

WSAENETRESET: int
"""
Reference `errno.WSAENETRESET` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENETRESET')` on other platforms.
"""

WSAENETUNREACH: int
"""
Reference `errno.WSAENETUNREACH` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENETUNREACH')` on other platforms.
"""

WSAENOBUFS: int
"""
Reference `errno.WSAENOBUFS` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENOBUFS')` on other platforms.
"""

WSAENOPROTOOPT: int
"""
Reference `errno.WSAENOPROTOOPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENOPROTOOPT')` on other platforms.
"""

WSAENOTCONN: int
"""
Reference `errno.WSAENOTCONN` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENOTCONN')` on other platforms.
"""

WSAENOTEMPTY: int
"""
Reference `errno.WSAENOTEMPTY` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENOTEMPTY')` on other platforms.
"""

WSAENOTSOCK: int
"""
Reference `errno.WSAENOTSOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAENOTSOCK')` on other platforms.
"""

WSAEOPNOTSUPP: int
"""
Reference `errno.WSAEOPNOTSUPP` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEOPNOTSUPP')` on other platforms.
"""

WSAEPFNOSUPPORT: int
"""
Reference `errno.WSAEPFNOSUPPORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEPFNOSUPPORT')` on other platforms.
"""

WSAEPROCLIM: int
"""
Reference `errno.WSAEPROCLIM` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEPROCLIM')` on other platforms.
"""

WSAEPROTONOSUPPORT: int
"""
Reference `errno.WSAEPROTONOSUPPORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEPROTONOSUPPORT')` on other platforms.
"""

WSAEPROTOTYPE: int
"""
Reference `errno.WSAEPROTOTYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEPROTOTYPE')` on other platforms.
"""

WSAEREMOTE: int
"""
Reference `errno.WSAEREMOTE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEREMOTE')` on other platforms.
"""

WSAESHUTDOWN: int
"""
Reference `errno.WSAESHUTDOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAESHUTDOWN')` on other platforms.
"""

WSAESOCKTNOSUPPORT: int
"""
Reference `errno.WSAESOCKTNOSUPPORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAESOCKTNOSUPPORT')` on other platforms.
"""

WSAESTALE: int
"""
Reference `errno.WSAESTALE` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAESTALE')` on other platforms.
"""

WSAETIMEDOUT: int
"""
Reference `errno.WSAETIMEDOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAETIMEDOUT')` on other platforms.
"""

WSAETOOMANYREFS: int
"""
Reference `errno.WSAETOOMANYREFS` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAETOOMANYREFS')` on other platforms.
"""

WSAEUSERS: int
"""
Reference `errno.WSAEUSERS` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEUSERS')` on other platforms.
"""

WSAEWOULDBLOCK: int
"""
Reference `errno.WSAEWOULDBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAEWOULDBLOCK')` on other platforms.
"""

WSANOTINITIALISED: int
"""
Reference `errno.WSANOTINITIALISED` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSANOTINITIALISED')` on other platforms.
"""

WSASYSNOTREADY: int
"""
Reference `errno.WSASYSNOTREADY` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSASYSNOTREADY')` on other platforms.
"""

WSAVERNOTSUPPORTED: int
"""
Reference `errno.WSAVERNOTSUPPORTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(errno, 'WSAVERNOTSUPPORTED')` on other platforms.
"""
