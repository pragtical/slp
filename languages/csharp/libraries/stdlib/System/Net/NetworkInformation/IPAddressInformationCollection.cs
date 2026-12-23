using System.Net.NetworkInformation;

/// <summary>Stores a set of `System.Net.NetworkInformation.IPAddressInformation` types.</summary>
public class IPAddressInformationCollection {

  /// <summary>Gets the number of `System.Net.NetworkInformation.IPAddressInformation` types in this collection.</summary>
  /// <returns>An `System.Int32` value that contains the number of `System.Net.NetworkInformation.IPAddressInformation` types in this collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether access to this collection is read-only.</summary>
  /// <returns>`true` in all cases.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the `System.Net.NetworkInformation.IPAddressInformation` at the specified index in the collection.</summary>
  /// <param name="index">The zero-based index of the element.</param>
  /// <returns>The `System.Net.NetworkInformation.IPAddressInformation` at the specified location.</returns>
  public IPAddressInformation Item { get; }

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  /// <param name="address">The object to be added to the collection.</param>
  public void Add(IPAddressInformation address);

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  public void Clear();

  /// <summary>Checks whether the collection contains the specified `System.Net.NetworkInformation.IPAddressInformation` object.</summary>
  /// <param name="address">The `System.Net.NetworkInformation.IPAddressInformation` object to be searched in the collection.</param>
  /// <returns>`true` if the `System.Net.NetworkInformation.IPAddressInformation` object exists in the collection; otherwise. `false`.</returns>
  public bool Contains(IPAddressInformation address);

  /// <summary>Copies the collection to the specified array.</summary>
  /// <param name="array">A one-dimensional array that receives a copy of the collection.</param>
  /// <param name="offset">The zero-based index in `array` at which the copy begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in this `System.Net.NetworkInformation.IPAddressInformation` is greater than the available space from `offset` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The elements in this `System.Net.NetworkInformation.IPAddressInformation` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(IPAddressInformation[] array, int offset);

  /// <summary>Returns an object that can be used to iterate through this collection.</summary>
  /// <returns>An object that implements the `System.Collections.IEnumerator` interface and provides access to the `System.Net.NetworkInformation.IPAddressInformation` types in this collection.</returns>
  public IEnumerator<IPAddressInformation> GetEnumerator();

  /// <summary>Throws a `System.NotSupportedException` because this operation is not supported for this collection.</summary>
  /// <param name="address">The object to be removed.</param>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public bool Remove(IPAddressInformation address);
}
