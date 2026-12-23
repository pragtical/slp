using System.Runtime.InteropServices;

/// <summary>Encapsulates an array and an offset within the specified array.</summary>
public struct ArrayWithOffset {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ArrayWithOffset` structure.</summary>
  /// <param name="array">A managed array.</param>
  /// <param name="offset">The offset in bytes, of the element to be passed through platform invoke.</param>
  /// <exception cref="T:System.ArgumentException">The array is larger than 2 gigabytes (GB).</exception>
  public ArrayWithOffset(object array, int offset);

  /// <summary>Indicates whether the specified object matches the current `System.Runtime.InteropServices.ArrayWithOffset` object.</summary>
  /// <param name="obj">Object to compare with this instance.</param>
  /// <returns>`true` if the object matches this `System.Runtime.InteropServices.ArrayWithOffset`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the specified `System.Runtime.InteropServices.ArrayWithOffset` object matches the current instance.</summary>
  /// <param name="obj">An `System.Runtime.InteropServices.ArrayWithOffset` object to compare with this instance.</param>
  /// <returns>`true` if the specified `System.Runtime.InteropServices.ArrayWithOffset` object matches the current instance; otherwise, `false`.</returns>
  public bool Equals(ArrayWithOffset obj);

  /// <summary>Returns the managed array referenced by this `System.Runtime.InteropServices.ArrayWithOffset`.</summary>
  /// <returns>The managed array this instance references.</returns>
  public object GetArray();

  /// <summary>Returns a hash code for this value type.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the offset provided when this `System.Runtime.InteropServices.ArrayWithOffset` was constructed.</summary>
  /// <returns>The offset for this instance.</returns>
  public int GetOffset();
}
