using System.Text;

/// <summary>Provides basic information about an encoding.</summary>
public class EncodingInfo {

  /// <summary>Gets the code page identifier of the encoding.</summary>
  /// <returns>The code page identifier of the encoding.</returns>
  public int CodePage { get; }

  /// <summary>Gets the human-readable description of the encoding.</summary>
  /// <returns>The human-readable description of the encoding.</returns>
  public string DisplayName { get; }

  /// <summary>Gets the name registered with the Internet Assigned Numbers Authority (IANA) for the encoding.</summary>
  /// <returns>The IANA name for the encoding.</returns>
  public string Name { get; }

  /// <summary>Constructs an `System.Text.EncodingInfo` object.</summary>
  /// <param name="provider">The provider that created this `System.Text.EncodingInfo` object.</param>
  /// <param name="codePage">The encoding codepage.</param>
  /// <param name="name">The encoding name.</param>
  /// <param name="displayName">The encoding display name.</param>
  public EncodingInfo(EncodingProvider provider, int codePage, string name, string displayName);

  /// <summary>Gets a value indicating whether the specified object is equal to the current `System.Text.EncodingInfo` object.</summary>
  /// <param name="value">An object to compare to the current `System.Text.EncodingInfo` object.</param>
  /// <returns>`true` if `value` is a `System.Text.EncodingInfo` object and is equal to the current `System.Text.EncodingInfo` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a `System.Text.Encoding` object that corresponds to the current `System.Text.EncodingInfo` object.</summary>
  /// <returns>A `System.Text.Encoding` object that corresponds to the current `System.Text.EncodingInfo` object.</returns>
  public Encoding GetEncoding();

  /// <summary>Returns the hash code for the current `System.Text.EncodingInfo` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
