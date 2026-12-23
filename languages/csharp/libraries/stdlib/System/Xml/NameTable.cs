using System.Xml;

/// <summary>Implements a single-threaded `System.Xml.XmlNameTable`.</summary>
public class NameTable : XmlNameTable {

  /// <summary>Initializes a new instance of the `NameTable` class.</summary>
  public NameTable();

  /// <summary>Atomizes the specified string and adds it to the `NameTable`.</summary>
  /// <param name="key">The character array containing the string to add.</param>
  /// <param name="start">The zero-based index into the array specifying the first character of the string.</param>
  /// <param name="len">The number of characters in the string.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">0 &gt; `start` -or- `start` &gt;= `key`.Length -or- `len` &gt;= `key`.Length The above conditions do not cause an exception to be thrown if `len` =0.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`len` &lt; 0.</exception>
  /// <returns>The atomized string or the existing string if one already exists in the `NameTable`. If `len` is zero, String.Empty is returned.</returns>
  public string Add(char[] key, int start, int len);

  /// <summary>Atomizes the specified string and adds it to the `NameTable`.</summary>
  /// <param name="key">The string to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The atomized string or the existing string if it already exists in the `NameTable`.</returns>
  public string Add(string key);

  /// <summary>Gets the atomized string containing the same characters as the specified range of characters in the given array.</summary>
  /// <param name="key">The character array containing the name to find.</param>
  /// <param name="start">The zero-based index into the array specifying the first character of the name.</param>
  /// <param name="len">The number of characters in the name.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">0 &gt; `start` -or- `start` &gt;= `key`.Length -or- `len` &gt;= `key`.Length The above conditions do not cause an exception to be thrown if `len` =0.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`len` &lt; 0.</exception>
  /// <returns>The atomized string or `null` if the string has not already been atomized. If `len` is zero, String.Empty is returned.</returns>
  public string Get(char[] key, int start, int len);

  /// <summary>Gets the atomized string with the specified value.</summary>
  /// <param name="value">The name to find.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>The atomized string object or `null` if the string has not already been atomized.</returns>
  public string Get(string value);
}
