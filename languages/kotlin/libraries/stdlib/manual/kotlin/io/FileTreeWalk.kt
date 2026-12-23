package kotlin.io

/** This class is intended to implement different file traversal methods. It allows to iterate through all files inside a given directory. */
class FileTreeWalk : Sequence<File> {
}

/** Returns an iterator walking through files. */
fun FileTreeWalk.iterator(): Iterator<File>

/** Sets the maximum depth of a directory tree to traverse. By default there is no limit. */
fun FileTreeWalk.maxDepth(depth: Int): FileTreeWalk

/** Sets a predicate function, that is called on any entered directory before its files are visited and before it is visited itself. */
fun FileTreeWalk.onEnter(function: (File) -> Boolean): FileTreeWalk

/** Set a callback function, that is called on a directory when it's impossible to get its file list. */
fun FileTreeWalk.onFail(function: (File, IOException) -> Unit): FileTreeWalk

/** Sets a callback function, that is called on any left directory after its files are visited and after it is visited itself. */
fun FileTreeWalk.onLeave(function: (File) -> Unit): FileTreeWalk
