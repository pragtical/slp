using System.Runtime.CompilerServices;

/// <summary>Provides a set of static methods and properties that provide support for compilers. This class cannot be inherited.</summary>
public class RuntimeHelpers {

  /// <summary>Gets the offset, in bytes, to the data in the given string.</summary>
  /// <returns>The byte offset, from the start of the `System.String` object to the first character in the string.</returns>
  public static int OffsetToStringData { get; }

  /// <summary>Allocates memory that's associated with the `type` and is freed if and when the `System.Type` is unloaded.</summary>
  /// <param name="type">The type associated with the allocated memory.</param>
  /// <param name="size">The amount of memory to allocate, in bytes.</param>
  /// <returns>The allocated memory.</returns>
  public static IntPtr AllocateTypeAssociatedMemory(Type type, int size);

  /// <summary>Call `RuntimeHelpers.AllocateTypeAssociatedMemory(type, size, alignment)` to obtain a `IntPtr` value.</summary>
  public static IntPtr AllocateTypeAssociatedMemory(Type type, int size, int alignment);

  /// <summary>Creates a boxed object of the specified type from the data located at the target reference.</summary>
  /// <param name="target">The target data.</param>
  /// <param name="type">The type of box to create.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified type handle is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified type cannot have a boxed instance of itself created.</exception>
  /// <exception cref="T:System.NotSupportedException">The passed in type is a byref-like type.</exception>
  /// <returns>A boxed object containing the specified data.</returns>
  public static object Box(ref byte target, RuntimeTypeHandle type);

  /// <summary>Provides a fast way to access constant data stored in a module as a `System.ReadOnlySpan`.</summary>
  /// <param name="fldHandle">A field handle that specifies the location of the data to be referred to by the `System.ReadOnlySpan`. The Rva of the field must be aligned on a natural boundary of `T`.</param>
  /// <exception cref="T:System.ArgumentException">`fldHandle` refers to a field that's not an Rva or is misaligned, or `T` is of an invalid type.</exception>
  /// <returns>The data stored in the field.</returns>
  public static ReadOnlySpan<T> CreateSpan<T>(RuntimeFieldHandle fldHandle);

  /// <summary>Ensures that the remaining stack space is large enough to execute the average .NET function.</summary>
  /// <exception cref="T:System.InsufficientExecutionStackException">The available stack space is insufficient to execute the average .NET function.</exception>
  public static void EnsureSufficientExecutionStack();

  /// <summary>Determines whether the specified `System.Object` instances are considered equal.</summary>
  /// <param name="o1">The first object to compare.</param>
  /// <param name="o2">The second object to compare.</param>
  /// <returns>`true` if `o1` is the same instance as `o2`, or if both are `null`, or if both are the same value type and the values of their underlying memory are equal; otherwise, `false`.</returns>
  public static bool Equals(object o1, object o2);

  /// <summary>Executes code using a `System.Delegate` while using another `System.Delegate` to execute additional code in case of an exception.</summary>
  /// <param name="code">A delegate to the code to try.</param>
  /// <param name="backoutCode">A delegate to the code to run if an exception occurs.</param>
  /// <param name="userData">The data to pass to `code` and `backoutCode`.</param>
  public static void ExecuteCodeWithGuaranteedCleanup(TryCode code, CleanupCode backoutCode, object userData);

  /// <summary>Serves as a hash function for a particular object, and is suitable for use in algorithms and data structures that use hash codes, such as a hash table.</summary>
  /// <param name="o">An object to retrieve the hash code for.</param>
  /// <returns>A hash code for the object identified by the `o` parameter.</returns>
  public static int GetHashCode(object o);

  /// <summary>Boxes a value type.</summary>
  /// <param name="obj">The value type to be boxed.</param>
  /// <returns>A boxed copy of `obj` if it is a value class; otherwise, `obj` itself.</returns>
  public static object GetObjectValue(object obj);

  /// <summary>Slices the specified array using the specified range.</summary>
  /// <param name="array">The array to slice.</param>
  /// <param name="range">An object that determines the portion of `array` to include in the slice.</param>
  /// <returns>The subarray defined by `range`.</returns>
  public static T[] GetSubArray<T>(T[] array, Range range);

  /// <summary>Returns an uninitialized instance of the system-provided type.</summary>
  /// <param name="type">A system-provided type.</param>
  /// <returns>An object representing the uninitialized system-provided type instance.</returns>
  public static object GetUninitializedObject(Type type);

  /// <summary>Provides a fast way to initialize an array from data that is stored in a module.</summary>
  /// <param name="array">The array to be initialized.</param>
  /// <param name="fldHandle">A field handle that specifies the location of the data used to initialize the array.</param>
  public static void InitializeArray(Array array, RuntimeFieldHandle fldHandle);

  /// <summary>Returns a value that indicates whether the specified type is a reference type or a value type that contains references or by-refs.</summary>
  /// <returns>`true` if the given type is a reference type or a value type that contains references or by-refs; otherwise, `false`.</returns>
  public static bool IsReferenceOrContainsReferences<T>();

  /// <summary>Designates a body of code as a constrained execution region (CER).</summary>
  public static void PrepareConstrainedRegions();

  /// <summary>Designates a body of code as a constrained execution region (CER) without performing any probing.</summary>
  public static void PrepareConstrainedRegionsNoOP();

  /// <summary>Provides a way for applications to dynamically prepare `System.AppDomain` event delegates.</summary>
  /// <param name="d">The event delegate to prepare.</param>
  public static void PrepareContractedDelegate(Delegate d);

  /// <summary>Indicates that the specified delegate should be prepared for inclusion in a constrained execution region (CER).</summary>
  /// <param name="d">The delegate type to prepare.</param>
  public static void PrepareDelegate(Delegate d);

  /// <summary>Prepares a method for inclusion in a constrained execution region (CER).</summary>
  /// <param name="method">A handle to the method to prepare.</param>
  public static void PrepareMethod(RuntimeMethodHandle method);

  /// <summary>Prepares a method for inclusion in a constrained execution region (CER) with the specified instantiation.</summary>
  /// <param name="method">A handle to the method to prepare.</param>
  /// <param name="instantiation">The instantiation to pass to the method.</param>
  public static void PrepareMethod(RuntimeMethodHandle method, RuntimeTypeHandle[] instantiation);

  /// <summary>Probes for a certain amount of stack space to ensure that a stack overflow cannot happen within a subsequent block of code (assuming that your code uses only a finite and moderate amount of stack space). We recommend that you use a constrained execution region (CER) instead of this method.</summary>
  public static void ProbeForSufficientStack();

  /// <summary>Ensures that the type initializer (also known as a static constructor) for the specified type has been run.</summary>
  /// <param name="type">A type handle that specifies the type for which a type initializer should be run.</param>
  /// <exception cref="T:System.TypeInitializationException">The type initializer throws an exception.</exception>
  public static void RunClassConstructor(RuntimeTypeHandle type);

  /// <summary>Ensures a specified module constructor method has run by the time this method returns.</summary>
  /// <param name="module">A handle that specifies the module constructor method to run.</param>
  /// <exception cref="T:System.TypeInitializationException">The module constructor throws an exception.</exception>
  public static void RunModuleConstructor(ModuleHandle module);

  /// <summary>Gets the size of an object of the given type.</summary>
  /// <param name="type">The type to get the size of.</param>
  /// <exception cref="T:System.ArgumentException">The passed-in type is not a valid type to get the size of.</exception>
  /// <returns>The size of instances of the type.</returns>
  public static int SizeOf(RuntimeTypeHandle type);

  /// <summary>Tries to ensure there is sufficient stack to execute the average .NET function.</summary>
  /// <returns>`true` if sufficient stack is present; otherwise, `false`.</returns>
  public static bool TryEnsureSufficientExecutionStack();

  /// <summary>Represents a method to run when an exception occurs.</summary>
  /// <param name="userData">Data to pass to the delegate.</param>
  /// <param name="exceptionThrown">`true` to express that an exception was thrown; otherwise, `false`.</param>
  public class CleanupCode : MulticastDelegate {

    /// <summary>Call `new CleanupCode(object, method)`.</summary>
    public CleanupCode(object object, IntPtr method);

    /// <summary>Call `Invoke(userData, exceptionThrown)`.</summary>
    public void Invoke(object userData, bool exceptionThrown);

    /// <summary>Call `BeginInvoke(userData, exceptionThrown, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(object userData, bool exceptionThrown, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(result)`.</summary>
    public void EndInvoke(IAsyncResult result);
  }

  /// <summary>Represents a delegate to code that should be run in a try block.</summary>
  /// <param name="userData">Data to pass to the delegate.</param>
  public class TryCode : MulticastDelegate {

    /// <summary>Call `new TryCode(object, method)`.</summary>
    public TryCode(object object, IntPtr method);

    /// <summary>Call `Invoke(userData)`.</summary>
    public void Invoke(object userData);

    /// <summary>Call `BeginInvoke(userData, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(object userData, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(result)`.</summary>
    public void EndInvoke(IAsyncResult result);
  }
}
