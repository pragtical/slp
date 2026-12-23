using System.Xml;

/// <summary>An `interface` that defines the contract that an Xml dictionary must implement to be used by `System.Xml.XmlDictionaryReader` and `System.Xml.XmlDictionaryWriter` implementations.</summary>
public interface IXmlDictionary {

  /// <summary>Attempts to look up an entry in the dictionary.</summary>
  /// <param name="key">Key to look up.</param>
  /// <param name="result">If `key` is defined, the `System.Xml.XmlDictionaryString` that is mapped to the key; otherwise `null`.</param>
  /// <returns>`true` if key is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(int key, out XmlDictionaryString result);

  /// <summary>Checks the dictionary for a specified string value.</summary>
  /// <param name="value">String value being checked for.</param>
  /// <param name="result">The corresponding `System.Xml.XmlDictionaryString`, if found; otherwise, `null`.</param>
  /// <returns>`true` if value is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(string value, out XmlDictionaryString result);

  /// <summary>Checks the dictionary for a specified `System.Xml.XmlDictionaryString`.</summary>
  /// <param name="value">The `System.Xml.XmlDictionaryString` being checked for.</param>
  /// <param name="result">The matching `System.Xml.XmlDictionaryString`, if found; otherwise, `null`.</param>
  /// <returns>`true` if `System.Xml.XmlDictionaryString` is in the dictionary; otherwise, `false`.</returns>
  public bool TryLookup(XmlDictionaryString value, out XmlDictionaryString result);
}
