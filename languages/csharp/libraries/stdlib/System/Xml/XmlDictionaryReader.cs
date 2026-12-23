using System.Xml;

/// <summary>An `abstract` class that the Windows Communication Foundation (WCF) derives from `System.Xml.XmlReader` to do serialization and deserialization.</summary>
public class XmlDictionaryReader : XmlReader {

  /// <summary>This property always returns `false`. Its derived classes can override to return `true` if they support canonicalization.</summary>
  /// <returns>Returns `false`.</returns>
  public bool CanCanonicalize { get; }

  /// <summary>Gets the quota values that apply to the current instance of this class.</summary>
  /// <returns>The `System.Xml.XmlDictionaryReaderQuotas` that applies to the current instance of this class.</returns>
  public XmlDictionaryReaderQuotas Quotas { get; }

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `offset` is less than zero or greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero or greater than the buffer length minus the offset.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(byte[] buffer, int offset, int count, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="session">The `System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero or greater than the buffer length minus the offset. -or- `offset` is less than zero or greater than the buffer length.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(byte[] buffer, int offset, int count, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="session">The `System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <param name="onClose">Delegate to be called when the reader is closed.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero or greater than the buffer length minus the offset. -or- `offset` is less than zero or greater than the buffer length.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(byte[] buffer, int offset, int count, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero or greater than the buffer length minus the offset. -or- `offset` is less than zero or greater than the buffer length.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(byte[] buffer, int offset, int count, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(byte[] buffer, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `quotas` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(Stream stream, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <param name="session">`System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(Stream stream, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">`System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="session">`System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <param name="onClose">Delegate to be called when the reader is closed.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(Stream stream, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that can read .NET Binary XML Format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="quotas">The quotas that apply to this operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateBinaryReader(Stream stream, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` from an existing `System.Xml.XmlReader`.</summary>
  /// <param name="reader">An instance of `System.Xml.XmlReader`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateDictionaryReader(XmlReader reader);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encoding">The possible character encoding of the input.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <exception cref="T:System.ArgumentNullException">`encoding` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(byte[] buffer, int offset, int count, Encoding encoding, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encodings">The possible character encodings of the input.</param>
  /// <param name="contentType">The Content-Type MIME type of the message.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(byte[] buffer, int offset, int count, Encoding[] encodings, string contentType, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encodings">The possible character encodings of the input.</param>
  /// <param name="contentType">The Content-Type MIME type of the message.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply to the reader.</param>
  /// <param name="maxBufferSize">The maximum allowed size of the buffer.</param>
  /// <param name="onClose">The delegate to be called when the reader is closed.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(byte[] buffer, int offset, int count, Encoding[] encodings, string contentType, XmlDictionaryReaderQuotas quotas, int maxBufferSize, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encodings">The possible character encodings of the input.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(byte[] buffer, int offset, int count, Encoding[] encodings, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="encoding">The possible character encoding of the stream.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <exception cref="T:System.ArgumentNullException">`encoding` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(Stream stream, Encoding encoding, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="encodings">The possible character encodings of the stream.</param>
  /// <param name="contentType">The Content-Type MIME type of the message.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(Stream stream, Encoding[] encodings, string contentType, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="encodings">The possible character encodings of the stream.</param>
  /// <param name="contentType">The Content-Type MIME type of the message.</param>
  /// <param name="quotas">The MIME type of the message.</param>
  /// <param name="maxBufferSize">The `System.Xml.XmlDictionaryReaderQuotas` to apply to the reader.</param>
  /// <param name="onClose">The delegate to be called when the reader is closed.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(Stream stream, Encoding[] encodings, string contentType, XmlDictionaryReaderQuotas quotas, int maxBufferSize, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader` that reads XML in the MTOM format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="encodings">The possible character encodings of the stream.</param>
  /// <param name="quotas">The quotas to apply to this reader.</param>
  /// <exception cref="T:System.ArgumentNullException">`encodings` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateMtomReader(Stream stream, Encoding[] encodings, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encoding">The `System.Text.Encoding` object that specifies the encoding properties to apply.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="onClose">The delegate to be called when the reader is closed.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateTextReader(byte[] buffer, int offset, int count, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="quotas">The quotas applied to the reader.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateTextReader(byte[] buffer, int offset, int count, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="quotas">The quotas applied to the reader.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateTextReader(byte[] buffer, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="encoding">The `System.Text.Encoding` object that specifies the encoding properties to apply.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="onClose">The delegate to be called when the reader is closed.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateTextReader(Stream stream, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="quotas">The quotas applied to the reader.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryReader`.</returns>
  public static XmlDictionaryReader CreateTextReader(Stream stream, XmlDictionaryReaderQuotas quotas);

  /// <summary>This method is not yet implemented.</summary>
  /// <exception cref="T:System.NotSupportedException">Always.</exception>
  public void EndCanonicalization();

  /// <summary>When overridden in a derived class, gets the value of an attribute.</summary>
  /// <param name="localName">An `System.Xml.XmlDictionaryString` that represents the local name of the attribute.</param>
  /// <param name="namespaceUri">An `System.Xml.XmlDictionaryString` that represents the namespace of the attribute.</param>
  /// <returns>The value of the attribute.</returns>
  public string GetAttribute(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Gets non-atomized names.</summary>
  /// <param name="localName">The local name.</param>
  /// <param name="namespaceUri">The namespace for the local `localName`.</param>
  public void GetNonAtomizedNames(out string localName, out string namespaceUri);

  /// <summary>Gets the index of the local name of the current node within an array of names.</summary>
  /// <param name="localNames">The string array of local names to be searched.</param>
  /// <param name="namespaceUri">The namespace of current node.</param>
  /// <exception cref="T:System.ArgumentNullException">`localNames` or any of the names in the array is `null`. -or- `namespaceUri` is `null`.</exception>
  /// <returns>The index of the local name of the current node within an array of names.</returns>
  public int IndexOfLocalName(string[] localNames, string namespaceUri);

  /// <summary>Gets the index of the local name of the current node within an array of names.</summary>
  /// <param name="localNames">The `System.Xml.XmlDictionaryString` array of local names to be searched.</param>
  /// <param name="namespaceUri">The namespace of current node.</param>
  /// <exception cref="T:System.ArgumentNullException">`localNames` or any of the names in the array is `null`. -or- `namespaceUri` is `null`.</exception>
  /// <returns>The index of the local name of the current node within an array of names.</returns>
  public int IndexOfLocalName(XmlDictionaryString[] localNames, XmlDictionaryString namespaceUri);

  /// <summary>Checks whether the parameter, `localName`, is the local name of the current node.</summary>
  /// <param name="localName">The local name of the current node.</param>
  /// <returns>`true` if `localName` matches local name of the current node; otherwise `false`.</returns>
  public bool IsLocalName(string localName);

  /// <summary>Checks whether the parameter, `localName`, is the local name of the current node.</summary>
  /// <param name="localName">An `System.Xml.XmlDictionaryString` that represents the local name of the current node.</param>
  /// <exception cref="T:System.ArgumentNullException">`localName` is `null`.</exception>
  /// <returns>`true` if `localName` matches local name of the current node; otherwise `false`.</returns>
  public bool IsLocalName(XmlDictionaryString localName);

  /// <summary>Checks whether the parameter, `namespaceUri`, is the namespace of the current node.</summary>
  /// <param name="namespaceUri">The namespace of current node.</param>
  /// <exception cref="T:System.ArgumentNullException">`namespaceUri` is `null`.</exception>
  /// <returns>`true` if `namespaceUri` matches namespace of the current node; otherwise `false`.</returns>
  public bool IsNamespaceUri(string namespaceUri);

  /// <summary>Checks whether the parameter, `namespaceUri`, is the namespace of the current node.</summary>
  /// <param name="namespaceUri">Namespace of current node.</param>
  /// <exception cref="T:System.ArgumentNullException">`namespaceUri` is `null`.</exception>
  /// <returns>`true` if `namespaceUri` matches namespace of the current node; otherwise `false`.</returns>
  public bool IsNamespaceUri(XmlDictionaryString namespaceUri);

  /// <summary>Checks whether the reader is positioned at the start of an array. This class returns `false`, but derived classes that have the concept of arrays might return `true`.</summary>
  /// <param name="type">Type of the node, if a valid node; otherwise `null`.</param>
  /// <returns>`true` if the reader is positioned at the start of an array node; otherwise `false`.</returns>
  public bool IsStartArray(out Type type);

  /// <summary>Tests whether the first tag is a start tag or empty element tag and if the local name and namespace URI match those of the current node.</summary>
  /// <param name="localName">An `System.Xml.XmlDictionaryString` that represents the local name of the attribute.</param>
  /// <param name="namespaceUri">An `System.Xml.XmlDictionaryString` that represents the namespace of the attribute.</param>
  /// <returns>`true` if the first tag in the array is a start tag or empty element tag and matches `localName` and `namespaceUri`; otherwise `false`.</returns>
  public bool IsStartElement(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Tests whether the current content node is a start element or an empty element.</summary>
  public void MoveToStartElement();

  /// <summary>Tests whether the current content node is a start element or an empty element and if the `System.Xml.XmlReader.Name` property of the element matches the given argument.</summary>
  /// <param name="name">The `System.Xml.XmlReader.Name` property of the element.</param>
  public void MoveToStartElement(string name);

  /// <summary>Tests whether the current content node is a start element or an empty element and if the `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` properties of the element matches the given arguments.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  public void MoveToStartElement(string localName, string namespaceUri);

  /// <summary>Tests whether the current content node is a start element or an empty element and if the `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` properties of the element matches the given argument.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  public void MoveToStartElement(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads repeated occurrences of `System.Boolean` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The local name of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, bool[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.DateTime` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, DateTime[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Decimal` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, decimal[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Double` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, double[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Guid` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, Guid[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `short` integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, short[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, int[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `long` integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, long[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `float` numbers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the float numbers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of float numbers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The umber of float numbers put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, float[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.TimeSpan` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(string localName, string namespaceUri, TimeSpan[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Boolean` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, bool[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.DateTime` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, DateTime[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Decimal` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, decimal[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Double` nodes type into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, double[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Guid` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, Guid[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `short` integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, short[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, int[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `long` integers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the integers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of integers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of integers put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, long[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `float` numbers into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the float numbers are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of float numbers to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of float numbers put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, float[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.TimeSpan` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array into which the nodes are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to put in the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  /// <returns>The number of nodes put in the array.</returns>
  public int ReadArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri, TimeSpan[] array, int offset, int count);

  /// <summary>Reads repeated occurrences of `System.Boolean` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>A `System.Boolean` array of the `System.Boolean` nodes.</returns>
  public bool[] ReadBooleanArray(string localName, string namespaceUri);

  /// <summary>Reads repeated occurrences of `System.Boolean` nodes into a typed array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>A `System.Boolean` array of the `System.Boolean` nodes.</returns>
  public bool[] ReadBooleanArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Converts a node's content to a specified type.</summary>
  /// <param name="type">The `System.Type` of the value to be returned.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion. For example, this can be used when converting an `System.Xml.XmlQualifiedName` object to an `xs:string`. This value can be a null reference.</param>
  /// <returns>The concatenated text content or attribute value converted to the requested type.</returns>
  public object ReadContentAs(Type type, IXmlNamespaceResolver namespaceResolver);

  /// <summary>Reads the content and returns the Base64 decoded binary bytes.</summary>
  /// <exception cref="T:System.Xml.XmlException">The array size is greater than the MaxArrayLength quota for this reader.</exception>
  /// <returns>A byte array that contains the Base64 decoded binary bytes.</returns>
  public byte[] ReadContentAsBase64();

  /// <summary>Reads the content and returns the `BinHex` decoded binary bytes.</summary>
  /// <exception cref="T:System.Xml.XmlException">The array size is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A byte array that contains the `BinHex` decoded binary bytes.</returns>
  public byte[] ReadContentAsBinHex();

  /// <summary>Reads the content into a `char` array.</summary>
  /// <param name="chars">The array into which the characters are put.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of characters to put in the array.</param>
  /// <returns>Number of characters read.</returns>
  public int ReadContentAsChars(char[] chars, int offset, int count);

  /// <summary>Converts a node's content to `decimal`.</summary>
  /// <returns>The `decimal` representation of node's content.</returns>
  public decimal ReadContentAsDecimal();

  /// <summary>Converts a node's content to `float`.</summary>
  /// <returns>The `float` representation of node's content.</returns>
  public float ReadContentAsFloat();

  /// <summary>Converts a node's content to `guid`.</summary>
  /// <returns>The `guid` representation of node's content.</returns>
  public Guid ReadContentAsGuid();

  /// <summary>Converts a node's content to a qualified name representation.</summary>
  /// <param name="localName">The `System.Xml.XmlReader.LocalName` part of the qualified name (`out` parameter).</param>
  /// <param name="namespaceUri">The `System.Xml.XmlReader.NamespaceURI` part of the qualified name (`out` parameter).</param>
  public void ReadContentAsQualifiedName(out string localName, out string namespaceUri);

  /// <summary>Converts a node's content to a string.</summary>
  /// <returns>The node content in a string representation.</returns>
  public string ReadContentAsString();

  /// <summary>Converts a node's content to a string.</summary>
  /// <param name="strings">The array of strings to match content against.</param>
  /// <param name="index">The index of the entry in `strings` that matches the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`strings` is `null`. -or- An entry in `strings` is `null`.</exception>
  /// <returns>The node content in a string representation.</returns>
  public string ReadContentAsString(string[] strings, out int index);

  /// <summary>Converts a node's content to a string.</summary>
  /// <param name="strings">The array of `System.Xml.XmlDictionaryString` objects to match content against.</param>
  /// <param name="index">The index of the entry in `strings` that matches the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`strings` is `null`. -or- An entry in `strings` is `null`.</exception>
  /// <returns>The node content in a string representation.</returns>
  public string ReadContentAsString(XmlDictionaryString[] strings, out int index);

  /// <summary>Converts a node's content to `System.TimeSpan`.</summary>
  /// <returns>`System.TimeSpan` representation of node's content.</returns>
  public TimeSpan ReadContentAsTimeSpan();

  /// <summary>Converts a node's content to a unique identifier.</summary>
  /// <returns>The node's content represented as a unique identifier.</returns>
  public UniqueId ReadContentAsUniqueId();

  /// <summary>Converts a node's content to a `System.DateTime` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.DateTime` array.</returns>
  public DateTime[] ReadDateTimeArray(string localName, string namespaceUri);

  /// <summary>Converts a node's content to a `System.DateTime` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.DateTime` array.</returns>
  public DateTime[] ReadDateTimeArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Converts a node's content to a `System.Decimal` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.Decimal` array.</returns>
  public decimal[] ReadDecimalArray(string localName, string namespaceUri);

  /// <summary>Converts a node's content to a `System.Decimal` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.Decimal` array.</returns>
  public decimal[] ReadDecimalArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Converts a node's content to a `System.Double` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.Double` array.</returns>
  public double[] ReadDoubleArray(string localName, string namespaceUri);

  /// <summary>Converts a node's content to a `System.Double` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>The node's content represented as a `System.Double` array.</returns>
  public double[] ReadDoubleArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Converts a node's content to a array of Base64 bytes.</summary>
  /// <returns>The node's content represented as an array of Base64 bytes.</returns>
  public byte[] ReadElementContentAsBase64();

  /// <summary>Converts a node's content to an array of `BinHex` bytes.</summary>
  /// <returns>The node's content represented as an array of `BinHex` bytes.</returns>
  public byte[] ReadElementContentAsBinHex();

  /// <summary>Converts an element's content to a `System.Boolean`.</summary>
  /// <returns>The node's content represented as a `System.Boolean`.</returns>
  public bool ReadElementContentAsBoolean();

  /// <summary>Converts an element's content to a `System.DateTime`.</summary>
  /// <exception cref="T:System.ArgumentException">The element is not in valid format.</exception>
  /// <exception cref="T:System.FormatException">The element is not in valid format.</exception>
  /// <returns>The node's content represented as a `System.DateTime`.</returns>
  public DateTime ReadElementContentAsDateTime();

  /// <summary>Converts an element's content to a `System.Decimal`.</summary>
  /// <returns>The node's content represented as a `System.Decimal`.</returns>
  public decimal ReadElementContentAsDecimal();

  /// <summary>Converts an element's content to a `System.Double`.</summary>
  /// <returns>The node's content represented as a `System.Double`.</returns>
  public double ReadElementContentAsDouble();

  /// <summary>Converts an element's content to a floating point number (`System.Single`).</summary>
  /// <returns>The node's content represented as a floating point number (`System.Single`).</returns>
  public float ReadElementContentAsFloat();

  /// <summary>Converts an element's content to a `System.Guid`.</summary>
  /// <exception cref="T:System.ArgumentException">The element is not in valid format.</exception>
  /// <exception cref="T:System.FormatException">The element is not in valid format.</exception>
  /// <returns>The node's content represented as a `System.Guid`.</returns>
  public Guid ReadElementContentAsGuid();

  /// <summary>Converts an element's content to an integer (`System.Int32`).</summary>
  /// <returns>The node's content represented as an integer (`System.Int32`).</returns>
  public int ReadElementContentAsInt();

  /// <summary>Converts an element's content to a long integer (`System.Int64`).</summary>
  /// <returns>The node's content represented as a long integer (`System.Int64`).</returns>
  public long ReadElementContentAsLong();

  /// <summary>Converts an element's content to a `System.String`.</summary>
  /// <returns>The node's content represented as a `System.String`.</returns>
  public string ReadElementContentAsString();

  /// <summary>Converts an element's content to a `System.TimeSpan`.</summary>
  /// <returns>The node's content represented as a `System.TimeSpan`.</returns>
  public TimeSpan ReadElementContentAsTimeSpan();

  /// <summary>Converts an element's content to a unique identifier.</summary>
  /// <exception cref="T:System.ArgumentException">The element is not in valid format.</exception>
  /// <exception cref="T:System.FormatException">The element is not in valid format.</exception>
  /// <returns>The node's content represented as a unique identifier.</returns>
  public UniqueId ReadElementContentAsUniqueId();

  /// <summary>Checks whether the current node is an element and advances the reader to the next node.</summary>
  /// <exception cref="T:System.Xml.XmlException">`System.Xml.XmlDictionaryReader.IsStartElement(System.Xml.XmlDictionaryString,System.Xml.XmlDictionaryString)` returns `false`.</exception>
  public void ReadFullStartElement();

  /// <summary>Checks whether the current node is an element with the given `name` and advances the reader to the next node.</summary>
  /// <param name="name">The qualified name of the element.</param>
  /// <exception cref="T:System.Xml.XmlException">`System.Xml.XmlDictionaryReader.IsStartElement(System.Xml.XmlDictionaryString,System.Xml.XmlDictionaryString)` returns `false`.</exception>
  public void ReadFullStartElement(string name);

  /// <summary>Checks whether the current node is an element with the given `localName` and `namespaceUri` and advances the reader to the next node.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <exception cref="T:System.Xml.XmlException">`System.Xml.XmlDictionaryReader.IsStartElement(System.Xml.XmlDictionaryString,System.Xml.XmlDictionaryString)` returns `false`.</exception>
  public void ReadFullStartElement(string localName, string namespaceUri);

  /// <summary>Checks whether the current node is an element with the given `localName` and `namespaceUri` and advances the reader to the next node.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <exception cref="T:System.Xml.XmlException">`System.Xml.XmlDictionaryReader.IsStartElement(System.Xml.XmlDictionaryString,System.Xml.XmlDictionaryString)` returns `false`.</exception>
  public void ReadFullStartElement(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `System.Guid`.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `System.Guid`.</returns>
  public Guid[] ReadGuidArray(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `System.Guid`.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `System.Guid`.</returns>
  public Guid[] ReadGuidArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `short` integers (`System.Int16`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `short` integers (`System.Int16`).</returns>
  public short[] ReadInt16Array(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `short` integers (`System.Int16`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `short` integers (`System.Int16`).</returns>
  public short[] ReadInt16Array(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of integers (`System.Int32`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of integers (`System.Int32`).</returns>
  public int[] ReadInt32Array(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of integers (`System.Int32`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of integers (`System.Int32`).</returns>
  public int[] ReadInt32Array(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `long` integers (`System.Int64`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `long` integers (`System.Int64`).</returns>
  public long[] ReadInt64Array(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `long` integers (`System.Int64`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `long` integers (`System.Int64`).</returns>
  public long[] ReadInt64Array(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `float` numbers (`System.Single`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `float` numbers (`System.Single`).</returns>
  public float[] ReadSingleArray(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into an array of `float` numbers (`System.Single`).</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>An array of `float` numbers (`System.Single`).</returns>
  public float[] ReadSingleArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Checks whether the current node is an element with the given `localName` and `namespaceUri` and advances the reader to the next node.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  public void ReadStartElement(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Reads the contents of the current node into a string.</summary>
  /// <exception cref="T:System.InvalidOperationException">Unable to read the contents of the current node.</exception>
  /// <exception cref="T:System.Xml.XmlException">Maximum allowed string length exceeded.</exception>
  /// <returns>A string that contains the contents of the current node.</returns>
  public string ReadString();

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into a `System.TimeSpan` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>A `System.TimeSpan` array.</returns>
  public TimeSpan[] ReadTimeSpanArray(string localName, string namespaceUri);

  /// <summary>Reads the contents of a series of nodes with the given `localName` and `namespaceUri` into a `System.TimeSpan` array.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <returns>A `System.TimeSpan` array.</returns>
  public TimeSpan[] ReadTimeSpanArray(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Not implemented.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <exception cref="T:System.NotSupportedException">Always.</exception>
  /// <returns>Not implemented.</returns>
  public int ReadValueAsBase64(byte[] buffer, int offset, int count);

  /// <summary>This method is not yet implemented.</summary>
  /// <param name="stream">The stream to read from.</param>
  /// <param name="includeComments">Determines whether comments are included.</param>
  /// <param name="inclusivePrefixes">The prefixes to be included.</param>
  /// <exception cref="T:System.NotSupportedException">Always.</exception>
  public void StartCanonicalization(Stream stream, bool includeComments, string[] inclusivePrefixes);

  /// <summary>Not implemented in this class (it always returns `false`). May be overridden in derived classes.</summary>
  /// <param name="count">Returns 0, unless overridden in a derived class.</param>
  /// <returns>`false`, unless overridden in a derived class.</returns>
  public bool TryGetArrayLength(out int count);

  /// <summary>Not implemented in this class (it always returns `false`). May be overridden in derived classes.</summary>
  /// <param name="length">Returns 0, unless overridden in a derived class.</param>
  /// <returns>`false`, unless overridden in a derived class.</returns>
  public bool TryGetBase64ContentLength(out int length);

  /// <summary>Not implemented in this class (it always returns `false`). May be overridden in derived classes.</summary>
  /// <param name="localName">Returns `null`, unless overridden in a derived class. .</param>
  /// <returns>`false`, unless overridden in a derived class.</returns>
  public bool TryGetLocalNameAsDictionaryString(out XmlDictionaryString localName);

  /// <summary>Not implemented in this class (it always returns `false`). May be overridden in derived classes.</summary>
  /// <param name="namespaceUri">Returns `null`, unless overridden in a derived class.</param>
  /// <returns>`false`, unless overridden in a derived class.</returns>
  public bool TryGetNamespaceUriAsDictionaryString(out XmlDictionaryString namespaceUri);

  /// <summary>Not implemented in this class (it always returns `false`). May be overridden in derived classes.</summary>
  /// <param name="value">Returns `null`, unless overridden in a derived class.</param>
  /// <returns>`false`, unless overridden in a derived class.</returns>
  public bool TryGetValueAsDictionaryString(out XmlDictionaryString value);
}
