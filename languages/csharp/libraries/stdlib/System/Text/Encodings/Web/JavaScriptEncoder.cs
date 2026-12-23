using System.Text.Encodings.Web;

/// <summary>Represents a JavaScript character encoding.</summary>
public class JavaScriptEncoder : TextEncoder {

  /// <summary>Gets a built-in instance of the `System.Text.Encodings.Web.JavaScriptEncoder` class.</summary>
  /// <returns>A built-in instance of the `System.Text.Encodings.Web.JavaScriptEncoder` class.</returns>
  public static JavaScriptEncoder Default { get; }

  /// <summary>Gets a built-in JavaScript encoder instance that is less strict about what is encoded.</summary>
  /// <returns>A JavaScript encoder instance.</returns>
  public static JavaScriptEncoder UnsafeRelaxedJsonEscaping { get; }

  /// <summary>Creates a new instance of JavaScriptEncoder class with the specified settings.</summary>
  /// <param name="settings">Settings that control how the `System.Text.Encodings.Web.JavaScriptEncoder` instance encodes, primarily which characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`settings` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.JavaScriptEncoder` class.</returns>
  public static JavaScriptEncoder Create(TextEncoderSettings settings);

  /// <summary>Creates a new instance of the JavaScriptEncoder class that specifies characters the encoder is allowed to not encode.</summary>
  /// <param name="allowedRanges">The set of characters that the encoder is allowed to not encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`allowedRanges` is `null`.</exception>
  /// <returns>A new instance of the `System.Text.Encodings.Web.JavaScriptEncoder` class.</returns>
  public static JavaScriptEncoder Create(params UnicodeRange[] allowedRanges);
}
