/// Argument list too long. Compare `errno` with `E2BIG` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define E2BIG

/// Permission denied. Compare `errno` with `EACCES` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EACCES

/// Address in use. Compare `errno` with `EADDRINUSE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EADDRINUSE

/// Address not available. Compare `errno` with `EADDRNOTAVAIL` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EADDRNOTAVAIL

/// Address family not supported. Compare `errno` with `EAFNOSUPPORT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EAFNOSUPPORT

/// Resource unavailable, try again. Compare `errno` with `EAGAIN` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EAGAIN

/// Connection already in progress. Compare `errno` with `EALREADY` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EALREADY

/// Bad file descriptor. Compare `errno` with `EBADF` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EBADF

/// Bad message. Compare `errno` with `EBADMSG` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EBADMSG

/// Device or resource busy. Compare `errno` with `EBUSY` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EBUSY

/// Operation canceled. Compare `errno` with `ECANCELED` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ECANCELED

/// No child processes. Compare `errno` with `ECHILD` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ECHILD

/// Connection aborted. Compare `errno` with `ECONNABORTED` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ECONNABORTED

/// Connection refused. Compare `errno` with `ECONNREFUSED` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ECONNREFUSED

/// Connection reset. Compare `errno` with `ECONNRESET` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ECONNRESET

/// Resource deadlock would occur. Compare `errno` with `EDEADLK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EDEADLK

/// Destination address required. Compare `errno` with `EDESTADDRREQ` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EDESTADDRREQ

/// File exists. Compare `errno` with `EEXIST` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EEXIST

/// Bad address. Compare `errno` with `EFAULT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EFAULT

/// File too large. Compare `errno` with `EFBIG` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EFBIG

/// Host is unreachable. Compare `errno` with `EHOSTUNREACH` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EHOSTUNREACH

/// Identifier removed. Compare `errno` with `EIDRM` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EIDRM

/// Illegal byte sequence. Compare `errno` with `EILSEQ` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EILSEQ

/// Operation in progress. Compare `errno` with `EINPROGRESS` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EINPROGRESS

/// Interrupted function. Compare `errno` with `EINTR` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EINTR

/// Invalid argument. Compare `errno` with `EINVAL` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EINVAL

/// I/O error. Compare `errno` with `EIO` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EIO

/// Socket is connected. Compare `errno` with `EISCONN` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EISCONN

/// Is a directory. Compare `errno` with `EISDIR` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EISDIR

/// Too many levels of symbolic links. Compare `errno` with `ELOOP` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ELOOP

/// File descriptor value too large. Compare `errno` with `EMFILE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EMFILE

/// Too many links. Compare `errno` with `EMLINK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EMLINK

/// Message too large. Compare `errno` with `EMSGSIZE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EMSGSIZE

/// Filename too long. Compare `errno` with `ENAMETOOLONG` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENAMETOOLONG

/// Network is down. Compare `errno` with `ENETDOWN` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENETDOWN

/// Connection aborted by network. Compare `errno` with `ENETRESET` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENETRESET

/// Network unreachable. Compare `errno` with `ENETUNREACH` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENETUNREACH

/// Too many files open in system. Compare `errno` with `ENFILE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENFILE

/// No buffer space available. Compare `errno` with `ENOBUFS` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOBUFS

/// No message is available on the STREAM head read queue. Compare `errno` with `ENODATA` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENODATA

/// No such device. Compare `errno` with `ENODEV` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENODEV

/// No such file or directory. Compare `errno` with `ENOENT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOENT

/// Executable file format error. Compare `errno` with `ENOEXEC` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOEXEC

/// No locks available. Compare `errno` with `ENOLCK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOLCK

/// Link has been severed. Compare `errno` with `ENOLINK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOLINK

/// Not enough space. Compare `errno` with `ENOMEM` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOMEM

/// No message of the desired type. Compare `errno` with `ENOMSG` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOMSG

/// Protocol not available. Compare `errno` with `ENOPROTOOPT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOPROTOOPT

/// No space left on device. Compare `errno` with `ENOSPC` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOSPC

/// No STREAM resources. Compare `errno` with `ENOSR` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOSR

/// Not a STREAM. Compare `errno` with `ENOSTR` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOSTR

/// Function not supported. Compare `errno` with `ENOSYS` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOSYS

/// The socket is not connected. Compare `errno` with `ENOTCONN` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTCONN

/// Not a directory. Compare `errno` with `ENOTDIR` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTDIR

/// Directory not empty. Compare `errno` with `ENOTEMPTY` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTEMPTY

/// State not recoverable. Compare `errno` with `ENOTRECOVERABLE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTRECOVERABLE

/// Not a socket. Compare `errno` with `ENOTSOCK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTSOCK

/// Not supported. Compare `errno` with `ENOTSUP` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTSUP

/// Inappropriate I/O control operation. Compare `errno` with `ENOTTY` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENOTTY

/// No such device or address. Compare `errno` with `ENXIO` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ENXIO

/// Operation not supported on socket. Compare `errno` with `EOPNOTSUPP` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EOPNOTSUPP

/// Value too large to be stored in data type. Compare `errno` with `EOVERFLOW` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EOVERFLOW

/// Previous owner died. Compare `errno` with `EOWNERDEAD` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EOWNERDEAD

/// Operation not permitted. Compare `errno` with `EPERM` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EPERM

/// Broken pipe. Compare `errno` with `EPIPE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EPIPE

/// Protocol error. Compare `errno` with `EPROTO` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EPROTO

/// Protocol not supported. Compare `errno` with `EPROTONOSUPPORT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EPROTONOSUPPORT

/// Protocol wrong type for socket. Compare `errno` with `EPROTOTYPE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EPROTOTYPE

/// Read-only file system. Compare `errno` with `EROFS` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EROFS

/// Invalid seek. Compare `errno` with `ESPIPE` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ESPIPE

/// No such process. Compare `errno` with `ESRCH` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ESRCH

/// Stream ioctl() timeout. Compare `errno` with `ETIME` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ETIME

/// Connection timed out. Compare `errno` with `ETIMEDOUT` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ETIMEDOUT

/// Text file busy. Compare `errno` with `ETXTBSY` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define ETXTBSY

/// Operation would block. Compare `errno` with `EWOULDBLOCK` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EWOULDBLOCK

/// Cross-device link. Compare `errno` with `EXDEV` only after a call reports failure.
/// [cppreference](https://en.cppreference.com/w/cpp/error/errno_macros)
#define EXDEV
