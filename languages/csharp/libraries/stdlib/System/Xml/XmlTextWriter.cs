using System.Xml;

/// <summary>Represents a writer that provides a fast, non-cached, forward-only way of generating streams or files containing XML data that conforms to the W3C Extensible Markup Language (XML) 1.0 and the Namespaces in XML recommendations. We recommend that you use the `System.Xml.XmlWriter` class instead.</summary>
public class XmlTextWriter : XmlWriter {

  /// <summary>Gets the underlying stream object.</summary>
  /// <returns>The stream to which the `XmlTextWriter` is writing or `null` if the `XmlTextWriter` was constructed using a `System.IO.TextWriter` that does not inherit from the `System.IO.StreamWriter` class.</returns>
  public Stream BaseStream { get; }

  /// <summary>Indicates how the output is formatted.</summary>
  /// <returns>One of the `System.Xml.Formatting` values. The default is `Formatting.None` (no special formatting).</returns>
  public Formatting Formatting { get; set; }

  /// <summary>Gets or sets how many IndentChars to write for each level in the hierarchy when `System.Xml.XmlTextWriter.Formatting` is set to `Formatting.Indented`.</summary>
  /// <exception cref="T:System.ArgumentException">Setting this property to a negative value.</exception>
  /// <returns>Number of `IndentChars` for each level. The default is 2.</returns>
  public int Indentation { get; set; }

  /// <summary>Gets or sets which character to use for indenting when `System.Xml.XmlTextWriter.Formatting` is set to `Formatting.Indented`.</summary>
  /// <returns>The character to use for indenting. The default is space.</returns>
  public char IndentChar { get; set; }

  /// <summary>Gets or sets a value indicating whether to do namespace support.</summary>
  /// <exception cref="T:System.InvalidOperationException">You can only change this property when in the `WriteState.Start` state.</exception>
  /// <returns>`true` to support namespaces; otherwise, `false`. The default is `true`.</returns>
  public bool Namespaces { get; set; }

  /// <summary>Gets or sets which character to use to quote attribute values.</summary>
  /// <exception cref="T:System.ArgumentException">Setting this property to something other than either a single or double quote.</exception>
  /// <returns>The character to use to quote attribute values. This must be a single quote (&amp;#39;) or a double quote (&amp;#34;). The default is a double quote.</returns>
  public char QuoteChar { get; set; }

  /// <summary>Gets the state of the writer.</summary>
  /// <returns>One of the `System.Xml.WriteState` values.</returns>
  public WriteState WriteState { get; }

  /// <summary>Gets the current `xml:lang` scope.</summary>
  /// <returns>The current `xml:lang` or `null` if there is no `xml:lang` in the current scope.</returns>
  public string XmlLang { get; }

  /// <summary>Gets an `System.Xml.XmlSpace` representing the current `xml:space` scope.</summary>
  /// <returns>An `XmlSpace` representing the current `xml:space` scope. ``` Value`` Meaning```` None`` This is the default if no `xml:space` scope exists.```` Default`` The current scope is `xml:space`="default".```` Preserve`` The current scope is `xml:space`="preserve".```</returns>
  public XmlSpace XmlSpace { get; }

  /// <summary>Creates an instance of the `XmlTextWriter` class using the specified stream and encoding.</summary>
  /// <param name="w">The stream to which you want to write.</param>
  /// <param name="encoding">The encoding to generate. If encoding is `null` it writes out the stream as UTF-8 and omits the encoding attribute from the `ProcessingInstruction`.</param>
  /// <exception cref="T:System.ArgumentException">The encoding is not supported or the stream cannot be written to.</exception>
  /// <exception cref="T:System.ArgumentNullException">`w` is `null`.</exception>
  public XmlTextWriter(Stream w, Encoding encoding);

  /// <summary>Creates an instance of the `XmlTextWriter` class using the specified `System.IO.TextWriter`.</summary>
  /// <param name="w">The `TextWriter` to write to. It is assumed that the `TextWriter` is already set to the correct encoding.</param>
  public XmlTextWriter(TextWriter w);

  /// <summary>Creates an instance of the `System.Xml.XmlTextWriter` class using the specified file.</summary>
  /// <param name="filename">The filename to write to. If the file exists, it truncates it and overwrites it with the new content.</param>
  /// <param name="encoding">The encoding to generate. If encoding is `null` it writes the file out as UTF-8, and omits the encoding attribute from the `ProcessingInstruction`.</param>
  /// <exception cref="T:System.ArgumentException">The encoding is not supported; the filename is empty, contains only white space, or contains one or more invalid characters.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access is denied.</exception>
  /// <exception cref="T:System.ArgumentNullException">The filename is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory to write to is not found.</exception>
  /// <exception cref="T:System.IO.IOException">The filename includes an incorrect or invalid syntax for file name, directory name, or volume label syntax.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public XmlTextWriter(string filename, Encoding encoding);

  /// <summary>Closes this stream and the underlying stream.</summary>
  public void Close();

  /// <summary>Flushes whatever is in the buffer to the underlying streams and also flushes the underlying stream.</summary>
  public void Flush();

  /// <summary>Returns the closest prefix defined in the current namespace scope for the namespace URI.</summary>
  /// <param name="ns">Namespace URI whose prefix you want to find.</param>
  /// <exception cref="T:System.ArgumentException">`ns` is either `null` or `String.Empty`.</exception>
  /// <returns>The matching prefix. Or `null` if no matching namespace URI is found in the current scope.</returns>
  public string LookupPrefix(string ns);

  /// <summary>Encodes the specified binary bytes as base64 and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position within the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is `Closed`.</exception>
  public void WriteBase64(byte[] buffer, int index, int count);

  /// <summary>Encodes the specified binary bytes as binhex and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is Closed.</exception>
  public void WriteBinHex(byte[] buffer, int index, int count);

  /// <summary>Writes out a &lt;![CDATA[...]]&gt; block containing the specified text.</summary>
  /// <param name="text">Text to place inside the CDATA block.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is `Closed`.</exception>
  public void WriteCData(string text);

  /// <summary>Forces the generation of a character entity for the specified Unicode character value.</summary>
  /// <param name="ch">Unicode character for which to generate a character entity.</param>
  /// <exception cref="T:System.ArgumentException">The character is in the surrogate pair character range, `0xd800` - `0xdfff`; or the text would result in a non-well formed XML document.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is `Closed`.</exception>
  public void WriteCharEntity(char ch);

  /// <summary>Writes text one buffer at a time.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position in the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`; the call results in surrogate pair characters being split or an invalid surrogate pair being written.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is Closed.</exception>
  public void WriteChars(char[] buffer, int index, int count);

  /// <summary>Writes out a comment &lt;!--...--&gt; containing the specified text.</summary>
  /// <param name="text">Text to place inside the comment.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlTextWriter.WriteState` is `Closed`.</exception>
  public void WriteComment(string text);

  /// <summary>Writes the DOCTYPE declaration with the specified name and optional attributes.</summary>
  /// <param name="name">The name of the DOCTYPE. This must be non-empty.</param>
  /// <param name="pubid">If non-null it also writes PUBLIC "pubid" "sysid" where `pubid` and `sysid` are replaced with the value of the given arguments.</param>
  /// <param name="sysid">If `pubid` is null and `sysid` is non-null it writes SYSTEM "sysid" where `sysid` is replaced with the value of this argument.</param>
  /// <param name="subset">If non-null it writes [subset] where subset is replaced with the value of this argument.</param>
  /// <exception cref="T:System.InvalidOperationException">This method was called outside the prolog (after the root element).</exception>
  /// <exception cref="T:System.ArgumentException">`name` is `null` or `String.Empty` -or- the value for `name` would result in invalid XML.</exception>
  public void WriteDocType(string name, string pubid, string sysid, string subset);

  /// <summary>Closes the previous `System.Xml.XmlTextWriter.WriteStartAttribute(System.String,System.String,System.String)` call.</summary>
  public void WriteEndAttribute();

  /// <summary>Closes any open elements or attributes and puts the writer back in the Start state.</summary>
  /// <exception cref="T:System.ArgumentException">The XML document is invalid.</exception>
  public void WriteEndDocument();

  /// <summary>Closes one element and pops the corresponding namespace scope.</summary>
  public void WriteEndElement();

  /// <summary>Writes out an entity reference as `&amp;name;`.</summary>
  /// <param name="name">Name of the entity reference.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document or `name` is either `null` or `String.Empty`.</exception>
  public void WriteEntityRef(string name);

  /// <summary>Closes one element and pops the corresponding namespace scope.</summary>
  public void WriteFullEndElement();

  /// <summary>Writes out the specified name, ensuring it is a valid name according to the W3C XML 1.0 recommendation.</summary>
  /// <param name="name">Name to write.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid XML name; or `name` is either `null` or `String.Empty`.</exception>
  public void WriteName(string name);

  /// <summary>Writes out the specified name, ensuring it is a valid `NmToken` according to the W3C XML 1.0 recommendation.</summary>
  /// <param name="name">Name to write.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid `NmToken`; or `name` is either `null` or `String.Empty`.</exception>
  public void WriteNmToken(string name);

  /// <summary>Writes out a processing instruction with a space between the name and text as follows: &lt;?name text?&gt;.</summary>
  /// <param name="name">Name of the processing instruction.</param>
  /// <param name="text">Text to include in the processing instruction.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document. `name` is either `null` or `String.Empty`. This method is being used to create an XML declaration after `System.Xml.XmlTextWriter.WriteStartDocument` has already been called.</exception>
  public void WriteProcessingInstruction(string name, string text);

  /// <summary>Writes out the namespace-qualified name. This method looks up the prefix that is in scope for the given namespace.</summary>
  /// <param name="localName">The local name to write.</param>
  /// <param name="ns">The namespace URI to associate with the name.</param>
  /// <exception cref="T:System.ArgumentException">`localName` is either `null` or `String.Empty`. `localName` is not a valid name according to the W3C Namespaces spec.</exception>
  public void WriteQualifiedName(string localName, string ns);

  /// <summary>Writes raw markup manually from a character buffer.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position within the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`.</exception>
  public void WriteRaw(char[] buffer, int index, int count);

  /// <summary>Writes raw markup manually from a string.</summary>
  /// <param name="data">String containing the text to write.</param>
  public void WriteRaw(string data);

  /// <summary>Writes the start of an attribute.</summary>
  /// <param name="prefix">`Namespace` prefix of the attribute.</param>
  /// <param name="localName">`LocalName` of the attribute.</param>
  /// <param name="ns">`NamespaceURI` of the attribute.</param>
  /// <exception cref="T:System.ArgumentException">`localName` is either `null` or `String.Empty`.</exception>
  public void WriteStartAttribute(string prefix, string localName, string ns);

  /// <summary>Writes the XML declaration with the version "1.0".</summary>
  /// <exception cref="T:System.InvalidOperationException">This is not the first write method called after the constructor.</exception>
  public void WriteStartDocument();

  /// <summary>Writes the XML declaration with the version "1.0" and the standalone attribute.</summary>
  /// <param name="standalone">If `true`, it writes "standalone=yes"; if `false`, it writes "standalone=no".</param>
  /// <exception cref="T:System.InvalidOperationException">This is not the first write method called after the constructor.</exception>
  public void WriteStartDocument(bool standalone);

  /// <summary>Writes the specified start tag and associates it with the given namespace and prefix.</summary>
  /// <param name="prefix">The namespace prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI to associate with the element. If this namespace is already in scope and has an associated prefix then the writer automatically writes that prefix also.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed.</exception>
  public void WriteStartElement(string prefix, string localName, string ns);

  /// <summary>Writes the given text content.</summary>
  /// <param name="text">Text to write.</param>
  /// <exception cref="T:System.ArgumentException">The text string contains an invalid surrogate pair.</exception>
  public void WriteString(string text);

  /// <summary>Generates and writes the surrogate character entity for the surrogate character pair.</summary>
  /// <param name="lowChar">The low surrogate. This must be a value between `0xDC00` and `0xDFFF`.</param>
  /// <param name="highChar">The high surrogate. This must be a value between `0xD800` and `0xDBFF`.</param>
  /// <exception cref="T:System.Exception">An invalid surrogate character pair was passed.</exception>
  public void WriteSurrogateCharEntity(char lowChar, char highChar);

  /// <summary>Writes out the given white space.</summary>
  /// <param name="ws">The string of white space characters.</param>
  /// <exception cref="T:System.ArgumentException">The string contains non-white space characters.</exception>
  public void WriteWhitespace(string ws);
}
