using System.Xml;

/// <summary>Provides text manipulation methods that are used by several classes.</summary>
public class XmlCharacterData : XmlLinkedNode {

  /// <summary>Contains the data of the node.</summary>
  /// <returns>The data of the node.</returns>
  public string Data { get; set; }

  /// <summary>Gets or sets the concatenated values of the node and all the children of the node.</summary>
  /// <returns>The concatenated values of the node and all the children of the node.</returns>
  public string InnerText { get; set; }

  /// <summary>Gets the length of the data, in characters.</summary>
  /// <returns>The length, in characters, of the string in the `System.Xml.XmlCharacterData.Data` property. The length may be zero; that is, CharacterData nodes can be empty.</returns>
  public int Length { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">Node is read-only.</exception>
  /// <returns>The value of the node.</returns>
  public string Value { get; set; }

  /// <summary>Appends the specified string to the end of the character data of the node.</summary>
  /// <param name="strData">The string to insert into the existing string.</param>
  public void AppendData(string strData);

  /// <summary>Removes a range of characters from the node.</summary>
  /// <param name="offset">The position within the string to start deleting.</param>
  /// <param name="count">The number of characters to delete.</param>
  public void DeleteData(int offset, int count);

  /// <summary>Inserts the specified string at the specified character offset.</summary>
  /// <param name="offset">The position within the string to insert the supplied string data.</param>
  /// <param name="strData">The string data that is to be inserted into the existing string.</param>
  public void InsertData(int offset, string strData);

  /// <summary>Replaces the specified number of characters starting at the specified offset with the specified string.</summary>
  /// <param name="offset">The position within the string to start replacing.</param>
  /// <param name="count">The number of characters to replace.</param>
  /// <param name="strData">The new data that replaces the old string data.</param>
  public void ReplaceData(int offset, int count, string strData);

  /// <summary>Retrieves a substring of the full string from the specified range.</summary>
  /// <param name="offset">The position within the string to start retrieving. An offset of zero indicates the starting point is at the start of the data.</param>
  /// <param name="count">The number of characters to retrieve.</param>
  /// <returns>The substring corresponding to the specified range.</returns>
  public string Substring(int offset, int count);
}
