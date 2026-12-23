using System.Xml;

/// <summary>Enables optimized strings to be managed in a dynamic way.</summary>
public class XmlBinaryReaderSession {

  /// <summary>Initializes a new instance of the `System.Xml.XmlBinaryReaderSession` class.</summary>
  public XmlBinaryReaderSession();

  /// <summary>Creates an `System.Xml.XmlDictionaryString` from the input parameters and adds it to an internal collection.</summary>
  /// <param name="id">The key value.</param>
  /// <param name="value">The value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`id` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An entry with key = `id` already exists.</exception>
  /// <returns>The newly created `System.Xml.XmlDictionaryString` that is added to an internal collection.</returns>
  public XmlDictionaryString Add(int id, string value);

  /// <summary>Clears the internal collection of all contents.</summary>
  public void Clear();

  /// <summary>Checks whether the internal collection contains an entry matching a key.</summary>
  /// <param name="key">The key to search on.</param>
  /// <param name="result">When this method returns, contains a string if an entry is found; otherwise, `null`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if an entry matching the `key` was found; otherwise, `false`.</returns>
  public bool TryLookup(int key, out XmlDictionaryString result);

  /// <summary>Checks whether the internal collection contains an entry matching a value.</summary>
  /// <param name="value">The value to search for.</param>
  /// <param name="result">When this method returns, contains a string if an entry is found; otherwise, `null`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if an entry matching the `value` was found; otherwise, `false`.</returns>
  public bool TryLookup(string value, out XmlDictionaryString result);

  /// <summary>Checks whether the internal collection contains an entry matching a value.</summary>
  /// <param name="value">The value to search for.</param>
  /// <param name="result">When this method returns, contains a string if an entry is found; otherwise, `null`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if an entry matching the `value` was found; otherwise, `false`.</returns>
  public bool TryLookup(XmlDictionaryString value, out XmlDictionaryString result);
}
