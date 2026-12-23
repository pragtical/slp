using System.Text.Encodings.Web;

/// <summary>Represents an HTML character encoding.</summary>
public class HtmlEncoder : TextEncoder {

  /// <summary>Gets a built-in instance of the `System.Text.Encodings.Web.HtmlEncoder` class.</summary>
  /// <returns>A built-in instance of the `System.Text.Encodings.Web.HtmlEncoder` class.</returns>
  public static HtmlEncoder Default { get; }

  /// <summary>Creates a new instance of the HtmlEncoder class with the specified settings.</summary>
  /// <param name="settings">Settings that control how the `System.Text.Encodings.Web.HtmlEncoder` instance encodes, primarily which characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`settings` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.HtmlEncoder` class.</returns>
  public static HtmlEncoder Create(TextEncoderSettings settings);

  /// <summary>Creates a new instance of the HtmlEncoder class that specifies characters the encoder is allowed to not encode.</summary>
  /// <param name="allowedRanges">The set of characters that the encoder is allowed to not encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`allowedRanges` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.HtmlEncoder` class.</returns>
  public static HtmlEncoder Create(params UnicodeRange[] allowedRanges);
}
