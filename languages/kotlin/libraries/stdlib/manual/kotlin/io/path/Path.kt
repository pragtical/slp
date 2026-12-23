package kotlin.io.path

/** Converts this possibly relative path to an absolute path.
 * @see kotlin.io.path.absolute */
fun Path.absolute(): Path

/** Converts this possibly relative path to an absolute path and returns its string representation.
 * @see kotlin.io.path.absolutePathString */
fun Path.absolutePathString(): String

/** Appends an array of bytes to the content of this file.
 * @see kotlin.io.path.appendBytes */
fun Path.appendBytes(array: ByteArray): Unit

/** Appends the specified collection of char sequences lines to a file terminating each one with the platform's line separator.
 * @see kotlin.io.path.appendLines */
fun Path.appendLines(lines: Iterable<CharSequence>, charset: Charset = Charsets.UTF_8): Path

/** Appends the specified sequence of char sequences lines to a file terminating each one with the platform's line separator.
 * @see kotlin.io.path.appendLines */
fun Path.appendLines(lines: Sequence<CharSequence>, charset: Charset = Charsets.UTF_8): Path

/** Appends text to the content of this file using UTF-8 or the specified charset.
 * @see kotlin.io.path.appendText */
fun Path.appendText(text: CharSequence, charset: Charset = Charsets.UTF_8): Unit

/** Returns a new BufferedReader for reading the content of this file.
 * @see kotlin.io.path.bufferedReader */
fun Path.bufferedReader(charset: Charset = Charsets.UTF_8, bufferSize: Int = DEFAULT_BUFFER_SIZE, vararg options: OpenOption): BufferedReader

/** Returns a new BufferedWriter for writing the content of this file.
 * @see kotlin.io.path.bufferedWriter */
fun Path.bufferedWriter(charset: Charset = Charsets.UTF_8, bufferSize: Int = DEFAULT_BUFFER_SIZE, vararg options: OpenOption): BufferedWriter

/** Copies the entry located by this path to the specified target path, except if both this and target entries are directories, in which case the method completes without copying the entry.
 * @see kotlin.io.path.CopyActionContext.copyToIgnoringExistingDirectory */
fun Path.copyToIgnoringExistingDirectory(target: Path, followLinks: Boolean): CopyActionResult

/** Copies a file or directory located by this path to the given target path.
 * @see kotlin.io.path.copyTo */
fun Path.copyTo(target: Path, overwrite: Boolean = false): Path

/** Copies a file or directory located by this path to the given target path.
 * @see kotlin.io.path.copyTo */
fun Path.copyTo(target: Path, vararg options: CopyOption): Path

/** Recursively copies this directory and its content to the specified destination target path. Note that if this function throws, partial copying may have taken place.
 * @see kotlin.io.path.copyToRecursively */
fun Path.copyToRecursively(target: Path, onError: (source: Path, target: Path, Exception) -> OnErrorResult = { _, _, exception -> throw exception }, followLinks: Boolean, overwrite: Boolean): Path

/** Recursively copies this directory and its content to the specified destination target path. Note that if this function throws, partial copying may have taken place.
 * @see kotlin.io.path.copyToRecursively */
fun Path.copyToRecursively(target: Path, onError: (source: Path, target: Path, Exception) -> OnErrorResult = { _, _, exception -> throw exception }, followLinks: Boolean, copyAction: CopyActionContext.(source: Path, target: Path) -> CopyActionResult = { src, dst -> src.copyToIgnoringExistingDirectory(dst, followLinks) }): Path

/** Creates a directory ensuring that all nonexistent parent directories exist by creating them first.
 * @see kotlin.io.path.createDirectories */
fun Path.createDirectories(vararg attributes: FileAttribute<*>): Path

/** Creates a new directory or throws an exception if there is already a file or directory located by this path.
 * @see kotlin.io.path.createDirectory */
fun Path.createDirectory(vararg attributes: FileAttribute<*>): Path

/** Creates a new and empty file specified by this path, failing if the file already exists.
 * @see kotlin.io.path.createFile */
fun Path.createFile(vararg attributes: FileAttribute<*>): Path

/** Creates a new link (directory entry) located by this path for the existing file target.
 * @see kotlin.io.path.createLinkPointingTo */
fun Path.createLinkPointingTo(target: Path): Path

/** Ensures that all parent directories of this path exist, creating them if required.
 * @see kotlin.io.path.createParentDirectories */
fun Path.createParentDirectories(vararg attributes: FileAttribute<*>): Path

/** Creates a new symbolic link located by this path to the given target.
 * @see kotlin.io.path.createSymbolicLinkPointingTo */
fun Path.createSymbolicLinkPointingTo(target: Path, vararg attributes: FileAttribute<*>): Path

/** Deletes the existing file or empty directory specified by this path.
 * @see kotlin.io.path.deleteExisting */
fun Path.deleteExisting(): Unit

/** Deletes the file or empty directory specified by this path if it exists.
 * @see kotlin.io.path.deleteIfExists */
fun Path.deleteIfExists(): Boolean

/** Recursively deletes this directory and its content. Note that if this function throws, partial deletion may have taken place.
 * @see kotlin.io.path.deleteRecursively */
fun Path.deleteRecursively(): Unit

/** Resolves the given other path against this path.
 * @see kotlin.io.path.div */
fun Path.div(other: Path): Path

/** Resolves the given other path string against this path.
 * @see kotlin.io.path.div */
fun Path.div(other: String): Path

/** Checks if the file located by this path exists.
 * @see kotlin.io.path.exists */
fun Path.exists(vararg options: LinkOption): Boolean

/** Returns the extension of this path (not including the dot), or an empty string if it doesn't have one.
 * @see kotlin.io.path.extension */
val Path.extension: String

/** Returns a file attributes view of a given type V or throws an UnsupportedOperationException if the requested attribute view type is not available..
 * @see kotlin.io.path.fileAttributesView */
fun <reified V : FileAttributeView> Path.fileAttributesView(vararg options: LinkOption): V

/** Returns a file attributes view of a given type V or null if the requested attribute view type is not available.
 * @see kotlin.io.path.fileAttributesViewOrNull */
fun <reified V : FileAttributeView> Path.fileAttributesViewOrNull(vararg options: LinkOption): V?

/** Returns the size of a regular file as a Long value of bytes or throws an exception if the file doesn't exist.
 * @see kotlin.io.path.fileSize */
fun Path.fileSize(): Long

/** Returns the FileStore representing the file store where a file is located.
 * @see kotlin.io.path.fileStore */
fun Path.fileStore(): FileStore

/** Performs the given action on each entry in this directory optionally filtered by matching against the specified glob pattern.
 * @see kotlin.io.path.forEachDirectoryEntry */
fun Path.forEachDirectoryEntry(glob: String = "*", action: (Path) -> Unit): Unit

/** Reads this file line by line using the specified charset and calls action for each line. Default charset is UTF-8.
 * @see kotlin.io.path.forEachLine */
fun Path.forEachLine(charset: Charset = Charsets.UTF_8, action: (line: String) -> Unit): Unit

/** Reads the value of a file attribute.
 * @see kotlin.io.path.getAttribute */
fun Path.getAttribute(attribute: String, vararg options: LinkOption): Any?

/** Returns the last modified time of the file located by this path.
 * @see kotlin.io.path.getLastModifiedTime */
fun Path.getLastModifiedTime(vararg options: LinkOption): FileTime

/** Returns the owner of a file.
 * @see kotlin.io.path.getOwner */
fun Path.getOwner(vararg options: LinkOption): UserPrincipal?

/** Returns the POSIX file permissions of the file located by this path.
 * @see kotlin.io.path.getPosixFilePermissions */
fun Path.getPosixFilePermissions(vararg options: LinkOption): Set<PosixFilePermission>

/** Constructs a new InputStream of this file and returns it as a result.
 * @see kotlin.io.path.inputStream */
fun Path.inputStream(vararg options: OpenOption): InputStream

/** Use invariantSeparatorsPathString property instead.
 * @see kotlin.io.path.invariantSeparatorsPath */
val Path.invariantSeparatorsPath: String

/** Returns the string representation of this path using the invariant separator '/' to separate names in the path.
 * @see kotlin.io.path.invariantSeparatorsPathString */
val Path.invariantSeparatorsPathString: String

/** Checks if the file located by this path is a directory.
 * @see kotlin.io.path.isDirectory */
fun Path.isDirectory(vararg options: LinkOption): Boolean

/** Checks if the file located by this path exists and is executable.
 * @see kotlin.io.path.isExecutable */
fun Path.isExecutable(): Boolean

/** Checks if the file located by this path is considered hidden.
 * @see kotlin.io.path.isHidden */
fun Path.isHidden(): Boolean

/** Checks if the file located by this path exists and is readable.
 * @see kotlin.io.path.isReadable */
fun Path.isReadable(): Boolean

/** Checks if the file located by this path is a regular file.
 * @see kotlin.io.path.isRegularFile */
fun Path.isRegularFile(vararg options: LinkOption): Boolean

/** Checks if the file located by this path points to the same file or directory as other.
 * @see kotlin.io.path.isSameFileAs */
fun Path.isSameFileAs(other: Path): Boolean

/** Checks if the file located by this path exists and is a symbolic link.
 * @see kotlin.io.path.isSymbolicLink */
fun Path.isSymbolicLink(): Boolean

/** Checks if the file located by this path exists and is writable.
 * @see kotlin.io.path.isWritable */
fun Path.isWritable(): Boolean

/** Returns a list of the entries in this directory optionally filtered by matching against the specified glob pattern.
 * @see kotlin.io.path.listDirectoryEntries */
fun Path.listDirectoryEntries(glob: String = "*"): List<Path>

/** Moves or renames the file located by this path to the target path.
 * @see kotlin.io.path.moveTo */
fun Path.moveTo(target: Path, vararg options: CopyOption): Path

/** Moves or renames the file located by this path to the target path.
 * @see kotlin.io.path.moveTo */
fun Path.moveTo(target: Path, overwrite: Boolean = false): Path

/** Returns the name of the file or directory denoted by this path as a string, or an empty string if this path has zero path elements.
 * @see kotlin.io.path.name */
val Path.name: String

/** Returns the name of this file or directory without an extension, or an empty string if this path has zero path elements.
 * @see kotlin.io.path.nameWithoutExtension */
val Path.nameWithoutExtension: String

/** Checks if the file located by this path does not exist.
 * @see kotlin.io.path.notExists */
fun Path.notExists(vararg options: LinkOption): Boolean

/** Constructs a new OutputStream of this file and returns it as a result.
 * @see kotlin.io.path.outputStream */
fun Path.outputStream(vararg options: OpenOption): OutputStream

/** Returns the string representation of this path.
 * @see kotlin.io.path.pathString */
val Path.pathString: String

/** Reads a file's attributes of the specified type A in bulk.
 * @see kotlin.io.path.readAttributes */
fun <reified A : BasicFileAttributes> Path.readAttributes(vararg options: LinkOption): A

/** Reads the specified list of attributes of a file in bulk.
 * @see kotlin.io.path.readAttributes */
fun Path.readAttributes(attributes: String, vararg options: LinkOption): Map<String, Any?>

/** Gets the entire content of this file as a byte array.
 * @see kotlin.io.path.readBytes */
fun Path.readBytes(): ByteArray

/** Returns a new InputStreamReader for reading the content of this file.
 * @see kotlin.io.path.reader */
fun Path.reader(charset: Charset = Charsets.UTF_8, vararg options: OpenOption): InputStreamReader

/** Reads the file content as a list of lines.
 * @see kotlin.io.path.readLines */
fun Path.readLines(charset: Charset = Charsets.UTF_8): List<String>

/** Reads the target of a symbolic link located by this path.
 * @see kotlin.io.path.readSymbolicLink */
fun Path.readSymbolicLink(): Path

/** Gets the entire content of this file as a String using UTF-8 or the specified charset.
 * @see kotlin.io.path.readText */
fun Path.readText(charset: Charset = Charsets.UTF_8): String

/** Calculates the relative path for this path from a base path.
 * @see kotlin.io.path.relativeTo */
fun Path.relativeTo(base: Path): Path

/** Calculates the relative path for this path from a base path.
 * @see kotlin.io.path.relativeToOrNull */
fun Path.relativeToOrNull(base: Path): Path?

/** Calculates the relative path for this path from a base path.
 * @see kotlin.io.path.relativeToOrSelf */
fun Path.relativeToOrSelf(base: Path): Path

/** Sets the value of a file attribute.
 * @see kotlin.io.path.setAttribute */
fun Path.setAttribute(attribute: String, value: Any?, vararg options: LinkOption): Path

/** Sets the last modified time attribute for the file located by this path.
 * @see kotlin.io.path.setLastModifiedTime */
fun Path.setLastModifiedTime(value: FileTime): Path

/** Sets the file owner to the specified value.
 * @see kotlin.io.path.setOwner */
fun Path.setOwner(value: UserPrincipal): Path

/** Sets the POSIX file permissions for the file located by this path.
 * @see kotlin.io.path.setPosixFilePermissions */
fun Path.setPosixFilePermissions(value: Set<PosixFilePermission>): Path

/** Calls the block callback with a sequence of all entries in this directory optionally filtered by matching against the specified glob pattern.
 * @see kotlin.io.path.useDirectoryEntries */
fun <T> Path.useDirectoryEntries(glob: String = "*", block: (Sequence<Path>) -> T): T

/** Calls the block callback giving it a sequence of all the lines in this file and closes the reader once the processing is complete.
 * @see kotlin.io.path.useLines */
fun <T> Path.useLines(charset: Charset = Charsets.UTF_8, block: (Sequence<String>) -> T): T

/** Visits this directory and all its contents with the specified visitor.
 * @see kotlin.io.path.visitFileTree */
fun Path.visitFileTree(visitor: FileVisitor<Path>, maxDepth: Int = Int.MAX_VALUE, followLinks: Boolean = false): Unit

/** Visits this directory and all its contents with the FileVisitor defined in builderAction.
 * @see kotlin.io.path.visitFileTree */
fun Path.visitFileTree(maxDepth: Int = Int.MAX_VALUE, followLinks: Boolean = false, builderAction: FileVisitorBuilder.() -> Unit): Unit

/** Returns a sequence of paths for visiting this directory and all its contents.
 * @see kotlin.io.path.walk */
fun Path.walk(vararg options: PathWalkOption): Sequence<Path>

/** Writes an array of bytes to this file.
 * @see kotlin.io.path.writeBytes */
fun Path.writeBytes(array: ByteArray, vararg options: OpenOption): Unit

/** Write the specified collection of char sequences lines to a file terminating each one with the platform's line separator.
 * @see kotlin.io.path.writeLines */
fun Path.writeLines(lines: Iterable<CharSequence>, charset: Charset = Charsets.UTF_8, vararg options: OpenOption): Path

/** Write the specified sequence of char sequences lines to a file terminating each one with the platform's line separator.
 * @see kotlin.io.path.writeLines */
fun Path.writeLines(lines: Sequence<CharSequence>, charset: Charset = Charsets.UTF_8, vararg options: OpenOption): Path

/** Returns a new OutputStreamWriter for writing the content of this file.
 * @see kotlin.io.path.writer */
fun Path.writer(charset: Charset = Charsets.UTF_8, vararg options: OpenOption): OutputStreamWriter

/** Sets the content of this file as text encoded using UTF-8 or the specified charset.
 * @see kotlin.io.path.writeText */
fun Path.writeText(text: CharSequence, charset: Charset = Charsets.UTF_8, vararg options: OpenOption): Unit
