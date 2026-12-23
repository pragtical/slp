using System.Globalization;

/// <summary>Provides information about the version of Unicode used to compare and order strings.</summary>
public class SortVersion {

  /// <summary>Gets the full version number of the `System.Globalization.SortVersion` object.</summary>
  /// <returns>The version number of this `System.Globalization.SortVersion` object.</returns>
  public int FullVersion { get; }

  /// <summary>Gets a globally unique identifier for this `System.Globalization.SortVersion` object.</summary>
  /// <returns>A globally unique identifier for this `System.Globalization.SortVersion` object.</returns>
  public Guid SortId { get; }

  /// <summary>Creates a new instance of the `System.Globalization.SortVersion` class.</summary>
  /// <param name="fullVersion">A version number.</param>
  /// <param name="sortId">A sort ID.</param>
  public SortVersion(int fullVersion, Guid sortId);

  /// <summary>Returns a value that indicates whether this `System.Globalization.SortVersion` instance is equal to a specified `System.Globalization.SortVersion` object.</summary>
  /// <param name="other">The object to compare with this instance.</param>
  /// <returns>`true` if `other` represents the same version as this instance; otherwise, `false`.</returns>
  public bool Equals(SortVersion other);

  /// <summary>Returns a value that indicates whether this `System.Globalization.SortVersion` instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance.</param>
  /// <returns>`true` if `obj` is a `System.Globalization.SortVersion` object that represents the same version as this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
