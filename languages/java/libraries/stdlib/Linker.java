import java.lang.foreign.Linker;

/**
 * A linker provides access to foreign functions from Java code, and access to Java code from foreign functions.
 */
public interface Linker {

  /**
   * Returns a linker for the ABI associated with the underlying native platform.
   */
  public static Linker nativeLinker();

  /**
   * Creates a method handle that is used to call a foreign function with the given signature and address.
   * @param address the native memory segment whose `base address` is the address of the target foreign function
   * @param function the function descriptor of the target foreign function
   * @param options the linker options associated with this linkage request
   * @return a downcall method handle
   * @throws IllegalArgumentException if the provided function descriptor is not supported by this linker
   * @throws IllegalArgumentException if `!address.isNative()`, or if `address.equals(MemorySegment.NULL)`
   * @throws IllegalArgumentException if an invalid combination of linker options is given
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MethodHandle downcallHandle(MemorySegment address, FunctionDescriptor function, Option... options);

  /**
   * Creates a method handle that is used to call a foreign function with the given signature.
   * @param function the function descriptor of the target foreign function
   * @param options the linker options associated with this linkage request
   * @return a downcall method handle
   * @throws IllegalArgumentException if the provided function descriptor is not supported by this linker
   * @throws IllegalArgumentException if an invalid combination of linker options is given
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MethodHandle downcallHandle(FunctionDescriptor function, Option... options);

  /**
   * Creates an upcall stub which can be passed to other foreign functions as a function pointer, associated with the given arena.
   * @param target the target method handle
   * @param function the upcall stub function descriptor
   * @param arena the arena associated with the returned upcall stub segment
   * @param options the linker options associated with this linkage request
   * @return a zero-length segment whose address is the address of the upcall stub
   * @throws IllegalArgumentException if the provided function descriptor is not supported by this linker
   * @throws IllegalArgumentException if the type of `target` is incompatible with the type `derived` from `function`
   * @throws IllegalArgumentException if it is determined that the target method handle can throw an exception
   * @throws IllegalStateException if `arena.scope().isAlive() == false`
   * @throws WrongThreadException if `arena` is a confined arena, and this method is called from a thread `T`, other than the arena's owner thread
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MemorySegment upcallStub(MethodHandle target, FunctionDescriptor function, Arena arena, Linker.Option... options);

  /**
   * Returns a symbol lookup for symbols in a set of commonly used libraries.
   * @return a symbol lookup for symbols in a set of commonly used libraries
   */
  public SymbolLookup defaultLookup();

  /**
   * {@return an unmodifiable mapping between the names of data types used by the ABI implemented by this linker and their canonical layouts}
   */
  public Map<String, MemoryLayout> canonicalLayouts();
}
