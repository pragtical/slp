using System.Xml;

/// <summary>Implements a dictionary used to optimize Windows Communication Foundation (WCF)'s XML reader/writer implementations.</summary>
public class XmlDictionary {

  /// <summary>Gets a `static` empty `System.Xml.IXmlDictionary`.</summary>
  /// <returns>A `static` empty `System.Xml.IXmlDictionary`.</returns>
  public static IXmlDictionary Empty { get; }

  /// <summary>Creates an empty `System.Xml.XmlDictionary`.</summary>
  public XmlDictionary();

  /// <summary>Creates a `System.Xml.XmlDictionary` with an initial capacity.</summary>
  /// <param name="capacity">The initial size of the dictionary.</param>
  public XmlDictionary(int capacity);

  /// <summary>Adds a string to the `System.Xml.XmlDictionary`.</summary>
  /// <param name="value">String to add to the dictionary.</param>
  /// <returns>The `System.Xml.XmlDictionaryString` that was added.</returns>
  public XmlDictionaryString Add(string value);

  /// <summary>Attempts to look up an entry in the dictionary.</summary>
  /// <param name="key">Key to look up.</param>
  /// <param name="result">If `key` is defined, the `System.Xml.XmlDictionaryString` that is mapped to the key; otherwise `null`.</param>
  /// <returns>`true` if key is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(int key, out XmlDictionaryString result);

  /// <summary>Checks the dictionary for a specified string value.</summary>
  /// <param name="value">String value being checked for.</param>
  /// <param name="result">The corresponding `System.Xml.XmlDictionaryString`, if found; otherwise `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if value is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(string value, out XmlDictionaryString result);

  /// <summary>Checks the dictionary for a specified `System.Xml.XmlDictionaryString`.</summary>
  /// <param name="value">The `System.Xml.XmlDictionaryString` being checked for.</param>
  /// <param name="result">The matching `System.Xml.XmlDictionaryString`, if found; otherwise, `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if `System.Xml.XmlDictionaryString` is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(XmlDictionaryString value, out XmlDictionaryString result);
}
