using Microsoft.Extensions.Logging.Internal;

/// <summary>LogValues to enable formatting options supported by `System.String.Format(System.IFormatProvider,System.String,System.Object)`. This also enables using {NamedFormatItem} in the format string.</summary>
public class FormattedLogValues {

  /// <summary>Access the `int` property `FormattedLogValues.Count`.</summary>
  public int Count { get; }

  /// <summary>Access the `KeyValuePair&lt;string,object&gt;` property `FormattedLogValues.Item`.</summary>
  public KeyValuePair<string,object> Item { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.Internal.FormattedLogValues` class.</summary>
  /// <param name="format">The format string.</param>
  /// <param name="values">The values.</param>
  public FormattedLogValues(string format, params object[] values);

  /// <summary>Call `GetEnumerator()` to obtain a `IEnumerator&lt;KeyValuePair&lt;string,object&gt;&gt;` value.</summary>
  public IEnumerator<KeyValuePair<string,object>> GetEnumerator();

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
