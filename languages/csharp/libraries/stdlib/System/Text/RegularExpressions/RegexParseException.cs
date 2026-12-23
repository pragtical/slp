using System.Text.RegularExpressions;

/// <summary>An exception as a result of a parse error in a regular expression, with detailed information in the `System.Text.RegularExpressions.RegexParseException.Error` and `System.Text.RegularExpressions.RegexParseException.Offset` properties.</summary>
public class RegexParseException : ArgumentException {

  /// <summary>Gets the error that happened during parsing.</summary>
  public RegexParseError Error { get; }

  /// <summary>Gets the zero-based character offset in the regular expression pattern where the parse error occurs.</summary>
  public int Offset { get; }

  /// <summary>Sets the `info` object with the parameter name and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
