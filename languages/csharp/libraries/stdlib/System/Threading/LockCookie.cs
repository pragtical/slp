using System.Threading;

/// <summary>Defines the lock that implements single-writer/multiple-reader semantics. This is a value type.</summary>
public struct LockCookie {

  /// <summary>Indicates whether a specified object is a `System.Threading.LockCookie` and is equal to the current instance.</summary>
  /// <param name="obj">The object to compare to the current instance.</param>
  /// <returns>`true` if the value of `obj` is equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to the specified `System.Threading.LockCookie`.</summary>
  /// <param name="obj">The `System.Threading.LockCookie` to compare to the current instance.</param>
  /// <returns>`true` if `obj` is equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(LockCookie obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
