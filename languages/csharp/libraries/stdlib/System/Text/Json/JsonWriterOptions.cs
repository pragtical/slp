using System.Text.Json;

/// <summary>Allows the user to define custom behavior when writing JSON using the `System.Text.Json.Utf8JsonWriter`.</summary>
public struct JsonWriterOptions {

  /// <summary>Gets or sets the encoder to use when escaping strings, or `null` to use the default encoder.</summary>
  /// <returns>The JavaScript character encoder used to override the escaping behavior.</returns>
  public JavaScriptEncoder Encoder { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Text.Json.Utf8JsonWriter` should format the JSON output, which includes indenting nested JSON tokens, adding new lines, and adding white space between property names and values.</summary>
  /// <returns>`true` if the JSON output is formatted; `false` if the JSON is written without any extra white space. The default is `false`.</returns>
  public bool Indented { get; set; }

  /// <summary>Defines the indentation character used by `System.Text.Json.Utf8JsonWriter` when `System.Text.Json.JsonWriterOptions.Indented` is enabled. Defaults to the space character.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid character.</exception>
  public char IndentCharacter { get; set; }

  /// <summary>Defines the indentation size used by `System.Text.Json.Utf8JsonWriter` when `System.Text.Json.JsonWriterOptions.Indented` is enabled. Defaults to two.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is out of the allowed range.</exception>
  public int IndentSize { get; set; }

  /// <summary>Gets or sets the new line string to use when `System.Text.Json.JsonWriterOptions.Indented` is `true`. The default is the value of `System.Environment.NewLine`.</summary>
  /// <exception cref="T:System.ArgumentNullException">The new line string is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The new line string is not `\n` or `\r\n`.</exception>
  public string NewLine { get; set; }

  /// <summary>Gets or sets the maximum depth allowed when writing JSON, with the default (that is, 0) indicating a maximum depth of 1000.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The max depth is set to a negative value.</exception>
  public int MaxDepth { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Text.Json.Utf8JsonWriter` should skip structural validation and allow the user to write invalid JSON.</summary>
  /// <returns>`true` if structural validation is skipped and invalid JSON is allowed; `false` if an `System.InvalidOperationException` is thrown on any attempt to write invalid JSON.</returns>
  public bool SkipValidation { get; set; }
}
