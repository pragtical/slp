using System.Net.NetworkInformation;

/// <summary>Stores a set of `System.Net.IPAddress` types.</summary>
public class IPAddressCollection {

  /// <summary>Gets the number of `System.Net.IPAddress` types in this collection.</summary>
  /// <returns>An `System.Int32` value that contains the number of `System.Net.IPAddress` types in this collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether access to this collection is read-only.</summary>
  /// <returns>`true` in all cases.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the `System.Net.IPAddress` at the specific index of the collection.</summary>
  /// <param name="index">The index of interest.</param>
  /// <returns>The `System.Net.IPAddress` at the specific index in the collection.</returns>
  public IPAddress Item { get; }

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  /// <param name="address">The object to be added to the collection.</param>
  public void Add(IPAddress address);

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  public void Clear();

  /// <summary>Checks whether the collection contains the specified `System.Net.IPAddress` object.</summary>
  /// <param name="address">The `System.Net.IPAddress` object to be searched in the collection.</param>
  /// <returns>`true` if the `System.Net.IPAddress` object exists in the collection; otherwise, `false`.</returns>
  public bool Contains(IPAddress address);

  /// <summary>Copies the elements in this collection to a one-dimensional array of type `System.Net.IPAddress`.</summary>
  /// <param name="array">A one-dimensional array that receives a copy of the collection.</param>
  /// <param name="offset">The zero-based index in `array` at which the copy begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in this `System.Net.NetworkInformation.IPAddressCollection` is greater than the available space from `offset` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The elements in this `System.Net.NetworkInformation.IPAddressCollection` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(IPAddress[] array, int offset);

  /// <summary>Returns an object that can be used to iterate through this collection.</summary>
  /// <returns>An object that implements the `System.Collections.IEnumerator` interface and provides access to the `System.Net.NetworkInformation.IPAddressCollection` types in this collection.</returns>
  public IEnumerator<IPAddress> GetEnumerator();

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  /// <param name="address">The object to be removed.</param>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public bool Remove(IPAddress address);
}
