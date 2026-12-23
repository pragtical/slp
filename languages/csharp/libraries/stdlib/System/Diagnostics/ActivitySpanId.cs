using System.Diagnostics;

/// <summary>Represents a `System.Diagnostics.Activity.SpanId` formatted based on a W3C standard.</summary>
public struct ActivitySpanId {

  /// <summary>Copies the 8 bytes of the current `System.Diagnostics.ActivitySpanId` to a specified span.</summary>
  /// <param name="destination">The span to which the 8 bytes of the SpanID are to be copied.</param>
  public void CopyTo(Span<byte> destination);

  /// <summary>Creates a new `System.Diagnostics.ActivitySpanId` value from a read-only span of eight bytes.</summary>
  /// <param name="idData">A read-only span of eight bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`idData` does not contain eight bytes.</exception>
  /// <returns>The new span ID.</returns>
  public static ActivitySpanId CreateFromBytes(ReadOnlySpan<byte> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivitySpanId` value from a read-only span of 16 hexadecimal characters.</summary>
  /// <param name="idData">A span that contains 16 hexadecimal characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`idData` does not contain 16 hexadecimal characters. -or- The characters in `idData` are not all lower-case hexadecimal characters or all zeros.</exception>
  /// <returns>The new span ID.</returns>
  public static ActivitySpanId CreateFromString(ReadOnlySpan<char> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivitySpanId` value from a read-only span of UTF8-encoded bytes.</summary>
  /// <param name="idData">A read-only span of UTF8-encoded bytes.</param>
  /// <returns>The new span ID.</returns>
  public static ActivitySpanId CreateFromUtf8String(ReadOnlySpan<byte> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivitySpanId` based on a random number (that is very likely to be unique).</summary>
  /// <returns>The new span ID.</returns>
  public static ActivitySpanId CreateRandom();

  /// <summary>Determines whether this instance and the specified `System.Diagnostics.ActivitySpanId` instance have the same value.</summary>
  /// <param name="spanId">The instance to compare.</param>
  /// <returns>`true` if `spanId` has the same hex value as the current instance; otherwise, `false`.</returns>
  public bool Equals(ActivitySpanId spanId);

  /// <summary>the current instance and a specified object, which also must be an `System.Diagnostics.ActivitySpanId` instance, have the same value.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if `obj` is an instance of `System.Diagnostics.ActivitySpanId` and has the same hex value as the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code of the SpanId.</summary>
  /// <returns>The hash code of the SpanId.</returns>
  public int GetHashCode();

  /// <summary>Returns a 16-character hexadecimal string that represents this span ID.</summary>
  /// <returns>The 16-character hexadecimal string representation of this span ID.</returns>
  public string ToHexString();

  /// <summary>Returns a 16-character hexadecimal string that represents this span ID.</summary>
  /// <returns>The 16-character hexadecimal string representation of this span ID.</returns>
  public string ToString();
}
