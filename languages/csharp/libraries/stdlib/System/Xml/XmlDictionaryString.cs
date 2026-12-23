using System.Xml;

/// <summary>Represents an entry stored in a `System.Xml.XmlDictionary`.</summary>
public class XmlDictionaryString {

  /// <summary>Represents the `System.Xml.IXmlDictionary` passed to the constructor of this instance of `System.Xml.XmlDictionaryString`.</summary>
  /// <returns>The `System.Xml.IXmlDictionary` for this dictionary entry.</returns>
  public IXmlDictionary Dictionary { get; }

  /// <summary>Gets an `System.Xml.XmlDictionaryString` representing the empty string.</summary>
  /// <returns>An `System.Xml.XmlDictionaryString` representing the empty string.</returns>
  public static XmlDictionaryString Empty { get; }

  /// <summary>Gets the integer key for this instance of the class.</summary>
  /// <returns>The integer key for this instance of the class.</returns>
  public int Key { get; }

  /// <summary>Gets the string value for this instance of the class.</summary>
  /// <returns>The string value for this instance of the class.</returns>
  public string Value { get; }

  /// <summary>Creates an instance of this class.</summary>
  /// <param name="dictionary">The `System.Xml.IXmlDictionary` containing this instance.</param>
  /// <param name="value">The string that is the value of the dictionary entry.</param>
  /// <param name="key">The integer that is the key of the dictionary entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`key` is less than 0 or greater than `System.Int32.MaxValue` / 4.</exception>
  public XmlDictionaryString(IXmlDictionary dictionary, string value, int key);

  /// <summary>Displays a text representation of this object.</summary>
  /// <returns>The string value for this instance of the class.</returns>
  public string ToString();
}
