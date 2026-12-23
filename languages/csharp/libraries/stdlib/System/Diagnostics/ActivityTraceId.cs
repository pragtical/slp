using System.Diagnostics;

/// <summary>Represents a `System.Diagnostics.Activity.TraceId` whose format is based on a W3C standard.</summary>
public struct ActivityTraceId {

  /// <summary>Copies the 16 bytes of the current `System.Diagnostics.ActivityTraceId` to a specified span.</summary>
  /// <param name="destination">The span to which the 16 bytes of the trace ID are to be copied.</param>
  public void CopyTo(Span<byte> destination);

  /// <summary>Creates a new `System.Diagnostics.ActivityTraceId` value from a read-only span of 16 bytes.</summary>
  /// <param name="idData">A read-only span of 16 bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`idData` does not contain eight bytes.</exception>
  /// <returns>The new trace ID.</returns>
  public static ActivityTraceId CreateFromBytes(ReadOnlySpan<byte> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivityTraceId` value from a read-only span of 32 hexadecimal characters.</summary>
  /// <param name="idData">A span that contains 32 hexadecimal characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`idData` does not contain 16 hexadecimal characters. -or- The characters in `idData` are not all lower-case hexadecimal characters or all zeros.</exception>
  /// <returns>The new trace ID.</returns>
  public static ActivityTraceId CreateFromString(ReadOnlySpan<char> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivityTraceId` value from a read-only span of UTF8-encoded bytes.</summary>
  /// <param name="idData">A read-only span of UTF8-encoded bytes.</param>
  /// <returns>The new trace ID.</returns>
  public static ActivityTraceId CreateFromUtf8String(ReadOnlySpan<byte> idData);

  /// <summary>Creates a new `System.Diagnostics.ActivityTraceId` based on a random number (that is very likely to be unique).</summary>
  /// <returns>The new `System.Diagnostics.ActivityTraceId`.</returns>
  public static ActivityTraceId CreateRandom();

  /// <summary>Determines whether the current instance and a specified `System.Diagnostics.ActivityTraceId` are equal.</summary>
  /// <param name="traceId">The instance to compare.</param>
  /// <returns>`true` if `traceId` has the same hex value as the current instance; otherwise, `false`.</returns>
  public bool Equals(ActivityTraceId traceId);

  /// <summary>Determines whether this instance and a specified object, which must also be an `System.Diagnostics.ActivityTraceId` instance, have the same value.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if `obj` is an instance of `System.Diagnostics.ActivityTraceId` and has the same hex value as the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code of the TraceId.</summary>
  /// <returns>The hash code of the TraceId.</returns>
  public int GetHashCode();

  /// <summary>Returns a 32-character hexadecimal string that represents this span ID.</summary>
  /// <returns>The 32-character hexadecimal string representation of this trace ID.</returns>
  public string ToHexString();

  /// <summary>Returns a 32-character hexadecimal string that represents this trace ID.</summary>
  /// <returns>The 32-character hexadecimal string representation of this trace ID.</returns>
  public string ToString();
}
