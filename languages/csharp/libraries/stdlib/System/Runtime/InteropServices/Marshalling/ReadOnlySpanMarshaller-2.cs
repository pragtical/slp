using System.Runtime.InteropServices.Marshalling;

/// <summary>Supports marshalling a `System.ReadOnlySpan` from managed value to a contiguous native array of the unmanaged values of the elements.</summary>
public class ReadOnlySpanMarshaller<T,TUnmanagedElement> {

  /// <summary>Supports marshalling from managed into unmanaged in a call from managed code to unmanaged code.</summary>
  public struct ManagedToUnmanagedIn<T,TUnmanagedElement> {

    /// <summary>Gets the size of the caller-allocated buffer to allocate.</summary>
    public static int BufferSize { get; }

    /// <summary>Frees resources.</summary>
    public void Free();

    /// <summary>Initializes the `System.Runtime.InteropServices.Marshalling.SpanMarshaller.ManagedToUnmanagedIn` marshaller.</summary>
    /// <param name="managed">The span to be marshalled.</param>
    /// <param name="buffer">The buffer that may be used for marshalling.</param>
    public void FromManaged(ReadOnlySpan<T> managed, Span<TUnmanagedElement> buffer);

    /// <summary>Returns a span that points to the memory where the managed values of the array are stored.</summary>
    /// <returns>A span over managed values of the array.</returns>
    public ReadOnlySpan<T> GetManagedValuesSource();

    /// <summary>Returns a reference to the marshalled array.</summary>
    /// <returns>A reference that can be pinned and directly passed to unmanaged code.</returns>
    public TUnmanagedElement GetPinnableReference();

    /// <summary>Pins the managed span to a pointer to pass directly to unmanaged code.</summary>
    /// <param name="managed">The managed span.</param>
    /// <returns>A reference that can be pinned and directly passed to unmanaged code.</returns>
    public static T GetPinnableReference(ReadOnlySpan<T> managed);

    /// <summary>Returns a span that points to the memory where the unmanaged values of the array should be stored.</summary>
    /// <returns>A span where unmanaged values of the array should be stored.</returns>
    public Span<TUnmanagedElement> GetUnmanagedValuesDestination();

    /// <summary>Returns the unmanaged value representing the array.</summary>
    /// <returns>The unmanaged value representing the array.</returns>
    public TUnmanagedElement* ToUnmanaged();
  }

  /// <summary>Supports marshalling from unmanaged to managed in a call from managed code to unmanaged code. For example, return values and out parameters in P/Invoke methods.</summary>
  public struct ManagedToUnmanagedOut<T,TUnmanagedElement> {

    /// <summary>Frees resources.</summary>
    public void Free();

    /// <summary>Initializes the `System.Runtime.InteropServices.Marshalling.ReadOnlySpanMarshaller.ManagedToUnmanagedOut` marshaller.</summary>
    /// <param name="unmanaged">A pointer to the array to be unmarshalled from native to managed.</param>
    public void FromUnmanaged(TUnmanagedElement* unmanaged);

    /// <summary>Returns a span that points to the memory where the managed elements of the array should be stored.</summary>
    /// <param name="numElements">The number of elements in the array.</param>
    /// <returns>A span where managed values of the array should be stored.</returns>
    public Span<T> GetManagedValuesDestination(int numElements);

    /// <summary>Returns a span that points to the memory where the unmanaged elements of the array are stored.</summary>
    /// <param name="numElements">The number of elements in the array.</param>
    /// <returns>A span over unmanaged values of the array.</returns>
    public ReadOnlySpan<TUnmanagedElement> GetUnmanagedValuesSource(int numElements);

    /// <summary>Returns the managed value representing the native array.</summary>
    /// <returns>A span over managed values of the array.</returns>
    public ReadOnlySpan<T> ToManaged();
  }

  /// <summary>Supports marshalling from managed into unmanaged in a call from unmanaged code to managed code.</summary>
  public class UnmanagedToManagedOut<T,TUnmanagedElement> {

    /// <summary>Allocates the space to store the unmanaged elements.</summary>
    /// <param name="managed">The managed span.</param>
    /// <param name="numElements">The number of elements in the span.</param>
    /// <returns>A pointer to the block of memory for the unmanaged elements.</returns>
    public static TUnmanagedElement* AllocateContainerForUnmanagedElements(ReadOnlySpan<T> managed, out int numElements);

    /// <summary>Gets a span of the managed collection elements.</summary>
    /// <param name="managed">The managed collection.</param>
    /// <returns>A span of the managed collection elements.</returns>
    public static ReadOnlySpan<T> GetManagedValuesSource(ReadOnlySpan<T> managed);

    /// <summary>Gets a span of the space where the unmanaged collection elements should be stored.</summary>
    /// <param name="unmanaged">The pointer to the block of memory for the unmanaged elements.</param>
    /// <param name="numElements">The number of elements that will be copied into the memory block.</param>
    /// <returns>A span over the unmanaged memory that can contain the specified number of elements.</returns>
    public static Span<TUnmanagedElement> GetUnmanagedValuesDestination(TUnmanagedElement* unmanaged, int numElements);
  }
}
