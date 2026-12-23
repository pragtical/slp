import stat

/**
 * Import `stat` and use `stat.ST_MODE`.
 */
var ST_MODE

/**
 * Import `stat` and use `stat.ST_INO`.
 */
var ST_INO

/**
 * Import `stat` and use `stat.ST_DEV`.
 */
var ST_DEV

/**
 * Import `stat` and use `stat.ST_NLINK`.
 */
var ST_NLINK

/**
 * Import `stat` and use `stat.ST_UID`.
 */
var ST_UID

/**
 * Import `stat` and use `stat.ST_GID`.
 */
var ST_GID

/**
 * Import `stat` and use `stat.ST_SIZE`.
 */
var ST_SIZE

/**
 * Import `stat` and use `stat.ST_ATIME`.
 */
var ST_ATIME

/**
 * Import `stat` and use `stat.ST_MTIME`.
 */
var ST_MTIME

/**
 * Import `stat` and use `stat.ST_CTIME`.
 */
var ST_CTIME

/**
 * Return the portion of the file's mode that can be set by file.chmod().
 *
 * @param number mode
 * @returns number
 */
def S_IMODE(mode) {}

/**
 * Return the portion of the file's mode that describes the file type.
 *
 * @param number mode
 * @returns number
 */
def S_IFMT(mode) {}

/**
 * Import `stat` and use `stat.S_IFDIR`.
 */
var S_IFDIR

/**
 * Import `stat` and use `stat.S_IFCHR`.
 */
var S_IFCHR

/**
 * Import `stat` and use `stat.S_IFBLK`.
 */
var S_IFBLK

/**
 * Import `stat` and use `stat.S_IFREG`.
 */
var S_IFREG

/**
 * Import `stat` and use `stat.S_IFIFO`.
 */
var S_IFIFO

/**
 * Import `stat` and use `stat.S_IFLNK`.
 */
var S_IFLNK

/**
 * Import `stat` and use `stat.S_IFSOCK`.
 */
var S_IFSOCK

/**
 * Import `stat` and use `stat.S_IFDOOR`.
 */
var S_IFDOOR

/**
 * Import `stat` and use `stat.S_IFPORT`.
 */
var S_IFPORT

/**
 * Import `stat` and use `stat.S_IFWHT`.
 */
var S_IFWHT

/**
 * Return `true` if mode is from a directory.
 *
 * @param number mode
 * @returns number
 */
def S_ISDIR(mode) {}

/**
 * Return `true` if mode is from a character special device file.
 *
 * @param number mode
 * @returns number
 */
def S_ISCHR(mode) {}

/**
 * Return `true` if mode is from a block special device file.
 *
 * @param number mode
 * @returns number
 */
def S_ISBLK(mode) {}

/**
 * Return `true` if mode is from a regular file.
 *
 * @param number mode
 * @returns number
 */
def S_ISREG(mode) {}

/**
 * Return `true` if mode is from a FIFO (named pipe).
 *
 * @param number mode
 * @returns number
 */
def S_ISFIFO(mode) {}

/**
 * Return `true` if mode is from a symbolic link.
 *
 * @param number mode
 * @returns number
 */
def S_ISLNK(mode) {}

/**
 * Return `true` if mode is from a socket.
 *
 * @param number mode
 * @returns number
 */
def S_ISSOCK(mode) {}

/**
 * Return `true` if mode is from a door.
 *
 * @param number mode
 * @returns number
 */
def S_ISDOOR(mode) {}

/**
 * Return `true` if mode is from an event port.
 *
 * @param number mode
 * @returns number
 */
def S_ISPORT(mode) {}

/**
 * Return `true` if mode is from a whiteout.
 *
 * @param number mode
 * @returns number
 */
def S_ISWHT(mode) {}

/**
 * Import `stat` and use `stat.S_ISUID`.
 */
var S_ISUID

/**
 * Import `stat` and use `stat.S_ISGID`.
 */
var S_ISGID

/**
 * Import `stat` and use `stat.S_ENFMT`.
 */
var S_ENFMT

/**
 * Import `stat` and use `stat.S_ISVTX`.
 */
var S_ISVTX

/**
 * Import `stat` and use `stat.S_IREAD`.
 */
var S_IREAD

/**
 * Import `stat` and use `stat.S_IWRITE`.
 */
var S_IWRITE

/**
 * Import `stat` and use `stat.S_IEXEC`.
 */
var S_IEXEC

/**
 * Import `stat` and use `stat.S_IRWXU`.
 */
var S_IRWXU

/**
 * Import `stat` and use `stat.S_IRUSR`.
 */
var S_IRUSR

/**
 * Import `stat` and use `stat.S_IWUSR`.
 */
var S_IWUSR

/**
 * Import `stat` and use `stat.S_IXUSR`.
 */
var S_IXUSR

/**
 * Import `stat` and use `stat.S_IRWXG`.
 */
var S_IRWXG

/**
 * Import `stat` and use `stat.S_IRGRP`.
 */
var S_IRGRP

/**
 * Import `stat` and use `stat.S_IWGRP`.
 */
var S_IWGRP

/**
 * Import `stat` and use `stat.S_IXGRP`.
 */
var S_IXGRP

/**
 * Import `stat` and use `stat.S_IRWXO`.
 */
var S_IRWXO

/**
 * Import `stat` and use `stat.S_IROTH`.
 */
var S_IROTH

/**
 * Import `stat` and use `stat.S_IWOTH`.
 */
var S_IWOTH

/**
 * Import `stat` and use `stat.S_IXOTH`.
 */
var S_IXOTH

/**
 * Import `stat` and use `stat.UF_NODUMP`.
 */
var UF_NODUMP

/**
 * Import `stat` and use `stat.UF_IMMUTABLE`.
 */
var UF_IMMUTABLE

/**
 * Import `stat` and use `stat.UF_APPEND`.
 */
var UF_APPEND

/**
 * Import `stat` and use `stat.UF_OPAQUE`.
 */
var UF_OPAQUE

/**
 * Import `stat` and use `stat.UF_NOUNLINK`.
 */
var UF_NOUNLINK

/**
 * Import `stat` and use `stat.UF_COMPRESSED`.
 */
var UF_COMPRESSED

/**
 * Import `stat` and use `stat.UF_HIDDEN`.
 */
var UF_HIDDEN

/**
 * Import `stat` and use `stat.SF_ARCHIVED`.
 */
var SF_ARCHIVED

/**
 * Import `stat` and use `stat.SF_IMMUTABLE`.
 */
var SF_IMMUTABLE

/**
 * Import `stat` and use `stat.SF_APPEND`.
 */
var SF_APPEND

/**
 * Import `stat` and use `stat.SF_NOUNLINK`.
 */
var SF_NOUNLINK

/**
 * Import `stat` and use `stat.SF_SNAPSHOT`.
 */
var SF_SNAPSHOT

/**
 * Convert a file's mode to a string of the form '-rwxrwxrwx'.
 *
 * @param number mode
 * @returns string
 */
def file_mode(mode) {}

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_ARCHIVE`.
 */
var FILE_ATTRIBUTE_ARCHIVE

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_COMPRESSED`.
 */
var FILE_ATTRIBUTE_COMPRESSED

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_DEVICE`.
 */
var FILE_ATTRIBUTE_DEVICE

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_DIRECTORY`.
 */
var FILE_ATTRIBUTE_DIRECTORY

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_ENCRYPTED`.
 */
var FILE_ATTRIBUTE_ENCRYPTED

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_HIDDEN`.
 */
var FILE_ATTRIBUTE_HIDDEN

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_INTEGRITY_STREAM`.
 */
var FILE_ATTRIBUTE_INTEGRITY_STREAM

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_NORMAL`.
 */
var FILE_ATTRIBUTE_NORMAL

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_NOT_CONTENT_INDEXED`.
 */
var FILE_ATTRIBUTE_NOT_CONTENT_INDEXED

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_NO_SCRUB_DATA`.
 */
var FILE_ATTRIBUTE_NO_SCRUB_DATA

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_OFFLINE`.
 */
var FILE_ATTRIBUTE_OFFLINE

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_READONLY`.
 */
var FILE_ATTRIBUTE_READONLY

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_REPARSE_POINT`.
 */
var FILE_ATTRIBUTE_REPARSE_POINT

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_SPARSE_FILE`.
 */
var FILE_ATTRIBUTE_SPARSE_FILE

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_SYSTEM`.
 */
var FILE_ATTRIBUTE_SYSTEM

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_TEMPORARY`.
 */
var FILE_ATTRIBUTE_TEMPORARY

/**
 * Import `stat` and use `stat.FILE_ATTRIBUTE_VIRTUAL`.
 */
var FILE_ATTRIBUTE_VIRTUAL
