using System.Xml;

/// <summary>Represents an abstract class that Windows Communication Foundation (WCF) derives from `System.Xml.XmlWriter` to do serialization and deserialization.</summary>
public class XmlDictionaryWriter : XmlWriter {

  /// <summary>This property always returns `false`. Its derived classes can override to return `true` if they support canonicalization.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool CanCanonicalize { get; }

  /// <summary>Call `Close()`.</summary>
  public void Close();

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes WCF binary XML format.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateBinaryWriter(Stream stream);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes WCF binary XML format.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use as the shared dictionary.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateBinaryWriter(Stream stream, IXmlDictionary dictionary);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes WCF binary XML format.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use as the shared dictionary.</param>
  /// <param name="session">The `System.Xml.XmlBinaryWriterSession` to use.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateBinaryWriter(Stream stream, IXmlDictionary dictionary, XmlBinaryWriterSession session);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes WCF binary XML format.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use as the shared dictionary.</param>
  /// <param name="session">The `System.Xml.XmlBinaryWriterSession` to use.</param>
  /// <param name="ownsStream">`true` to indicate that the stream is closed by the writer when done; otherwise `false`.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateBinaryWriter(Stream stream, IXmlDictionary dictionary, XmlBinaryWriterSession session, bool ownsStream);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` from an existing `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An instance of `System.Xml.XmlWriter`.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateDictionaryWriter(XmlWriter writer);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes XML in the MTOM format.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding of the stream.</param>
  /// <param name="maxSizeInBytes">The maximum number of bytes that are buffered in the writer.</param>
  /// <param name="startInfo">An attribute in the ContentType SOAP header.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateMtomWriter(Stream stream, Encoding encoding, int maxSizeInBytes, string startInfo);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes XML in the MTOM format.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding of the stream.</param>
  /// <param name="maxSizeInBytes">The maximum number of bytes that are buffered in the writer.</param>
  /// <param name="startInfo">The content-type of the MIME part that contains the Infoset.</param>
  /// <param name="boundary">The MIME boundary in the message.</param>
  /// <param name="startUri">The content-id URI of the MIME part that contains the Infoset.</param>
  /// <param name="writeMessageHeaders">`true` to write message headers.</param>
  /// <param name="ownsStream">`true` to indicate that the stream is closed by the writer when done; otherwise `false`.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateMtomWriter(Stream stream, Encoding encoding, int maxSizeInBytes, string startInfo, string boundary, string startUri, bool writeMessageHeaders, bool ownsStream);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes text XML.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateTextWriter(Stream stream);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes text XML.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding of the output.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateTextWriter(Stream stream, Encoding encoding);

  /// <summary>Creates an instance of `System.Xml.XmlDictionaryWriter` that writes text XML.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding of the stream.</param>
  /// <param name="ownsStream">`true` to indicate that the stream is closed by the writer when done; otherwise `false`.</param>
  /// <returns>An instance of `System.Xml.XmlDictionaryWriter`.</returns>
  public static XmlDictionaryWriter CreateTextWriter(Stream stream, Encoding encoding, bool ownsStream);

  /// <summary>When implemented by a derived class, it stops the canonicalization started by the matching `System.Xml.XmlDictionaryWriter.StartCanonicalization(System.IO.Stream,System.Boolean,System.String[])` call.</summary>
  /// <exception cref="T:System.NotSupportedException">Method is not implemented yet.</exception>
  public void EndCanonicalization();

  /// <summary>When implemented by a derived class, it starts the canonicalization.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="includeComments">`true` to include comments; otherwise, `false`.</param>
  /// <param name="inclusivePrefixes">The prefixes to be included.</param>
  /// <exception cref="T:System.NotSupportedException">Method is not implemented yet.</exception>
  public void StartCanonicalization(Stream stream, bool includeComments, string[] inclusivePrefixes);

  /// <summary>Writes nodes from a `System.Boolean` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the data.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of values to write from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, bool[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.DateTime` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, DateTime[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Decimal` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, decimal[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Double` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, double[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Guid` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, Guid[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int16` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, short[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int32` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, int[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int64` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, long[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Single` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, float[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.TimeSpan` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, string localName, string namespaceUri, TimeSpan[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Boolean` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, bool[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.DateTime` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, DateTime[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Decimal` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, decimal[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Double` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, double[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Guid` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, Guid[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int16` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, short[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int32` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, int[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Int64` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, long[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.Single` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, float[] array, int offset, int count);

  /// <summary>Writes nodes from a `System.TimeSpan` array.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="array">The array that contains the nodes.</param>
  /// <param name="offset">The starting index in the array.</param>
  /// <param name="count">The number of nodes to get from the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is &lt; 0 or &gt; `array` length. -or- `count` is &lt; 0 or &gt; `array` length minus `offset`.</exception>
  public void WriteArray(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, TimeSpan[] array, int offset, int count);

  /// <summary>Writes an attribute qualified name and value.</summary>
  /// <param name="prefix">The prefix of the attribute.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute.</param>
  /// <param name="value">The attribute.</param>
  public void WriteAttributeString(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, string value);

  /// <summary>Writes an attribute qualified name and value.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute.</param>
  /// <param name="value">The attribute.</param>
  public void WriteAttributeString(XmlDictionaryString localName, XmlDictionaryString namespaceUri, string value);

  /// <summary>Asynchronously encodes the specified binary bytes as Base64 and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlDictionaryWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlDictionaryWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteBase64` operation.</returns>
  public Task WriteBase64Async(byte[] buffer, int index, int count);

  /// <summary>Writes an element with a text content.</summary>
  /// <param name="prefix">The prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="value">The element content.</param>
  public void WriteElementString(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri, string value);

  /// <summary>Writes an element with a text content.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <param name="value">The element content.</param>
  public void WriteElementString(XmlDictionaryString localName, XmlDictionaryString namespaceUri, string value);

  /// <summary>Writes the current XML node from an `System.Xml.XmlDictionaryReader`.</summary>
  /// <param name="reader">The `System.Xml.XmlDictionaryReader`.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public void WriteNode(XmlDictionaryReader reader, bool defattr);

  /// <summary>Writes the current XML node from an `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader`.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `System.Xml.XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public void WriteNode(XmlReader reader, bool defattr);

  /// <summary>Writes out the namespace-qualified name. This method looks up the prefix that is in scope for the given namespace.</summary>
  /// <param name="localName">The local name of the qualified name.</param>
  /// <param name="namespaceUri">The namespace URI of the qualified name.</param>
  /// <exception cref="T:System.ArgumentNullException">`localName` is `null`.</exception>
  public void WriteQualifiedName(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Writes the start of an attribute with the specified prefix, local name, and namespace URI.</summary>
  /// <param name="prefix">The namespace prefix.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute.</param>
  public void WriteStartAttribute(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Writes the start of an attribute with the specified local name, and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceUri">The namespace URI of the attribute.</param>
  public void WriteStartAttribute(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Writes the specified start tag and associates it with the given namespace and prefix.</summary>
  /// <param name="prefix">The prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed.</exception>
  public void WriteStartElement(string prefix, XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Writes the specified start tag and associates it with the given namespace.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceUri">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed.</exception>
  public void WriteStartElement(XmlDictionaryString localName, XmlDictionaryString namespaceUri);

  /// <summary>Writes the given text content.</summary>
  /// <param name="value">The text to write.</param>
  public void WriteString(XmlDictionaryString value);

  /// <summary>Writes a `System.Guid` value.</summary>
  /// <param name="value">The `System.Guid` value to write.</param>
  public void WriteValue(Guid value);

  /// <summary>Writes a `System.TimeSpan` value.</summary>
  /// <param name="value">The `System.TimeSpan` value to write.</param>
  public void WriteValue(TimeSpan value);

  /// <summary>Writes a value from an `System.Xml.IStreamProvider`.</summary>
  /// <param name="value">The `System.Xml.IStreamProvider` value to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.Xml.XmlException">`value` returns a `null` stream object.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlDictionaryWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(IStreamProvider value);

  /// <summary>Writes a Unique Id value.</summary>
  /// <param name="value">The Unique Id value to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteValue(UniqueId value);

  /// <summary>Writes a `System.Xml.XmlDictionaryString` value.</summary>
  /// <param name="value">The `System.Xml.XmlDictionaryString` value.</param>
  public void WriteValue(XmlDictionaryString value);

  /// <summary>Asynchronously writes a value from an `System.Xml.IStreamProvider`.</summary>
  /// <param name="value">The `System.Xml.IStreamProvider` value to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlDictionaryWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlDictionaryWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteValue` operation.</returns>
  public Task WriteValueAsync(IStreamProvider value);

  /// <summary>Writes a standard XML attribute in the current node.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  public void WriteXmlAttribute(string localName, string value);

  /// <summary>Writes an XML attribute in the current node.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  public void WriteXmlAttribute(XmlDictionaryString localName, XmlDictionaryString value);

  /// <summary>Writes a namespace declaration attribute.</summary>
  /// <param name="prefix">The prefix that is bound to the given namespace.</param>
  /// <param name="namespaceUri">The namespace to which the prefix is bound.</param>
  /// <exception cref="T:System.ArgumentNullException">`namespaceUri` is `null`.</exception>
  public void WriteXmlnsAttribute(string prefix, string namespaceUri);

  /// <summary>Writes a namespace declaration attribute.</summary>
  /// <param name="prefix">The prefix that is bound to the given namespace.</param>
  /// <param name="namespaceUri">The namespace to which the prefix is bound.</param>
  /// <exception cref="T:System.ArgumentNullException">`namespaceUri` is `null`.</exception>
  public void WriteXmlnsAttribute(string prefix, XmlDictionaryString namespaceUri);
}
