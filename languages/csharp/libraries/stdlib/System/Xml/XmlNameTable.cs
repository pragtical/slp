using System.Xml;

/// <summary>Table of atomized string objects.</summary>
public class XmlNameTable {

  /// <summary>When overridden in a derived class, atomizes the specified string and adds it to the `XmlNameTable`.</summary>
  /// <param name="array">The character array containing the name to add.</param>
  /// <param name="offset">Zero-based index into the array specifying the first character of the name.</param>
  /// <param name="length">The number of characters in the name.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">0 &gt; `offset` -or- `offset` &gt;= `array`.Length -or- `length` &gt; `array`.Length The above conditions do not cause an exception to be thrown if `length` =0.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` &lt; 0.</exception>
  /// <returns>The new atomized string or the existing one if it already exists. If length is zero, String.Empty is returned.</returns>
  public string Add(char[] array, int offset, int length);

  /// <summary>When overridden in a derived class, atomizes the specified string and adds it to the `XmlNameTable`.</summary>
  /// <param name="array">The name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <returns>The new atomized string or the existing one if it already exists.</returns>
  public string Add(string array);

  /// <summary>When overridden in a derived class, gets the atomized string containing the same characters as the specified range of characters in the given array.</summary>
  /// <param name="array">The character array containing the name to look up.</param>
  /// <param name="offset">The zero-based index into the array specifying the first character of the name.</param>
  /// <param name="length">The number of characters in the name.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">0 &gt; `offset` -or- `offset` &gt;= `array`.Length -or- `length` &gt; `array`.Length The above conditions do not cause an exception to be thrown if `length` =0.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` &lt; 0.</exception>
  /// <returns>The atomized string or `null` if the string has not already been atomized. If `length` is zero, String.Empty is returned.</returns>
  public string Get(char[] array, int offset, int length);

  /// <summary>When overridden in a derived class, gets the atomized string containing the same value as the specified string.</summary>
  /// <param name="array">The name to look up.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <returns>The atomized string or `null` if the string has not already been atomized.</returns>
  public string Get(string array);
}
