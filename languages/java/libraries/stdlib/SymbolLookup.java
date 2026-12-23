import java.lang.foreign.SymbolLookup;

/**
 * A symbol lookup retrieves the address of a symbol in one or more libraries.
 */
public interface SymbolLookup {

  /**
   * Returns the address of the symbol with the given name.
   * @param name the symbol name
   * @return a zero-length memory segment whose address indicates the address of the symbol, if found
   */
  public Optional<MemorySegment> find(String name);

  /**
   * Returns the address of the symbol with the given name or throws an exception.
   * @param name the symbol name
   * @return a zero-length memory segment whose address indicates the address of the symbol
   * @throws NoSuchElementException if no symbol address can be found for the given name
   */
  public MemorySegment findOrThrow(String name);

  /**
   * {@return a composed symbol lookup that returns the result of finding the symbol with this lookup if found, otherwise returns the result of finding the symbol with the other lookup}
   * @param other the symbol lookup that should be used to look for symbols not found in this lookup
   */
  public SymbolLookup or(SymbolLookup other);

  /**
   * Returns a symbol lookup for symbols in the libraries associated with the caller's class loader.
   * @return a symbol lookup for symbols in the libraries associated with the caller's class loader
   */
  public static SymbolLookup loaderLookup();

  /**
   * Loads a library with the given name (if not already loaded) and creates a symbol lookup for symbols in that library.
   * @param name the name of the library in which symbols should be looked up
   * @param arena the arena associated with symbols obtained from the returned lookup
   * @return a new symbol lookup suitable to find symbols in a library with the given name
   * @throws IllegalStateException if `arena.scope().isAlive() == false`
   * @throws WrongThreadException if `arena` is a confined arena, and this method is called from a thread `T`, other than the arena's owner thread
   * @throws IllegalArgumentException if `name` does not identify a valid library
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public static SymbolLookup libraryLookup(String name, Arena arena);

  /**
   * Loads a library from the given path (if not already loaded) and creates a symbol lookup for symbols in that library.
   * @param path the path of the library in which symbols should be looked up
   * @param arena the arena associated with symbols obtained from the returned lookup
   * @return a new symbol lookup suitable to find symbols in a library with the given path
   * @throws IllegalStateException if `arena.scope().isAlive() == false`
   * @throws WrongThreadException if `arena` is a confined arena, and this method is called from a thread `T`, other than the arena's owner thread
   * @throws IllegalArgumentException if `path` does not point to a valid library in the default file system
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public static SymbolLookup libraryLookup(Path path, Arena arena);
}
