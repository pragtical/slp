using System.Runtime.InteropServices.Marshalling;

/// <summary>Represents a marshaller for an array of pointers.</summary>
public class PointerArrayMarshaller<T,TUnmanagedElement> {

  /// <summary>Allocates memory for the unmanaged representation of the array.</summary>
  /// <param name="managed">The managed array to marshal.</param>
  /// <param name="numElements">The unmanaged element count.</param>
  /// <returns>The unmanaged pointer to the allocated memory.</returns>
  public static TUnmanagedElement* AllocateContainerForUnmanagedElements(T*[] managed, out int numElements);

  /// <summary>Gets a source for the managed elements in the array.</summary>
  /// <param name="managed">The managed array to get a source for.</param>
  /// <returns>The `System.ReadOnlySpan` containing the managed elements to marshal.</returns>
  public static ReadOnlySpan<IntPtr> GetManagedValuesSource(T*[] managed);

  /// <summary>Gets a destination for the unmanaged elements in the array.</summary>
  /// <param name="unmanaged">The unmanaged allocation to get a destination for.</param>
  /// <param name="numElements">The unmanaged element count.</param>
  /// <returns>The `System.Span` of unmanaged elements.</returns>
  public static Span<TUnmanagedElement> GetUnmanagedValuesDestination(TUnmanagedElement* unmanaged, int numElements);

  /// <summary>Allocates memory for the managed representation of the array.</summary>
  /// <param name="unmanaged">The unmanaged array.</param>
  /// <param name="numElements">The unmanaged element count.</param>
  /// <returns>The managed array.</returns>
  public static T*[] AllocateContainerForManagedElements(TUnmanagedElement* unmanaged, int numElements);

  /// <summary>Gets a destination for the managed elements in the array.</summary>
  /// <param name="managed">The managed array to get a destination for.</param>
  /// <returns>The `System.Span` of managed elements.</returns>
  public static Span<IntPtr> GetManagedValuesDestination(T*[] managed);

  /// <summary>Gets a source for the unmanaged elements in the array.</summary>
  /// <param name="unmanagedValue">The unmanaged array to get a source for.</param>
  /// <param name="numElements">The unmanaged element count.</param>
  /// <returns>The `System.ReadOnlySpan` containing the unmanaged elements to marshal.</returns>
  public static ReadOnlySpan<TUnmanagedElement> GetUnmanagedValuesSource(TUnmanagedElement* unmanagedValue, int numElements);

  /// <summary>Frees memory for the unmanaged array.</summary>
  /// <param name="unmanaged">The unmanaged array.</param>
  public static void Free(TUnmanagedElement* unmanaged);

  /// <summary>Represents a marshaller for marshalling an array from managed to unmanaged.</summary>
  public struct ManagedToUnmanagedIn<T,TUnmanagedElement> {

    /// <summary>Gets the requested caller-allocated buffer size.</summary>
    public static int BufferSize { get; }

    /// <summary>Initializes the `System.Runtime.InteropServices.Marshalling.PointerArrayMarshaller.ManagedToUnmanagedIn` marshaller.</summary>
    /// <param name="array">The array to be marshalled.</param>
    /// <param name="buffer">The buffer that may be used for marshalling.</param>
    public void FromManaged(T*[] array, Span<TUnmanagedElement> buffer);

    /// <summary>Returns a span that points to the memory where the managed values of the array are stored.</summary>
    /// <returns>A span over managed values of the array.</returns>
    public ReadOnlySpan<IntPtr> GetManagedValuesSource();

    /// <summary>Returns a span that points to the memory where the unmanaged values of the array should be stored.</summary>
    /// <returns>A span where unmanaged values of the array should be stored.</returns>
    public Span<TUnmanagedElement> GetUnmanagedValuesDestination();

    /// <summary>Returns a reference to the marshalled array.</summary>
    /// <returns>A pinnable reference to the unmanaged marshalled array.</returns>
    public TUnmanagedElement GetPinnableReference();

    /// <summary>Gets a pinnable reference to the managed array.</summary>
    /// <param name="array">The managed array.</param>
    /// <returns>The reference that can be pinned and directly passed to unmanaged code.</returns>
    public static byte GetPinnableReference(T*[] array);

    /// <summary>Returns the unmanaged value representing the array.</summary>
    /// <returns>A pointer to the beginning of the unmanaged value.</returns>
    public TUnmanagedElement* ToUnmanaged();

    /// <summary>Frees resources.</summary>
    public void Free();
  }
}
