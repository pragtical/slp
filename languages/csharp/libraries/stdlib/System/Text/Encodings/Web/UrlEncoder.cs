using System.Text.Encodings.Web;

/// <summary>Represents a URL character encoding.</summary>
public class UrlEncoder : TextEncoder {

  /// <summary>Gets a built-in instance of the `System.Text.Encodings.Web.UrlEncoder` class.</summary>
  /// <returns>A built-in instance of the `System.Text.Encodings.Web.UrlEncoder` class.</returns>
  public static UrlEncoder Default { get; }

  /// <summary>Creates a new instance of UrlEncoder class with the specified settings.</summary>
  /// <param name="settings">Settings that control how the `System.Text.Encodings.Web.UrlEncoder` instance encodes, primarily which characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`settings` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.UrlEncoder` class.</returns>
  public static UrlEncoder Create(TextEncoderSettings settings);

  /// <summary>Creates a new instance of the UrlEncoder class that specifies characters the encoder is allowed to not encode.</summary>
  /// <param name="allowedRanges">The set of characters that the encoder is allowed to not encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`allowedRanges` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.UrlEncoder` class.</returns>
  public static UrlEncoder Create(params UnicodeRange[] allowedRanges);
}
