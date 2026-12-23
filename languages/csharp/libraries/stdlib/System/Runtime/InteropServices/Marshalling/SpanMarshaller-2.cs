using System.Runtime.InteropServices.Marshalling;

/// <summary>Supports marshalling a `System.Span` from managed value to a contiguous native array of the unmanaged values of the elements.</summary>
public class SpanMarshaller<T,TUnmanagedElement> {

  /// <summary>Allocates space to store the managed elements.</summary>
  /// <param name="unmanaged">The unmanaged value.</param>
  /// <param name="numElements">The number of elements in the unmanaged collection.</param>
  /// <returns>A span over enough memory to contain `numElements` elements.</returns>
  public static Span<T> AllocateContainerForManagedElements(TUnmanagedElement* unmanaged, int numElements);

  /// <summary>Allocates the space to store the unmanaged elements.</summary>
  /// <param name="managed">The managed span.</param>
  /// <param name="numElements">The number of elements in the span.</param>
  /// <returns>A pointer to the block of memory for the unmanaged elements.</returns>
  public static TUnmanagedElement* AllocateContainerForUnmanagedElements(Span<T> managed, out int numElements);

  /// <summary>Frees the allocated unmanaged memory.</summary>
  /// <param name="unmanaged">A pointer to the allocated unmanaged memory.</param>
  public static void Free(TUnmanagedElement* unmanaged);

  /// <summary>Gets a span of the space where the managed collection elements should be stored.</summary>
  /// <param name="managed">A span over the space to store the managed elements.</param>
  /// <returns>A span over the managed memory that can contain the specified number of elements.</returns>
  public static Span<T> GetManagedValuesDestination(Span<T> managed);

  /// <summary>Gets a span of the managed collection elements.</summary>
  /// <param name="managed">The managed collection.</param>
  /// <returns>A span of the managed collection elements.</returns>
  public static ReadOnlySpan<T> GetManagedValuesSource(Span<T> managed);

  /// <summary>Gets a span of the space where the unmanaged collection elements should be stored.</summary>
  /// <param name="unmanaged">The pointer to the block of memory for the unmanaged elements.</param>
  /// <param name="numElements">The number of elements that will be copied into the memory block.</param>
  /// <returns>A span over the unmanaged memory that can contain the specified number of elements.</returns>
  public static Span<TUnmanagedElement> GetUnmanagedValuesDestination(TUnmanagedElement* unmanaged, int numElements);

  /// <summary>Gets a span of the native collection elements.</summary>
  /// <param name="unmanaged">The unmanaged value.</param>
  /// <param name="numElements">The number of elements in the unmanaged collection.</param>
  /// <returns>A span over the native collection elements.</returns>
  public static ReadOnlySpan<TUnmanagedElement> GetUnmanagedValuesSource(TUnmanagedElement* unmanaged, int numElements);

  /// <summary>Supports marshalling from managed into unmanaged in a call from managed code to unmanaged code.</summary>
  public struct ManagedToUnmanagedIn<T,TUnmanagedElement> {

    /// <summary>Gets the size of the caller-allocated buffer to allocate.</summary>
    public static int BufferSize { get; }

    /// <summary>Frees resources.</summary>
    public void Free();

    /// <summary>Initializes the `System.Runtime.InteropServices.Marshalling.SpanMarshaller.ManagedToUnmanagedIn` marshaller.</summary>
    /// <param name="managed">The span to be marshalled.</param>
    /// <param name="buffer">The buffer that may be used for marshalling.</param>
    public void FromManaged(Span<T> managed, Span<TUnmanagedElement> buffer);

    /// <summary>Gets a span that points to the memory where the managed values of the array are stored.</summary>
    /// <returns>A span over the managed values of the array.</returns>
    public ReadOnlySpan<T> GetManagedValuesSource();

    /// <summary>Returns a reference to the marshalled array.</summary>
    /// <returns>A reference that can be pinned and directly passed to unmanaged code.</returns>
    public TUnmanagedElement GetPinnableReference();

    /// <summary>Gets a pinnable reference to the managed span.</summary>
    /// <param name="managed">The managed span.</param>
    /// <returns>A reference that can be pinned and directly passed to unmanaged code.</returns>
    public static T GetPinnableReference(Span<T> managed);

    /// <summary>Returns a span that points to the memory where the unmanaged values of the array should be stored.</summary>
    /// <returns>A span where unmanaged values of the array should be stored.</returns>
    public Span<TUnmanagedElement> GetUnmanagedValuesDestination();

    /// <summary>Returns the unmanaged value representing the array.</summary>
    /// <returns>The unmanaged value representing the array.</returns>
    public TUnmanagedElement* ToUnmanaged();
  }
}
