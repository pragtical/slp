using System.Xml;

/// <summary>Enables using a dynamic dictionary to compress common strings that appear in a message and maintain state.</summary>
public class XmlBinaryWriterSession {

  /// <summary>Creates an instance of this class.</summary>
  public XmlBinaryWriterSession();

  /// <summary>Clears out the internal collections.</summary>
  public void Reset();

  /// <summary>Tries to add an `System.Xml.XmlDictionaryString` to the internal collection.</summary>
  /// <param name="value">The `System.Xml.XmlDictionaryString` to add.</param>
  /// <param name="key">The key of the `System.Xml.XmlDictionaryString` that was successfully added.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An entry with key = `key` already exists.</exception>
  /// <returns>`true` if the string could be added; otherwise, `false`.</returns>
  public bool TryAdd(XmlDictionaryString value, out int key);
}
