using Microsoft.Extensions.Logging.Internal;

/// <summary>Formatter to convert the named format items like {NamedformatItem} to `System.String.Format(System.IFormatProvider,System.String,System.Object)` format.</summary>
public class LogValuesFormatter {

  /// <summary>Gets the original format string.</summary>
  public string OriginalFormat { get; }

  /// <summary>Gets the list of named format parameter names.</summary>
  public List<string> ValueNames { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.Internal.LogValuesFormatter` class.</summary>
  /// <param name="format">The named format string.</param>
  public LogValuesFormatter(string format);

  /// <summary>Formats the given values using the format string.</summary>
  public string Format(object[] values);

  /// <summary>Gets the key/value pair for the format item at the specified index.</summary>
  public KeyValuePair<string,object> GetValue(object[] values, int index);

  /// <summary>Gets an enumerable of key/value pairs for all format items.</summary>
  public IEnumerable<KeyValuePair<string,object>> GetValues(object[] values);
}
