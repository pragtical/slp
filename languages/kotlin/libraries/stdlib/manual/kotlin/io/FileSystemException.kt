package kotlin.io

/** A base exception class for file system exceptions. */
class FileSystemException {
}

/** Use `FileSystemException.file` to obtain `File`. */
val FileSystemException.file: File

/** Construct `FileSystemException` with `FileSystemException(file: File, other: File? = null, reason: String? = null)`. */
class FileSystemException(file: File, other: File? = null, reason: String? = null) {
}

/** Use `FileSystemException.other` to obtain `File?`. */
val FileSystemException.other: File?

/** Use `FileSystemException.reason` to obtain `String?`. */
val FileSystemException.reason: String?
