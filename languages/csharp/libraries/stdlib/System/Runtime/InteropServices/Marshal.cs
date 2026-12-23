using System.Runtime.InteropServices;

/// <summary>Provides a collection of methods for allocating unmanaged memory, copying unmanaged memory blocks, and converting managed to unmanaged types, as well as other miscellaneous methods used when interacting with unmanaged code.</summary>
public class Marshal {

  /// <summary>Represents the default character size on the system; the default is 2 for Unicode systems and 1 for ANSI systems. This field is read-only.</summary>
  public static int SystemDefaultCharSize;

  /// <summary>Represents the maximum size of a double byte character set (DBCS) size, in bytes, for the current operating system. This field is read-only.</summary>
  public static int SystemMaxDBCSCharSize;

  /// <summary>Increments the reference count on the specified interface.</summary>
  /// <param name="pUnk">The interface reference count to increment.</param>
  /// <returns>The new value of the reference count on the `pUnk` parameter.</returns>
  public static int AddRef(IntPtr pUnk);

  /// <summary>Allocates a block of memory of specified size from the COM task memory allocator.</summary>
  /// <param name="cb">The size of the block of memory to be allocated.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to satisfy the request.</exception>
  /// <returns>An integer representing the address of the block of memory allocated. This memory must be released with `System.Runtime.InteropServices.Marshal.FreeCoTaskMem(System.IntPtr)`.</returns>
  public static IntPtr AllocCoTaskMem(int cb);

  /// <summary>Allocates memory from the unmanaged memory of the process by using the specified number of bytes.</summary>
  /// <param name="cb">The required number of bytes in memory.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to satisfy the request.</exception>
  /// <returns>A pointer to the newly allocated memory. This memory must be released using the `System.Runtime.InteropServices.Marshal.FreeHGlobal(System.IntPtr)` method.</returns>
  public static IntPtr AllocHGlobal(int cb);

  /// <summary>Allocates memory from the unmanaged memory of the process by using the pointer to the specified number of bytes.</summary>
  /// <param name="cb">The required number of bytes in memory.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to satisfy the request.</exception>
  /// <returns>A pointer to the newly allocated memory. This memory must be released using the `System.Runtime.InteropServices.Marshal.FreeHGlobal(System.IntPtr)` method.</returns>
  public static IntPtr AllocHGlobal(IntPtr cb);

  /// <summary>Indicates whether runtime callable wrappers (RCWs) from any context are available for cleanup.</summary>
  /// <returns>`true` if there are any RCWs available for cleanup; otherwise, `false`.</returns>
  public static bool AreComObjectsAvailableForCleanup();

  /// <summary>Gets an interface pointer identified by the specified moniker.</summary>
  /// <param name="monikerName">The moniker corresponding to the desired interface pointer.</param>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">An unrecognized HRESULT was returned by the unmanaged `BindToMoniker` method.</exception>
  /// <returns>An object containing a reference to the interface pointer identified by the `monikerName` parameter. A moniker is a name, and in this case, the moniker is defined by an interface.</returns>
  public static object BindToMoniker(string monikerName);

  /// <summary>Changes the strength of an object's COM Callable Wrapper (CCW) handle.</summary>
  /// <param name="otp">The object whose CCW holds a reference counted handle. The handle is strong if the reference count on the CCW is greater than zero; otherwise, it is weak.</param>
  /// <param name="fIsWeak">`true` to change the strength of the handle on the `otp` parameter to weak, regardless of its reference count; `false` to reset the handle strength on `otp` to be reference counted.</param>
  public static void ChangeWrapperHandleStrength(object otp, bool fIsWeak);

  /// <summary>Notifies the runtime to clean up all Runtime Callable Wrappers (RCWs) allocated in the current context.</summary>
  public static void CleanupUnusedObjectsInCurrentContext();

  /// <summary>Copies data from a one-dimensional, managed 8-bit unsigned integer array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source`, `startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(byte[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed character array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(char[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed double-precision floating-point number array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source`, `startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(double[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed 16-bit signed integer array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source`, `startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(short[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed 32-bit signed integer array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`startIndex` or `length` is `null`.</exception>
  public static void Copy(int[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed 64-bit signed integer array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source`, `startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(long[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed 8-bit unsigned integer array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, byte[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed character array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, char[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed double-precision floating-point number array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, double[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed 16-bit signed integer array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, short[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed 32-bit signed integer array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, int[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed 64-bit signed integer array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, long[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed `System.IntPtr` array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, IntPtr[] destination, int startIndex, int length);

  /// <summary>Copies data from an unmanaged memory pointer to a managed single-precision floating-point number array.</summary>
  /// <param name="source">The memory pointer to copy from.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="startIndex">The zero-based index in the destination array where copying should start.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr source, float[] destination, int startIndex, int length);

  /// <summary>Copies data from a one-dimensional, managed `System.IntPtr` array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`source`, `destination`, `startIndex`, or `length` is `null`.</exception>
  public static void Copy(IntPtr[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Copies data from a one-dimensional, managed single-precision floating-point number array to an unmanaged memory pointer.</summary>
  /// <param name="source">The one-dimensional array to copy from.</param>
  /// <param name="startIndex">The zero-based index in the source array where copying should start.</param>
  /// <param name="destination">The memory pointer to copy to.</param>
  /// <param name="length">The number of array elements to copy.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` and `length` are not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source`, `startIndex`, `destination`, or `length` is `null`.</exception>
  public static void Copy(float[] source, int startIndex, IntPtr destination, int length);

  /// <summary>Aggregates a managed object with the specified COM object.</summary>
  /// <param name="pOuter">The outer `IUnknown` pointer.</param>
  /// <param name="o">An object to aggregate.</param>
  /// <exception cref="T:System.ArgumentException">`o` is a Windows Runtime object.</exception>
  /// <returns>The inner `IUnknown` pointer of the managed object.</returns>
  public static IntPtr CreateAggregatedObject(IntPtr pOuter, object o);

  /// <summary>Aggregates a managed object of the specified type with the specified COM object.</summary>
  /// <param name="pOuter">The outer IUnknown pointer.</param>
  /// <param name="o">The managed object to aggregate.</param>
  /// <exception cref="T:System.ArgumentException">`o` is a Windows Runtime object.</exception>
  /// <returns>The inner IUnknown pointer of the managed object.</returns>
  public static IntPtr CreateAggregatedObject<T>(IntPtr pOuter, T o);

  /// <summary>Wraps the specified COM object in an object of the specified type.</summary>
  /// <param name="o">The object to be wrapped.</param>
  /// <param name="t">The type of wrapper to create.</param>
  /// <exception cref="T:System.ArgumentException">`t` must derive from `__ComObject`. -or- `t` is a Windows Runtime type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `t` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`o` cannot be converted to the destination type because it does not support all required interfaces.</exception>
  /// <returns>The newly wrapped object that is an instance of the desired type.</returns>
  public static object CreateWrapperOfType(object o, Type t);

  /// <summary>Wraps the specified COM object in an object of the specified type.</summary>
  /// <param name="o">The object to be wrapped.</param>
  /// <exception cref="T:System.ArgumentException">`T` must derive from `__ComObject`. -or- `T` is a Windows Runtime type.</exception>
  /// <exception cref="T:System.InvalidCastException">`o` cannot be converted to the `TWrapper` because it does not support all required interfaces.</exception>
  /// <returns>The newly wrapped object.</returns>
  public static TWrapper CreateWrapperOfType<T,TWrapper>(T o);

  /// <summary>Frees all substructures that the specified unmanaged memory block points to.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <param name="structuretype">Type of a formatted class. This provides the layout information necessary to delete the buffer in the `ptr` parameter.</param>
  /// <exception cref="T:System.ArgumentException">`structuretype` has an automatic layout. Use sequential or explicit instead.</exception>
  public static void DestroyStructure(IntPtr ptr, Type structuretype);

  /// <summary>Frees all substructures of a specified type that the specified unmanaged memory block points to.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <exception cref="T:System.ArgumentException">`T` has an automatic layout. Use sequential or explicit instead.</exception>
  public static void DestroyStructure<T>(IntPtr ptr);

  /// <summary>Releases all references to a Runtime Callable Wrapper (RCW) by setting its reference count to 0.</summary>
  /// <param name="o">The RCW to be released.</param>
  /// <exception cref="T:System.ArgumentException">`o` is not a valid COM object.</exception>
  /// <exception cref="T:System.ArgumentNullException">`o` is `null`.</exception>
  /// <returns>The new value of the reference count of the RCW associated with the `o` parameter, which is 0 (zero) if the release is successful.</returns>
  public static int FinalReleaseComObject(object o);

  /// <summary>Frees a `BSTR` using the COM SysFreeString function.</summary>
  /// <param name="ptr">The address of the BSTR to be freed.</param>
  public static void FreeBSTR(IntPtr ptr);

  /// <summary>Frees a block of memory allocated by the unmanaged COM task memory allocator.</summary>
  /// <param name="ptr">The address of the memory to be freed.</param>
  public static void FreeCoTaskMem(IntPtr ptr);

  /// <summary>Frees memory previously allocated from the unmanaged memory of the process.</summary>
  /// <param name="hglobal">The handle returned by the original matching call to `System.Runtime.InteropServices.Marshal.AllocHGlobal(System.IntPtr)`.</param>
  public static void FreeHGlobal(IntPtr hglobal);

  /// <summary>Returns the globally unique identifier (GUID) for the specified type, or generates a GUID using the algorithm used by the Type Library Exporter (Tlbexp.exe).</summary>
  /// <param name="type">The type to generate a GUID for.</param>
  /// <returns>An identifier for the specified type.</returns>
  public static Guid GenerateGuidForType(Type type);

  /// <summary>Returns a programmatic identifier (ProgID) for the specified type.</summary>
  /// <param name="type">The type to get a ProgID for.</param>
  /// <exception cref="T:System.ArgumentException">The `type` parameter is not a class that can be create by COM. The class must be public, have a public parameterless constructor, and be COM visible.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <returns>The ProgID of the specified type.</returns>
  public static string GenerateProgIdForType(Type type);

  /// <summary>Returns a pointer to an IUnknown interface that represents the specified interface on the specified object. Custom query interface access is enabled by default.</summary>
  /// <param name="o">The object that provides the interface.</param>
  /// <param name="T">The type of interface that is requested.</param>
  /// <exception cref="T:System.ArgumentException">The `T` parameter is not an interface. -or- The type is not visible to COM. -or- The `T` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.InvalidCastException">The `o` parameter does not support the requested interface.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `o` parameter is `null`. -or- The `T` parameter is `null`.</exception>
  /// <returns>The interface pointer that represents the specified interface for the object.</returns>
  public static IntPtr GetComInterfaceForObject(object o, Type T);

  /// <summary>Returns a pointer to an IUnknown interface that represents the specified interface on the specified object. Custom query interface access is controlled by the specified customization mode.</summary>
  /// <param name="o">The object that provides the interface.</param>
  /// <param name="T">The type of interface that is requested.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to apply an `IUnknown::QueryInterface` customization that is supplied by an `System.Runtime.InteropServices.ICustomQueryInterface`.</param>
  /// <exception cref="T:System.ArgumentException">The `T` parameter is not an interface. -or- The type is not visible to COM. -or- The `T` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.InvalidCastException">The object `o` does not support the requested interface.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `o` parameter is `null`. -or- The `T` parameter is `null`.</exception>
  /// <returns>The interface pointer that represents the interface for the object.</returns>
  public static IntPtr GetComInterfaceForObject(object o, Type T, CustomQueryInterfaceMode mode);

  /// <summary>Returns a pointer to an IUnknown interface that represents the specified interface on an object of the specified type. Custom query interface access is enabled by default.</summary>
  /// <param name="o">The object that provides the interface.</param>
  /// <exception cref="T:System.ArgumentException">The `TInterface` parameter is not an interface. -or- The type is not visible to COM. -or- The `T` parameter is an open generic type.</exception>
  /// <exception cref="T:System.InvalidCastException">The `o` parameter does not support the `TInterface` interface.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `o` parameter is `null`.</exception>
  /// <returns>The interface pointer that represents the `TInterface` interface.</returns>
  public static IntPtr GetComInterfaceForObject<T,TInterface>(T o);

  /// <summary>Retrieves data that is referenced by the specified key from the specified COM object.</summary>
  /// <param name="obj">The COM object that contains the data that you want.</param>
  /// <param name="key">The key in the internal hash table of `obj` to retrieve the data from.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`. -or- `key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`obj` is not a COM object. -or- `obj` is a Windows Runtime object.</exception>
  /// <returns>The data represented by the `key` parameter in the internal hash table of the `obj` parameter.</returns>
  public static object GetComObjectData(object obj, object key);

  /// <summary>Converts an unmanaged function pointer to a delegate.</summary>
  /// <param name="ptr">The unmanaged function pointer to be converted.</param>
  /// <param name="t">The type of the delegate to be returned.</param>
  /// <exception cref="T:System.ArgumentException">The `t` parameter is not a delegate or is generic.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `ptr` parameter is `null`. -or- The `t` parameter is `null`.</exception>
  /// <returns>A delegate instance that can be cast to the appropriate delegate type.</returns>
  public static Delegate GetDelegateForFunctionPointer(IntPtr ptr, Type t);

  /// <summary>Converts an unmanaged function pointer to a delegate of a specified type.</summary>
  /// <param name="ptr">The unmanaged function pointer to convert.</param>
  /// <exception cref="T:System.ArgumentException">The `TDelegate` generic parameter is not a delegate, or it is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `ptr` parameter is `null`.</exception>
  /// <returns>A instance of the specified delegate type.</returns>
  public static TDelegate GetDelegateForFunctionPointer<TDelegate>(IntPtr ptr);

  /// <summary>Retrieves the last slot in the virtual function table (v-table or VTBL) of a type when exposed to COM.</summary>
  /// <param name="t">A type that represents an interface or class.</param>
  /// <returns>The last VTBL slot of the interface when exposed to COM. If the `t` parameter is a class, the returned VTBL slot is the last slot in the interface that is generated from the class.</returns>
  public static int GetEndComSlot(Type t);

  /// <summary>Retrieves a code that identifies the type of the exception that occurred.</summary>
  /// <returns>The type of the exception.</returns>
  public static int GetExceptionCode();

  /// <summary>Converts the specified HRESULT error code to a corresponding `System.Exception` object.</summary>
  /// <param name="errorCode">The HRESULT to be converted.</param>
  /// <returns>An object that represents the converted HRESULT, or `null` if the HRESULT value doesn't represent an error code (for example, `S_OK` or `S_FALSE`).</returns>
  public static Exception GetExceptionForHR(int errorCode);

  /// <summary>Converts the specified HRESULT error code to a corresponding `System.Exception` object, with additional error information passed in an IErrorInfo interface for the exception object.</summary>
  /// <param name="errorCode">The HRESULT to be converted.</param>
  /// <param name="errorInfo">A pointer to the `IErrorInfo` interface that provides more information about the error. You can specify `IntPtr(0)` to use the current `IErrorInfo` interface, or `IntPtr(-1)` to ignore the current `IErrorInfo` interface and construct the exception just from the error code.</param>
  /// <returns>An object that represents the converted HRESULT and information obtained from `errorInfo`, or `null` if an HRESULT value doesn't represent an error code (for example, `S_OK` or `S_FALSE`).</returns>
  public static Exception GetExceptionForHR(int errorCode, IntPtr errorInfo);

  /// <summary>Call `Marshal.GetExceptionForHR(errorCode, iid, pUnk)` to obtain a `Exception` value.</summary>
  public static Exception GetExceptionForHR(int errorCode, in Guid iid, IntPtr pUnk);

  /// <summary>Retrieves a computer-independent description of an exception, and information about the state that existed for the thread when the exception occurred.</summary>
  /// <returns>A pointer to an EXCEPTION_POINTERS structure.</returns>
  public static IntPtr GetExceptionPointers();

  /// <summary>Converts a delegate into a function pointer that is callable from unmanaged code.</summary>
  /// <param name="d">The delegate to be passed to unmanaged code.</param>
  /// <exception cref="T:System.ArgumentException">The `d` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `d` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Dynamic entrypoint allocation is not supported in the current environment.</exception>
  /// <returns>A value that can be passed to unmanaged code, which, in turn, can use it to call the underlying managed delegate.</returns>
  public static IntPtr GetFunctionPointerForDelegate(Delegate d);

  /// <summary>Converts a delegate of a specified type to a function pointer that is callable from unmanaged code.</summary>
  /// <param name="d">The delegate to be passed to unmanaged code.</param>
  /// <exception cref="T:System.ArgumentException">The `d` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `d` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Dynamic entrypoint allocation is not supported in the current environment.</exception>
  /// <returns>A value that can be passed to unmanaged code, which, in turn, can use it to call the underlying managed delegate.</returns>
  public static IntPtr GetFunctionPointerForDelegate<TDelegate>(TDelegate d);

  /// <summary>Returns the instance handle (HINSTANCE) for the specified module.</summary>
  /// <param name="m">The module whose HINSTANCE is desired.</param>
  /// <exception cref="T:System.ArgumentNullException">The `m` parameter is `null`.</exception>
  /// <returns>The HINSTANCE for `m`; or -1 if the module does not have an HINSTANCE.</returns>
  public static IntPtr GetHINSTANCE(Module m);

  /// <summary>Converts the specified exception to an HRESULT.</summary>
  /// <param name="e">The exception to convert to an HRESULT.</param>
  /// <returns>The HRESULT mapped to the supplied exception.</returns>
  public static int GetHRForException(Exception e);

  /// <summary>Returns the HRESULT corresponding to the last error incurred by Win32 code executed using `System.Runtime.InteropServices.Marshal`.</summary>
  /// <returns>The HRESULT corresponding to the last Win32 error code.</returns>
  public static int GetHRForLastWin32Error();

  /// <summary>Returns an IDispatch interface from a managed object.</summary>
  /// <param name="o">The object whose `IDispatch` interface is requested.</param>
  /// <exception cref="T:System.InvalidCastException">`o` does not support the requested interface.</exception>
  /// <returns>The `IDispatch` pointer for the `o` parameter.</returns>
  public static IntPtr GetIDispatchForObject(object o);

  /// <summary>Returns an IUnknown interface from a managed object.</summary>
  /// <param name="o">The object whose `IUnknown` interface is requested.</param>
  /// <returns>The `IUnknown` pointer for the `o` parameter.</returns>
  public static IntPtr GetIUnknownForObject(object o);

  /// <summary>Get the last platform invoke error on the current thread.</summary>
  /// <returns>The last platform invoke error.</returns>
  public static int GetLastPInvokeError();

  /// <summary>Gets the last system error on the current thread.</summary>
  /// <returns>The last system error.</returns>
  public static int GetLastSystemError();

  /// <summary>Returns the error code returned by the last unmanaged function that was called using platform invoke that has the `System.Runtime.InteropServices.DllImportAttribute.SetLastError` flag set.</summary>
  /// <returns>The last error code set by a call to the Win32 SetLastError function.</returns>
  public static int GetLastWin32Error();

  /// <summary>Gets the system error message for the last PInvoke error code.</summary>
  /// <returns>The error message associated with the last PInvoke error code.</returns>
  public static string GetLastPInvokeErrorMessage();

  /// <summary>Gets the system error message for the supplied error code.</summary>
  /// <param name="error">The error code.</param>
  /// <returns>The error message associated with `error`.</returns>
  public static string GetPInvokeErrorMessage(int error);

  /// <summary>Converts an object to a COM VARIANT.</summary>
  /// <param name="obj">The object for which to get a COM VARIANT.</param>
  /// <param name="pDstNativeVariant">A pointer to receive the VARIANT that corresponds to the `obj` parameter.</param>
  /// <exception cref="T:System.ArgumentException">The `obj` parameter is an instance of a generic type.</exception>
  public static void GetNativeVariantForObject(object obj, IntPtr pDstNativeVariant);

  /// <summary>Converts an object of a specified type to a COM VARIANT.</summary>
  /// <param name="obj">The object for which to get a COM VARIANT.</param>
  /// <param name="pDstNativeVariant">A pointer to receive the VARIANT that corresponds to the `obj` parameter.</param>
  public static void GetNativeVariantForObject<T>(T obj, IntPtr pDstNativeVariant);

  /// <summary>Returns an instance of a type that represents a COM object by a pointer to its IUnknown interface.</summary>
  /// <param name="pUnk">A pointer to the `IUnknown` interface.</param>
  /// <exception cref="T:System.ArgumentNullException">`pUnk` is `System.IntPtr.Zero`.</exception>
  /// <returns>An object that represents the specified unmanaged COM object.</returns>
  public static object GetObjectForIUnknown(IntPtr pUnk);

  /// <summary>Converts a COM VARIANT to an object.</summary>
  /// <param name="pSrcNativeVariant">A pointer to a COM VARIANT.</param>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidOleVariantTypeException">`pSrcNativeVariant` is not a valid VARIANT type.</exception>
  /// <exception cref="T:System.NotSupportedException">`pSrcNativeVariant` has an unsupported type.</exception>
  /// <returns>An object that corresponds to the `pSrcNativeVariant` parameter.</returns>
  public static object GetObjectForNativeVariant(IntPtr pSrcNativeVariant);

  /// <summary>Converts a COM VARIANT to an object of a specified type.</summary>
  /// <param name="pSrcNativeVariant">A pointer to a COM VARIANT.</param>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidOleVariantTypeException">`pSrcNativeVariant` is not a valid VARIANT type.</exception>
  /// <exception cref="T:System.NotSupportedException">`pSrcNativeVariant` has an unsupported type.</exception>
  /// <returns>An object of the specified type that corresponds to the `pSrcNativeVariant` parameter.</returns>
  public static T GetObjectForNativeVariant<T>(IntPtr pSrcNativeVariant);

  /// <summary>Converts an array of COM VARIANTs to an array of objects.</summary>
  /// <param name="aSrcNativeVariant">A pointer to the first element of an array of COM VARIANTs.</param>
  /// <param name="cVars">The count of COM VARIANTs in `aSrcNativeVariant`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`cVars` is a negative number.</exception>
  /// <returns>An object array that corresponds to `aSrcNativeVariant`.</returns>
  public static object[] GetObjectsForNativeVariants(IntPtr aSrcNativeVariant, int cVars);

  /// <summary>Converts an array of COM VARIANTs to an array of a specified type.</summary>
  /// <param name="aSrcNativeVariant">A pointer to the first element of an array of COM VARIANTs.</param>
  /// <param name="cVars">The count of COM VARIANTs in `aSrcNativeVariant`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`cVars` is a negative number.</exception>
  /// <returns>An array of `T` objects that corresponds to `aSrcNativeVariant`.</returns>
  public static T[] GetObjectsForNativeVariants<T>(IntPtr aSrcNativeVariant, int cVars);

  /// <summary>Gets the first slot in the virtual function table (v-table or VTBL) that contains user-defined methods.</summary>
  /// <param name="t">A type that represents an interface or a class.</param>
  /// <exception cref="T:System.ArgumentException">`t` is not visible from COM.</exception>
  /// <returns>The first VTBL slot that contains user-defined methods. The first slot is 3 if the interface is based on IUnknown, and 7 if the interface is based on IDispatch.</returns>
  public static int GetStartComSlot(Type t);

  /// <summary>Returns a managed object of a specified type that represents a COM object.</summary>
  /// <param name="pUnk">A pointer to the `IUnknown` interface of the unmanaged object.</param>
  /// <param name="t">The type of the requested managed class.</param>
  /// <exception cref="T:System.ArgumentException">`t` is not attributed with `System.Runtime.InteropServices.ComImportAttribute`. -or- `t` is a Windows Runtime type.</exception>
  /// <returns>An instance of the class corresponding to the `System.Type` object that represents the requested unmanaged COM object.</returns>
  public static object GetTypedObjectForIUnknown(IntPtr pUnk, Type t);

  /// <summary>Returns the type associated with the specified class identifier (CLSID).</summary>
  /// <param name="clsid">The CLSID of the type to return.</param>
  /// <returns>`System.__ComObject` regardless of whether the CLSID is valid.</returns>
  public static Type GetTypeFromCLSID(Guid clsid);

  /// <summary>Retrieves the name of the type represented by an ITypeInfo object.</summary>
  /// <param name="typeInfo">An object that represents an `ITypeInfo` pointer.</param>
  /// <exception cref="T:System.ArgumentNullException">The `typeInfo` parameter is `null`.</exception>
  /// <returns>The name of the type that the `typeInfo` parameter points to.</returns>
  public static string GetTypeInfoName(ITypeInfo typeInfo);

  /// <summary>Creates a unique Runtime Callable Wrapper (RCW) object for a given IUnknown interface.</summary>
  /// <param name="unknown">A managed pointer to an `IUnknown` interface.</param>
  /// <returns>A unique RCW for the specified `IUnknown` interface.</returns>
  public static object GetUniqueObjectForIUnknown(IntPtr unknown);

  /// <summary>Initializes the underlying handle of a newly created `System.Runtime.InteropServices.SafeHandle` to the provided value.</summary>
  /// <param name="safeHandle">`System.Runtime.InteropServices.SafeHandle` instance to update</param>
  /// <param name="handle">Pre-existing handle</param>
  public static void InitHandle(SafeHandle safeHandle, IntPtr handle);

  /// <summary>Indicates whether a specified object represents a COM object.</summary>
  /// <param name="o">The object to check.</param>
  /// <exception cref="T:System.ArgumentNullException">`o` is `null`.</exception>
  /// <returns>`true` if the `o` parameter is a COM type; otherwise, `false`.</returns>
  public static bool IsComObject(object o);

  /// <summary>Indicates whether a type is visible to COM clients.</summary>
  /// <param name="t">The type to check for COM visibility.</param>
  /// <returns>`true` if the type is visible to COM; otherwise, `false`.</returns>
  public static bool IsTypeVisibleFromCom(Type t);

  /// <summary>Returns the field offset of the unmanaged form of the managed class.</summary>
  /// <param name="t">A value type or formatted reference type that specifies the managed class. You must apply the `System.Runtime.InteropServices.StructLayoutAttribute` to the class.</param>
  /// <param name="fieldName">The field within the `t` parameter.</param>
  /// <exception cref="T:System.ArgumentException">The class cannot be exported as a structure or the field is nonpublic. Beginning with the .NET Framework version 2.0, the field may be private.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `t` parameter is `null`.</exception>
  /// <returns>The offset, in bytes, for the `fieldName` parameter within the specified class that is declared by platform invoke.</returns>
  public static IntPtr OffsetOf(Type t, string fieldName);

  /// <summary>Returns the field offset of the unmanaged form of a specified managed class.</summary>
  /// <param name="fieldName">The name of the field in the `T` type.</param>
  /// <returns>The offset, in bytes, for the `fieldName` parameter within the specified class that is declared by platform invoke.</returns>
  public static IntPtr OffsetOf<T>(string fieldName);

  /// <summary>Executes one-time method setup tasks without calling the method.</summary>
  /// <param name="m">The method to be checked.</param>
  /// <exception cref="T:System.ArgumentNullException">The `m` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `m` parameter is not a `System.Reflection.MethodInfo` object.</exception>
  public static void Prelink(MethodInfo m);

  /// <summary>Performs a pre-link check for all methods on a class.</summary>
  /// <param name="c">The class whose methods are to be checked.</param>
  /// <exception cref="T:System.ArgumentNullException">The `c` parameter is `null`.</exception>
  public static void PrelinkAll(Type c);

  /// <summary>Copies all characters up to the first null character from an unmanaged ANSI or UTF-8 string to a managed `System.String`, and widens each character to UTF-16.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string. If `ptr` is `null`, the method returns a null string.</returns>
  public static string PtrToStringAnsi(IntPtr ptr);

  /// <summary>Allocates a managed `System.String`, copies a specified number of characters from an unmanaged ANSI or UTF-8 string into it, and widens each character to UTF-16.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <param name="len">The byte count of the input string to copy.</param>
  /// <exception cref="T:System.ArgumentException">`len` is less than zero.</exception>
  /// <returns>A managed string that holds a copy of the native string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringAnsi(IntPtr ptr, int len);

  /// <summary>Allocates a managed `System.String` and copies all characters up to the first null character from a string stored in unmanaged memory into it.</summary>
  /// <param name="ptr">For Unicode platforms, the address of the first Unicode character. -or- For ANSI platforms, the address of the first ANSI character.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringAuto(IntPtr ptr);

  /// <summary>Allocates a managed `System.String` and copies the specified number of characters from a string stored in unmanaged memory into it.</summary>
  /// <param name="ptr">For Unicode platforms, the address of the first Unicode character. -or- For ANSI platforms, the address of the first ANSI character.</param>
  /// <param name="len">The number of characters to copy.</param>
  /// <exception cref="T:System.ArgumentException">`len` is less than zero.</exception>
  /// <returns>A managed string that holds a copy of the native string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringAuto(IntPtr ptr, int len);

  /// <summary>Allocates a managed `System.String` and copies a binary string (BSTR) stored in unmanaged memory into it.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <exception cref="T:System.ArgumentNullException">`ptr` equals `System.IntPtr.Zero`.</exception>
  /// <returns>A managed string that holds a copy of the unmanaged string.</returns>
  public static string PtrToStringBSTR(IntPtr ptr);

  /// <summary>Allocates a managed `System.String` and copies all characters up to the first null character from an unmanaged Unicode string into it.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringUni(IntPtr ptr);

  /// <summary>Allocates a managed `System.String` and copies a specified number of characters from an unmanaged Unicode string into it.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <param name="len">The number of Unicode characters to copy.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringUni(IntPtr ptr, int len);

  /// <summary>Allocates a managed `System.String` and copies all characters up to the first null character from an unmanaged UTF-8 string into it.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringUTF8(IntPtr ptr);

  /// <summary>Allocates a managed `System.String` and copies a specified number of bytes from an unmanaged UTF8 string into it.</summary>
  /// <param name="ptr">The address of the first character of the unmanaged string.</param>
  /// <param name="byteLen">The number of bytes to copy.</param>
  /// <returns>A managed string that holds a copy of the unmanaged string if the value of the `ptr` parameter is not `null`; otherwise, this method returns `null`.</returns>
  public static string PtrToStringUTF8(IntPtr ptr, int byteLen);

  /// <summary>Marshals data from an unmanaged block of memory to a managed object.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <param name="structure">The object to which the data is to be copied. This must be an instance of a formatted class.</param>
  /// <exception cref="T:System.ArgumentException">Structure layout is not sequential or explicit. -or- Structure is a boxed value type.</exception>
  public static void PtrToStructure(IntPtr ptr, object structure);

  /// <summary>Marshals data from an unmanaged block of memory to a newly allocated managed object of the specified type.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <param name="structureType">The type of object to be created. This object must represent a formatted class or a structure.</param>
  /// <exception cref="T:System.ArgumentException">The `structureType` parameter layout is not sequential or explicit. -or- The `structureType` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.ArgumentNullException">`structureType` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">The class specified by `structureType` does not have an accessible parameterless constructor.</exception>
  /// <returns>A managed object containing the data pointed to by the `ptr` parameter.</returns>
  public static object PtrToStructure(IntPtr ptr, Type structureType);

  /// <summary>Marshals data from an unmanaged block of memory to a newly allocated managed object of the type specified by a generic type parameter.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <exception cref="T:System.ArgumentException">The layout of `T` is not sequential or explicit.</exception>
  /// <exception cref="T:System.MissingMethodException">The class specified by `T` does not have an accessible parameterless constructor.</exception>
  /// <returns>A managed object that contains the data that the `ptr` parameter points to.</returns>
  public static T PtrToStructure<T>(IntPtr ptr);

  /// <summary>Marshals data from an unmanaged block of memory to a managed object of the specified type.</summary>
  /// <param name="ptr">A pointer to an unmanaged block of memory.</param>
  /// <param name="structure">The object to which the data is to be copied.</param>
  /// <exception cref="T:System.ArgumentException">Structure layout is not sequential or explicit.</exception>
  public static void PtrToStructure<T>(IntPtr ptr, T structure);

  /// <summary>Requests a pointer to a specified interface from a COM object.</summary>
  /// <param name="pUnk">The interface to be queried.</param>
  /// <param name="iid">The interface identifier (IID) of the requested interface.</param>
  /// <param name="ppv">When this method returns, contains a reference to the returned interface.</param>
  /// <returns>An HRESULT that indicates the success or failure of the call.</returns>
  public static int QueryInterface(IntPtr pUnk, in Guid iid, out IntPtr ppv);

  /// <summary>Reads a single byte from unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory from which to read.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  /// <returns>The byte read from unmanaged memory.</returns>
  public static byte ReadByte(IntPtr ptr);

  /// <summary>Reads a single byte at a given offset (or index) from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory from which to read.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <returns>The byte read from unmanaged memory at the given offset.</returns>
  public static byte ReadByte(IntPtr ptr, int ofs);

  /// <summary>Reads a single byte at a given offset (or index) from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the source object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  /// <returns>The byte read from unmanaged memory at the given offset.</returns>
  public static byte ReadByte(object ptr, int ofs);

  /// <summary>Reads a 16-bit signed integer from unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory from which to read.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  /// <returns>The 16-bit signed integer read from unmanaged memory.</returns>
  public static short ReadInt16(IntPtr ptr);

  /// <summary>Reads a 16-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory from which to read.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <returns>The 16-bit signed integer read from unmanaged memory at the given offset.</returns>
  public static short ReadInt16(IntPtr ptr, int ofs);

  /// <summary>Reads a 16-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the source object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  /// <returns>The 16-bit signed integer read from unmanaged memory at the given offset.</returns>
  public static short ReadInt16(object ptr, int ofs);

  /// <summary>Reads a 32-bit signed integer from unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory from which to read.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  /// <returns>The 32-bit signed integer read from unmanaged memory.</returns>
  public static int ReadInt32(IntPtr ptr);

  /// <summary>Reads a 32-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory from which to read.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <returns>The 32-bit signed integer read from unmanaged memory.</returns>
  public static int ReadInt32(IntPtr ptr, int ofs);

  /// <summary>Reads a 32-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the source object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  /// <returns>The 32-bit signed integer read from unmanaged memory at the given offset.</returns>
  public static int ReadInt32(object ptr, int ofs);

  /// <summary>Reads a 64-bit signed integer from unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory from which to read.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  /// <returns>The 64-bit signed integer read from unmanaged memory.</returns>
  public static long ReadInt64(IntPtr ptr);

  /// <summary>Reads a 64-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory from which to read.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <returns>The 64-bit signed integer read from unmanaged memory at the given offset.</returns>
  public static long ReadInt64(IntPtr ptr, int ofs);

  /// <summary>Reads a 64-bit signed integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the source object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  /// <returns>The 64-bit signed integer read from unmanaged memory at the given offset.</returns>
  public static long ReadInt64(object ptr, int ofs);

  /// <summary>Reads a processor native-sized integer from unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory from which to read.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  /// <returns>The integer read from unmanaged memory. A 32 bit integer is returned on 32 bit machines and a 64 bit integer is returned on 64 bit machines.</returns>
  public static IntPtr ReadIntPtr(IntPtr ptr);

  /// <summary>Reads a processor native-sized integer at a given offset from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory from which to read.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <returns>The integer read from unmanaged memory at the given offset.</returns>
  public static IntPtr ReadIntPtr(IntPtr ptr, int ofs);

  /// <summary>Reads a processor native-sized integer from unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the source object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before reading.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  /// <returns>The integer read from unmanaged memory at the given offset.</returns>
  public static IntPtr ReadIntPtr(object ptr, int ofs);

  /// <summary>Resizes a block of memory previously allocated with `System.Runtime.InteropServices.Marshal.AllocCoTaskMem(System.Int32)`.</summary>
  /// <param name="pv">A pointer to memory allocated with `System.Runtime.InteropServices.Marshal.AllocCoTaskMem(System.Int32)`.</param>
  /// <param name="cb">The new size of the allocated block.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to satisfy the request.</exception>
  /// <returns>An integer representing the address of the reallocated block of memory. This memory must be released with `System.Runtime.InteropServices.Marshal.FreeCoTaskMem(System.IntPtr)`.</returns>
  public static IntPtr ReAllocCoTaskMem(IntPtr pv, int cb);

  /// <summary>Resizes a block of memory previously allocated with `System.Runtime.InteropServices.Marshal.AllocHGlobal(System.IntPtr)`.</summary>
  /// <param name="pv">A pointer to memory allocated with `System.Runtime.InteropServices.Marshal.AllocHGlobal(System.IntPtr)`.</param>
  /// <param name="cb">The new size of the allocated block. This is not a pointer; it is the byte count you are requesting, cast to type `System.IntPtr`. If you pass a pointer, it is treated as a size.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to satisfy the request.</exception>
  /// <returns>A pointer to the reallocated memory. This memory must be released using `System.Runtime.InteropServices.Marshal.FreeHGlobal(System.IntPtr)`.</returns>
  public static IntPtr ReAllocHGlobal(IntPtr pv, IntPtr cb);

  /// <summary>Decrements the reference count on the specified interface.</summary>
  /// <param name="pUnk">The interface to release.</param>
  /// <returns>The new value of the reference count on the interface specified by the `pUnk` parameter.</returns>
  public static int Release(IntPtr pUnk);

  /// <summary>Decrements the reference count of the Runtime Callable Wrapper (RCW) associated with the specified COM object.</summary>
  /// <param name="o">The COM object to release.</param>
  /// <exception cref="T:System.ArgumentException">`o` is not a valid COM object.</exception>
  /// <exception cref="T:System.NullReferenceException">`o` is `null`.</exception>
  /// <returns>The new value of the reference count of the RCW associated with `o`. This value is typically zero since the RCW keeps just one reference to the wrapped COM object regardless of the number of managed clients calling it.</returns>
  public static int ReleaseComObject(object o);

  /// <summary>Allocates an unmanaged binary string (BSTR) and copies the contents of a managed `System.Security.SecureString` object into it.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where the `s` parameter was copied to, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToBSTR(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where the `s` parameter was copied to, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToCoTaskMemAnsi(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where the `s` parameter was copied to, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToCoTaskMemUnicode(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` into unmanaged memory, converting into ANSI format as it copies.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, to where the `s` parameter was copied, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToGlobalAllocAnsi(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object into unmanaged memory.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where `s` was copied, or 0 if `s` is a `System.Security.SecureString` object whose length is 0.</returns>
  public static IntPtr SecureStringToGlobalAllocUnicode(SecureString s);

  /// <summary>Sets data referenced by the specified key in the specified COM object.</summary>
  /// <param name="obj">The COM object in which to store the data.</param>
  /// <param name="key">The key in the internal hash table of the COM object in which to store the data.</param>
  /// <param name="data">The data to set.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`. -or- `key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`obj` is not a COM object. -or- `obj` is a Windows Runtime object.</exception>
  /// <returns>`true` if the data was set successfully; otherwise, `false`.</returns>
  public static bool SetComObjectData(object obj, object key, object data);

  /// <summary>Sets the last platform invoke error on the current thread.</summary>
  /// <param name="error">The error to set.</param>
  public static void SetLastPInvokeError(int error);

  /// <summary>Sets the last system error on the current thread.</summary>
  /// <param name="error">The error to set.</param>
  public static void SetLastSystemError(int error);

  /// <summary>Returns the unmanaged size of an object in bytes.</summary>
  /// <param name="structure">The object whose size is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">The `structure` parameter is `null`.</exception>
  /// <returns>The size of the specified object in unmanaged code.</returns>
  public static int SizeOf(object structure);

  /// <summary>Returns the size of an unmanaged type in bytes.</summary>
  /// <param name="t">The type whose size is to be returned.</param>
  /// <exception cref="T:System.ArgumentException">The `t` parameter is a generic type definition.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `t` parameter is `null`.</exception>
  /// <returns>The size of the specified type in unmanaged code.</returns>
  public static int SizeOf(Type t);

  /// <summary>Returns the size of an unmanaged type in bytes.</summary>
  /// <returns>The size, in bytes, of the type that is specified by the `T` generic type parameter.</returns>
  public static int SizeOf<T>();

  /// <summary>Returns the unmanaged size of an object of a specified type in bytes.</summary>
  /// <param name="structure">The object whose size is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">The `structure` parameter is `null`.</exception>
  /// <returns>The size, in bytes, of the specified object in unmanaged code.</returns>
  public static int SizeOf<T>(T structure);

  /// <summary>Allocates a BSTR and copies the contents of a managed `System.String` into it.</summary>
  /// <param name="s">The managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length for `s` is out of range.</exception>
  /// <returns>An unmanaged pointer to the `BSTR`, or 0 if `s` is null.</returns>
  public static IntPtr StringToBSTR(string s);

  /// <summary>Copies the contents of a managed `System.String` to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `s` parameter exceeds the maximum length allowed by the operating system.</exception>
  /// <returns>An integer representing a pointer to the block of memory allocated for the string, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToCoTaskMemAnsi(string s);

  /// <summary>Copies the contents of a managed `System.String` to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length for `s` is out of range.</exception>
  /// <returns>The allocated memory block, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToCoTaskMemAuto(string s);

  /// <summary>Copies the contents of a managed `System.String` to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `s` parameter exceeds the maximum length allowed by the operating system.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>An integer representing a pointer to the block of memory allocated for the string, or 0 if s is `null`.</returns>
  public static IntPtr StringToCoTaskMemUni(string s);

  /// <summary>Copies the contents of a managed `System.String` to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `s` parameter exceeds the maximum length allowed by the operating system.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>An integer representing a pointer to the block of memory allocated for the string, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToCoTaskMemUTF8(string s);

  /// <summary>Copies the contents of a managed `System.String` into unmanaged memory, converting into ANSI format as it copies.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `s` parameter exceeds the maximum length allowed by the operating system.</exception>
  /// <returns>The address, in unmanaged memory, to where `s` was copied, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToHGlobalAnsi(string s);

  /// <summary>Copies the contents of a managed `System.String` into unmanaged memory, converting into ANSI format if required.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, to where the string was copied, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToHGlobalAuto(string s);

  /// <summary>Copies the contents of a managed `System.String` into unmanaged memory.</summary>
  /// <param name="s">A managed string to be copied.</param>
  /// <exception cref="T:System.OutOfMemoryException">The method could not allocate enough native heap memory.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `s` parameter exceeds the maximum length allowed by the operating system.</exception>
  /// <returns>The address, in unmanaged memory, to where the `s` was copied, or 0 if `s` is `null`.</returns>
  public static IntPtr StringToHGlobalUni(string s);

  /// <summary>Marshals data from a managed object to an unmanaged block of memory.</summary>
  /// <param name="structure">A managed object that holds the data to be marshaled. This object must be a structure or an instance of a formatted class.</param>
  /// <param name="ptr">A pointer to an unmanaged block of memory, which must be allocated before this method is called.</param>
  /// <param name="fDeleteOld">`true` to call the `System.Runtime.InteropServices.Marshal.DestroyStructure(System.IntPtr,System.Type)` method on the `ptr` parameter before this method copies the data. The block must contain valid data. Note that passing `false` when the memory block already contains data can lead to a memory leak.</param>
  /// <exception cref="T:System.ArgumentException">`structure` is a reference type that is not a formatted class. -or- `structure` is an instance of a generic type (in the .NET Framework 4.5 and earlier versions only).</exception>
  public static void StructureToPtr(object structure, IntPtr ptr, bool fDeleteOld);

  /// <summary>Marshals data from a managed object of a specified type to an unmanaged block of memory.</summary>
  /// <param name="structure">A managed object that holds the data to be marshaled. The object must be a structure or an instance of a formatted class.</param>
  /// <param name="ptr">A pointer to an unmanaged block of memory, which must be allocated before this method is called.</param>
  /// <param name="fDeleteOld">`true` to call the `System.Runtime.InteropServices.Marshal.DestroyStructure(System.IntPtr)` method on the `ptr` parameter before this method copies the data. The block must contain valid data. Note that passing `false` when the memory block already contains data can lead to a memory leak.</param>
  /// <exception cref="T:System.ArgumentException">`structure` is a reference type that is not a formatted class.</exception>
  public static void StructureToPtr<T>(T structure, IntPtr ptr, bool fDeleteOld);

  /// <summary>Throws an exception with a specific failure HRESULT value.</summary>
  /// <param name="errorCode">The HRESULT corresponding to the desired exception.</param>
  public static void ThrowExceptionForHR(int errorCode);

  /// <summary>Throws an exception with a specific failure HRESULT, based on the specified IErrorInfo interface.</summary>
  /// <param name="errorCode">The HRESULT corresponding to the desired exception.</param>
  /// <param name="errorInfo">A pointer to the IErrorInfo interface that provides more information about the error. You can specify `IntPtr(0)` to use the current IErrorInfo interface, or `IntPtr(-1)` to ignore the current IErrorInfo interface and construct the exception just from the error code.</param>
  public static void ThrowExceptionForHR(int errorCode, IntPtr errorInfo);

  /// <summary>Call `Marshal.ThrowExceptionForHR(errorCode, iid, pUnk)`.</summary>
  public static void ThrowExceptionForHR(int errorCode, in Guid iid, IntPtr pUnk);

  /// <summary>Gets the address of the element at the specified index inside the specified array.</summary>
  /// <param name="arr">The array that contains the desired element.</param>
  /// <param name="index">The index in the `arr` parameter of the desired element.</param>
  /// <returns>The address of `index` inside `arr`.</returns>
  public static IntPtr UnsafeAddrOfPinnedArrayElement(Array arr, int index);

  /// <summary>Gets the address of the element at the specified index in an array of a specified type.</summary>
  /// <param name="arr">The array that contains the desired element.</param>
  /// <param name="index">The index of the desired element in the `arr` array.</param>
  /// <returns>The address of `index` in `arr`.</returns>
  public static IntPtr UnsafeAddrOfPinnedArrayElement<T>(T[] arr, int index);

  /// <summary>Writes a single byte value to unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteByte(IntPtr ptr, byte val);

  /// <summary>Writes a single byte value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory to write to.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteByte(IntPtr ptr, int ofs, byte val);

  /// <summary>Writes a single byte value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteByte(object ptr, int ofs, byte val);

  /// <summary>Writes a character as a 16-bit integer value to unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteInt16(IntPtr ptr, char val);

  /// <summary>Writes a 16-bit integer value to unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteInt16(IntPtr ptr, short val);

  /// <summary>Writes a 16-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in the native heap to write to.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteInt16(IntPtr ptr, int ofs, char val);

  /// <summary>Writes a 16-bit signed integer value into unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory to write to.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteInt16(IntPtr ptr, int ofs, short val);

  /// <summary>Writes a 16-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteInt16(object ptr, int ofs, char val);

  /// <summary>Writes a 16-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteInt16(object ptr, int ofs, short val);

  /// <summary>Writes a 32-bit signed integer value to unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteInt32(IntPtr ptr, int val);

  /// <summary>Writes a 32-bit signed integer value into unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory to write to.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteInt32(IntPtr ptr, int ofs, int val);

  /// <summary>Writes a 32-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteInt32(object ptr, int ofs, int val);

  /// <summary>Writes a 64-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory to write.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteInt64(IntPtr ptr, int ofs, long val);

  /// <summary>Writes a 64-bit signed integer value to unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteInt64(IntPtr ptr, long val);

  /// <summary>Writes a 64-bit signed integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteInt64(object ptr, int ofs, long val);

  /// <summary>Writes a processor native-sized integer value to unmanaged memory at a specified offset.</summary>
  /// <param name="ptr">The base address in unmanaged memory to write to.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  public static void WriteIntPtr(IntPtr ptr, int ofs, IntPtr val);

  /// <summary>Writes a processor native-sized integer value into unmanaged memory.</summary>
  /// <param name="ptr">The address in unmanaged memory to write to.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">`ptr` is not a recognized format. -or- `ptr` is `null`. -or- `ptr` is invalid.</exception>
  public static void WriteIntPtr(IntPtr ptr, IntPtr val);

  /// <summary>Writes a processor native-sized integer value to unmanaged memory.</summary>
  /// <param name="ptr">The base address in unmanaged memory of the target object.</param>
  /// <param name="ofs">An additional byte offset, which is added to the `ptr` parameter before writing.</param>
  /// <param name="val">The value to write.</param>
  /// <exception cref="T:System.AccessViolationException">Base address (`ptr`) plus offset byte (`ofs`) produces a null or invalid address.</exception>
  /// <exception cref="T:System.ArgumentException">`ptr` is an `System.Runtime.InteropServices.ArrayWithOffset` object. This method does not accept `System.Runtime.InteropServices.ArrayWithOffset` parameters.</exception>
  public static void WriteIntPtr(object ptr, int ofs, IntPtr val);

  /// <summary>Frees a BSTR pointer that was allocated using the `System.Runtime.InteropServices.Marshal.SecureStringToBSTR(System.Security.SecureString)` method.</summary>
  /// <param name="s">The address of the `BSTR` to free.</param>
  public static void ZeroFreeBSTR(IntPtr s);

  /// <summary>Frees an unmanaged string pointer that was allocated using the `System.Runtime.InteropServices.Marshal.SecureStringToCoTaskMemAnsi(System.Security.SecureString)` method.</summary>
  /// <param name="s">The address of the unmanaged string to free.</param>
  public static void ZeroFreeCoTaskMemAnsi(IntPtr s);

  /// <summary>Frees an unmanaged string pointer that was allocated using the `System.Runtime.InteropServices.Marshal.SecureStringToCoTaskMemUnicode(System.Security.SecureString)` method.</summary>
  /// <param name="s">The address of the unmanaged string to free.</param>
  public static void ZeroFreeCoTaskMemUnicode(IntPtr s);

  /// <summary>Frees an unmanaged string pointer that was allocated using the `System.Runtime.InteropServices.Marshal.StringToCoTaskMemUTF8(System.String)` method.</summary>
  /// <param name="s">The address of the unmanaged string to free.</param>
  public static void ZeroFreeCoTaskMemUTF8(IntPtr s);

  /// <summary>Frees an unmanaged string pointer that was allocated using the `System.Runtime.InteropServices.Marshal.SecureStringToGlobalAllocAnsi(System.Security.SecureString)` method.</summary>
  /// <param name="s">The address of the unmanaged string to free.</param>
  public static void ZeroFreeGlobalAllocAnsi(IntPtr s);

  /// <summary>Frees an unmanaged string pointer that was allocated using the `System.Runtime.InteropServices.Marshal.SecureStringToGlobalAllocUnicode(System.Security.SecureString)` method.</summary>
  /// <param name="s">The address of the unmanaged string to free.</param>
  public static void ZeroFreeGlobalAllocUnicode(IntPtr s);
}
