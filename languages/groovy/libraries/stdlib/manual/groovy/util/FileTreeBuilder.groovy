import groovy.util.FileTreeBuilder;

/** Use `groovy.util.FileTreeBuilder` to access these members. */
class FileTreeBuilder {

  /** Applies the supplied tree specification to the current base directory. */
  File call(@DelegatesTo(value=FileTreeBuilder, strategy=Closure.DELEGATE_FIRST)Closure spec);

  /** Creates a new empty directory */
  File dir(String name);

  /** Creates a new directory and allows to specify a subdirectory structure using the closure as a specification */
  File dir(String name, @DelegatesTo(value=FileTreeBuilder, strategy=Closure.DELEGATE_FIRST)Closure spec);

  /** Creates a file with the specified name and the specified binary contents */
  File file(String name, byte[] contents);

  /** Creates a new file in the current directory, whose contents is going to be generated in the closure. The delegate of the closure is the file being created. */
  File file(String name, @ClosureParams(value=FromString, options="File")@DelegatesTo(value=File, strategy=Closure.DELEGATE_FIRST)Closure spec);

  /** Creates a file with the specified name and the contents from the source file (copy). */
  File file(String name, File source);

  /** Creates a file with the specified name and the text contents using the system default encoding. */
  File file(String name, CharSequence contents);

  /** Supports shorthand directory and file creation syntax. */
  Object methodMissing(String name, Object args);

}
