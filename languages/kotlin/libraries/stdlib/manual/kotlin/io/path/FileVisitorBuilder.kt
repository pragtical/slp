package kotlin.io.path

/** The builder to provide implementation of the FileVisitor that fileVisitor function builds. */
interface FileVisitorBuilder {
}

/** Overrides the corresponding function of the built FileVisitor with the provided function. */
fun FileVisitorBuilder.onPostVisitDirectory(function: (directory: Path, exception: IOException?) -> FileVisitResult): Unit

/** Overrides the corresponding function of the built FileVisitor with the provided function. */
fun FileVisitorBuilder.onPreVisitDirectory(function: (directory: Path, attributes: BasicFileAttributes) -> FileVisitResult): Unit

/** Overrides the corresponding function of the built FileVisitor with the provided function. */
fun FileVisitorBuilder.onVisitFile(function: (file: Path, attributes: BasicFileAttributes) -> FileVisitResult): Unit

/** Overrides the corresponding function of the built FileVisitor with the provided function. */
fun FileVisitorBuilder.onVisitFileFailed(function: (file: Path, exception: IOException) -> FileVisitResult): Unit
