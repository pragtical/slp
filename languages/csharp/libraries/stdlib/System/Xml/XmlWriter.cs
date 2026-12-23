using System.Xml;

/// <summary>Represents a writer that provides a fast, non-cached, forward-only way to generate streams or files that contain XML data.</summary>
public class XmlWriter {

  /// <summary>Gets the `System.Xml.XmlWriterSettings` object used to create this `System.Xml.XmlWriter` instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The `System.Xml.XmlWriterSettings` object used to create this writer instance. If this writer was not created using the `erload:System.Xml.XmlWriter.Create` method, this property returns `null`.</returns>
  public XmlWriterSettings Settings { get; }

  /// <summary>When overridden in a derived class, gets the state of the writer.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>One of the `System.Xml.WriteState` values.</returns>
  public WriteState WriteState { get; }

  /// <summary>When overridden in a derived class, gets the current `xml:lang` scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The current `xml:lang` scope.</returns>
  public string XmlLang { get; }

  /// <summary>When overridden in a derived class, gets an `System.Xml.XmlSpace` representing the current `xml:space` scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>An `XmlSpace` representing the current `xml:space` scope. ``` Value`` Meaning`````None``` This is the default if no `xml:space` scope exists.`````Default``` The current scope is `xml:space`="default".`````Preserve``` The current scope is `xml:space`="preserve".```</returns>
  public XmlSpace XmlSpace { get; }

  /// <summary>When overridden in a derived class, closes this stream and the underlying stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">A call is made to write more output after `Close` has been called or the result of this call is an invalid XML document. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Close();

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified stream.</summary>
  /// <param name="output">The stream to which you want to write. The `System.Xml.XmlWriter` writes XML 1.0 text syntax and appends it to the specified stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(Stream output);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the stream and `System.Xml.XmlWriterSettings` object.</summary>
  /// <param name="output">The stream to which you want to write. The `System.Xml.XmlWriter` writes XML 1.0 text syntax and appends it to the specified stream.</param>
  /// <param name="settings">The `System.Xml.XmlWriterSettings` object used to configure the new `System.Xml.XmlWriter` instance. If this is `null`, a `System.Xml.XmlWriterSettings` with default settings is used. If the `System.Xml.XmlWriter` is being used with the `System.Xml.Xsl.XslCompiledTransform.Transform(System.String,System.Xml.XmlWriter)` method, you should use the `System.Xml.Xsl.XslCompiledTransform.OutputSettings` property to obtain an `System.Xml.XmlWriterSettings` object with the correct settings. This ensures that the created `System.Xml.XmlWriter` object has the correct output settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(Stream output, XmlWriterSettings settings);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified `System.IO.TextWriter`.</summary>
  /// <param name="output">The `System.IO.TextWriter` to which you want to write. The `System.Xml.XmlWriter` writes XML 1.0 text syntax and appends it to the specified `System.IO.TextWriter`.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(TextWriter output);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the `System.IO.TextWriter` and `System.Xml.XmlWriterSettings` objects.</summary>
  /// <param name="output">The `System.IO.TextWriter` to which you want to write. The `System.Xml.XmlWriter` writes XML 1.0 text syntax and appends it to the specified `System.IO.TextWriter`.</param>
  /// <param name="settings">The `System.Xml.XmlWriterSettings` object used to configure the new `System.Xml.XmlWriter` instance. If this is `null`, a `System.Xml.XmlWriterSettings` with default settings is used. If the `System.Xml.XmlWriter` is being used with the `System.Xml.Xsl.XslCompiledTransform.Transform(System.String,System.Xml.XmlWriter)` method, you should use the `System.Xml.Xsl.XslCompiledTransform.OutputSettings` property to obtain an `System.Xml.XmlWriterSettings` object with the correct settings. This ensures that the created `System.Xml.XmlWriter` object has the correct output settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(TextWriter output, XmlWriterSettings settings);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified filename.</summary>
  /// <param name="outputFileName">The file to which you want to write. The `System.Xml.XmlWriter` creates a file at the specified path and writes to it in XML 1.0 text syntax. The `outputFileName` must be a file system path.</param>
  /// <exception cref="T:System.ArgumentNullException">`outputFileName` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(string outputFileName);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the filename and `System.Xml.XmlWriterSettings` object.</summary>
  /// <param name="outputFileName">The file to which you want to write. The `System.Xml.XmlWriter` creates a file at the specified path and writes to it in XML 1.0 text syntax. The `outputFileName` must be a file system path.</param>
  /// <param name="settings">The `System.Xml.XmlWriterSettings` object used to configure the new `System.Xml.XmlWriter` instance. If this is `null`, a `System.Xml.XmlWriterSettings` with default settings is used. If the `System.Xml.XmlWriter` is being used with the `System.Xml.Xsl.XslCompiledTransform.Transform(System.String,System.Xml.XmlWriter)` method, you should use the `System.Xml.Xsl.XslCompiledTransform.OutputSettings` property to obtain an `System.Xml.XmlWriterSettings` object with the correct settings. This ensures that the created `System.Xml.XmlWriter` object has the correct output settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`outputFileName` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(string outputFileName, XmlWriterSettings settings);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified `System.Text.StringBuilder`.</summary>
  /// <param name="output">The `System.Text.StringBuilder` to which to write to. Content written by the `System.Xml.XmlWriter` is appended to the `System.Text.StringBuilder`.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(StringBuilder output);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the `System.Text.StringBuilder` and `System.Xml.XmlWriterSettings` objects.</summary>
  /// <param name="output">The `System.Text.StringBuilder` to which to write to. Content written by the `System.Xml.XmlWriter` is appended to the `System.Text.StringBuilder`.</param>
  /// <param name="settings">The `System.Xml.XmlWriterSettings` object used to configure the new `System.Xml.XmlWriter` instance. If this is `null`, a `System.Xml.XmlWriterSettings` with default settings is used. If the `System.Xml.XmlWriter` is being used with the `System.Xml.Xsl.XslCompiledTransform.Transform(System.String,System.Xml.XmlWriter)` method, you should use the `System.Xml.Xsl.XslCompiledTransform.OutputSettings` property to obtain an `System.Xml.XmlWriterSettings` object with the correct settings. This ensures that the created `System.Xml.XmlWriter` object has the correct output settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(StringBuilder output, XmlWriterSettings settings);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified `System.Xml.XmlWriter` object.</summary>
  /// <param name="output">The `System.Xml.XmlWriter` object that you want to use as the underlying writer.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object that is wrapped around the specified `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(XmlWriter output);

  /// <summary>Creates a new `System.Xml.XmlWriter` instance using the specified `System.Xml.XmlWriter` and `System.Xml.XmlWriterSettings` objects.</summary>
  /// <param name="output">The `System.Xml.XmlWriter` object that you want to use as the underlying writer.</param>
  /// <param name="settings">The `System.Xml.XmlWriterSettings` object used to configure the new `System.Xml.XmlWriter` instance. If this is `null`, a `System.Xml.XmlWriterSettings` with default settings is used. If the `System.Xml.XmlWriter` is being used with the `System.Xml.Xsl.XslCompiledTransform.Transform(System.String,System.Xml.XmlWriter)` method, you should use the `System.Xml.Xsl.XslCompiledTransform.OutputSettings` property to obtain an `System.Xml.XmlWriterSettings` object with the correct settings. This ensures that the created `System.Xml.XmlWriter` object has the correct output settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <returns>An `System.Xml.XmlWriter` object that is wrapped around the specified `System.Xml.XmlWriter` object.</returns>
  public static XmlWriter Create(XmlWriter output, XmlWriterSettings settings);

  /// <summary>Releases all resources used by the current instance of the `System.Xml.XmlWriter` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Dispose();

  /// <summary>When overridden in a derived class, flushes whatever is in the buffer to the underlying streams and also flushes the underlying stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Flush();

  /// <summary>Asynchronously flushes whatever is in the buffer to the underlying streams and also flushes the underlying stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `Flush` operation.</returns>
  public Task FlushAsync();

  /// <summary>When overridden in a derived class, returns the closest prefix defined in the current namespace scope for the namespace URI.</summary>
  /// <param name="ns">The namespace URI whose prefix you want to find.</param>
  /// <exception cref="T:System.ArgumentException">`ns` is either `null` or `String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The matching prefix or `null` if no matching namespace URI is found in the current scope.</returns>
  public string LookupPrefix(string ns);

  /// <summary>When overridden in a derived class, writes out all the attributes found at the current position in the `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` from which to copy the attributes.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.Xml.XmlException">The reader is not positioned on an `element`, `attribute` or `XmlDeclaration` node.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteAttributes(XmlReader reader, bool defattr);

  /// <summary>Asynchronously writes out all the attributes found at the current position in the `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` from which to copy the attributes.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteAttributes` operation.</returns>
  public Task WriteAttributesAsync(XmlReader reader, bool defattr);

  /// <summary>When overridden in a derived class, writes out the attribute with the specified local name and value.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">The state of writer is not `WriteState.Element` or writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The `xml:space` or `xml:lang` attribute value is invalid.</exception>
  public void WriteAttributeString(string localName, string value);

  /// <summary>When overridden in a derived class, writes an attribute with the specified local name, namespace URI, and value.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI to associate with the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">The state of writer is not `WriteState.Element` or writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The `xml:space` or `xml:lang` attribute value is invalid.</exception>
  public void WriteAttributeString(string localName, string ns, string value);

  /// <summary>When overridden in a derived class, writes out the attribute with the specified prefix, local name, namespace URI, and value.</summary>
  /// <param name="prefix">The namespace prefix of the attribute.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">The state of writer is not `WriteState.Element` or writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The `xml:space` or `xml:lang` attribute value is invalid.</exception>
  /// <exception cref="T:System.Xml.XmlException">The `localName` or `ns` is `null`.</exception>
  public void WriteAttributeString(string prefix, string localName, string ns, string value);

  /// <summary>Asynchronously writes out the attribute with the specified prefix, local name, namespace URI, and value.</summary>
  /// <param name="prefix">The namespace prefix of the attribute.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteAttributeString` operation.</returns>
  public Task WriteAttributeStringAsync(string prefix, string localName, string ns, string value);

  /// <summary>When overridden in a derived class, encodes the specified binary bytes as Base64 and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteBase64(byte[] buffer, int index, int count);

  /// <summary>Asynchronously encodes the specified binary bytes as Base64 and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteBase64` operation.</returns>
  public Task WriteBase64Async(byte[] buffer, int index, int count);

  /// <summary>When overridden in a derived class, encodes the specified binary bytes as `BinHex` and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed or in error state. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`.</exception>
  public void WriteBinHex(byte[] buffer, int index, int count);

  /// <summary>Asynchronously encodes the specified binary bytes as `BinHex` and writes out the resulting text.</summary>
  /// <param name="buffer">Byte array to encode.</param>
  /// <param name="index">The position in the buffer indicating the start of the bytes to write.</param>
  /// <param name="count">The number of bytes to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteBinHex` operation.</returns>
  public Task WriteBinHexAsync(byte[] buffer, int index, int count);

  /// <summary>When overridden in a derived class, writes out a &lt;![CDATA[...]]&gt; block containing the specified text.</summary>
  /// <param name="text">The text to place inside the CDATA block.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteCData(string text);

  /// <summary>Asynchronously writes out a &lt;![CDATA[...]]&gt; block containing the specified text.</summary>
  /// <param name="text">The text to place inside the CDATA block.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteCData` operation.</returns>
  public Task WriteCDataAsync(string text);

  /// <summary>When overridden in a derived class, forces the generation of a character entity for the specified Unicode character value.</summary>
  /// <param name="ch">The Unicode character for which to generate a character entity.</param>
  /// <exception cref="T:System.ArgumentException">The character is in the surrogate pair character range, `0xd800` - `0xdfff`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteCharEntity(char ch);

  /// <summary>Asynchronously forces the generation of a character entity for the specified Unicode character value.</summary>
  /// <param name="ch">The Unicode character for which to generate a character entity.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteCharEntity` operation.</returns>
  public Task WriteCharEntityAsync(char ch);

  /// <summary>When overridden in a derived class, writes text one buffer at a time.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position in the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`; the call results in surrogate pair characters being split or an invalid surrogate pair being written.</exception>
  /// <exception cref="T:System.ArgumentException">The `buffer` parameter value is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteChars(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes text one buffer at a time.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position in the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteChars` operation.</returns>
  public Task WriteCharsAsync(char[] buffer, int index, int count);

  /// <summary>When overridden in a derived class, writes out a comment &lt;!--...--&gt; containing the specified text.</summary>
  /// <param name="text">Text to place inside the comment.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well-formed XML document.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteComment(string text);

  /// <summary>Asynchronously writes out a comment &lt;!--...--&gt; containing the specified text.</summary>
  /// <param name="text">Text to place inside the comment.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteComment` operation.</returns>
  public Task WriteCommentAsync(string text);

  /// <summary>When overridden in a derived class, writes the DOCTYPE declaration with the specified name and optional attributes.</summary>
  /// <param name="name">The name of the DOCTYPE. This must be non-empty.</param>
  /// <param name="pubid">If non-null it also writes PUBLIC "pubid" "sysid" where `pubid` and `sysid` are replaced with the value of the given arguments.</param>
  /// <param name="sysid">If `pubid` is `null` and `sysid` is non-null it writes SYSTEM "sysid" where `sysid` is replaced with the value of this argument.</param>
  /// <param name="subset">If non-null it writes [subset] where subset is replaced with the value of this argument.</param>
  /// <exception cref="T:System.InvalidOperationException">This method was called outside the prolog (after the root element). -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The value for `name` would result in invalid XML.</exception>
  public void WriteDocType(string name, string pubid, string sysid, string subset);

  /// <summary>Asynchronously writes the DOCTYPE declaration with the specified name and optional attributes.</summary>
  /// <param name="name">The name of the DOCTYPE. This must be non-empty.</param>
  /// <param name="pubid">If non-null it also writes PUBLIC "pubid" "sysid" where `pubid` and `sysid` are replaced with the value of the given arguments.</param>
  /// <param name="sysid">If `pubid` is `null` and `sysid` is non-null it writes SYSTEM "sysid" where `sysid` is replaced with the value of this argument.</param>
  /// <param name="subset">If non-null it writes [subset] where subset is replaced with the value of this argument.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteDocType` operation.</returns>
  public Task WriteDocTypeAsync(string name, string pubid, string sysid, string subset);

  /// <summary>Writes an element with the specified local name and value.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="value">The value of the element.</param>
  /// <exception cref="T:System.ArgumentException">The `localName` value is `null` or an empty string. -or- The parameter values are not valid.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteElementString(string localName, string value);

  /// <summary>Writes an element with the specified local name, namespace URI, and value.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI to associate with the element.</param>
  /// <param name="value">The value of the element.</param>
  /// <exception cref="T:System.ArgumentException">The `localName` value is `null` or an empty string. -or- The parameter values are not valid.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteElementString(string localName, string ns, string value);

  /// <summary>Writes an element with the specified prefix, local name, namespace URI, and value.</summary>
  /// <param name="prefix">The prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI of the element.</param>
  /// <param name="value">The value of the element.</param>
  /// <exception cref="T:System.ArgumentException">The `localName` value is `null` or an empty string. -or- The parameter values are not valid.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteElementString(string prefix, string localName, string ns, string value);

  /// <summary>Asynchronously writes an element with the specified prefix, local name, namespace URI, and value.</summary>
  /// <param name="prefix">The prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI of the element.</param>
  /// <param name="value">The value of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteElementString` operation.</returns>
  public Task WriteElementStringAsync(string prefix, string localName, string ns, string value);

  /// <summary>When overridden in a derived class, closes the previous `System.Xml.XmlWriter.WriteStartAttribute(System.String,System.String)` call.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteEndAttribute();

  /// <summary>When overridden in a derived class, closes any open elements or attributes and puts the writer back in the Start state.</summary>
  /// <exception cref="T:System.ArgumentException">The XML document is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteEndDocument();

  /// <summary>Asynchronously closes any open elements or attributes and puts the writer back in the Start state.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteEndDocument` operation.</returns>
  public Task WriteEndDocumentAsync();

  /// <summary>When overridden in a derived class, closes one element and pops the corresponding namespace scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">This results in an invalid XML document. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteEndElement();

  /// <summary>Asynchronously closes one element and pops the corresponding namespace scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteEndElement` operation.</returns>
  public Task WriteEndElementAsync();

  /// <summary>When overridden in a derived class, writes out an entity reference as `&amp;name;`.</summary>
  /// <param name="name">The name of the entity reference.</param>
  /// <exception cref="T:System.ArgumentException">`name` is either `null` or `String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteEntityRef(string name);

  /// <summary>Asynchronously writes out an entity reference as `&amp;name;`.</summary>
  /// <param name="name">The name of the entity reference.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteEntityRef` operation.</returns>
  public Task WriteEntityRefAsync(string name);

  /// <summary>When overridden in a derived class, closes one element and pops the corresponding namespace scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteFullEndElement();

  /// <summary>Asynchronously closes one element and pops the corresponding namespace scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteFullEndElement` operation.</returns>
  public Task WriteFullEndElementAsync();

  /// <summary>When overridden in a derived class, writes out the specified name, ensuring it is a valid name according to the W3C XML 1.0 recommendation (https://www.w3.org/TR/1998/REC-xml-19980210#NT-Name).</summary>
  /// <param name="name">The name to write.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid XML name; or `name` is either `null` or `String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteName(string name);

  /// <summary>Asynchronously writes out the specified name, ensuring it is a valid name according to the W3C XML 1.0 recommendation (https://www.w3.org/TR/1998/REC-xml-19980210#NT-Name).</summary>
  /// <param name="name">The name to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteName` operation.</returns>
  public Task WriteNameAsync(string name);

  /// <summary>When overridden in a derived class, writes out the specified name, ensuring it is a valid NmToken according to the W3C XML 1.0 recommendation (https://www.w3.org/TR/1998/REC-xml-19980210#NT-Name).</summary>
  /// <param name="name">The name to write.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid NmToken; or `name` is either `null` or `String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteNmToken(string name);

  /// <summary>Asynchronously writes out the specified name, ensuring it is a valid NmToken according to the W3C XML 1.0 recommendation (https://www.w3.org/TR/1998/REC-xml-19980210#NT-Name).</summary>
  /// <param name="name">The name to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteNmToken` operation.</returns>
  public Task WriteNmTokenAsync(string name);

  /// <summary>When overridden in a derived class, copies everything from the reader to the writer and moves the reader to the start of the next sibling.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` to read from.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` contains invalid characters.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteNode(XmlReader reader, bool defattr);

  /// <summary>Copies everything from the `System.Xml.XPath.XPathNavigator` object to the writer. The position of the `System.Xml.XPath.XPathNavigator` remains unchanged.</summary>
  /// <param name="navigator">The `System.Xml.XPath.XPathNavigator` to copy from.</param>
  /// <param name="defattr">`true` to copy the default attributes; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`navigator` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteNode(XPathNavigator navigator, bool defattr);

  /// <summary>Asynchronously copies everything from the reader to the writer and moves the reader to the start of the next sibling.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` to read from.</param>
  /// <param name="defattr">`true` to copy the default attributes from the `XmlReader`; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteNode` operation.</returns>
  public Task WriteNodeAsync(XmlReader reader, bool defattr);

  /// <summary>Asynchronously copies everything from the `System.Xml.XPath.XPathNavigator` object to the writer. The position of the `System.Xml.XPath.XPathNavigator` remains unchanged.</summary>
  /// <param name="navigator">The `System.Xml.XPath.XPathNavigator` to copy from.</param>
  /// <param name="defattr">`true` to copy the default attributes; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteNode` operation.</returns>
  public Task WriteNodeAsync(XPathNavigator navigator, bool defattr);

  /// <summary>When overridden in a derived class, writes out a processing instruction with a space between the name and text as follows: &lt;?name text?&gt;.</summary>
  /// <param name="name">The name of the processing instruction.</param>
  /// <param name="text">The text to include in the processing instruction.</param>
  /// <exception cref="T:System.ArgumentException">The text would result in a non-well formed XML document. `name` is either `null` or `String.Empty`. This method is being used to create an XML declaration after `System.Xml.XmlWriter.WriteStartDocument` has already been called.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteProcessingInstruction(string name, string text);

  /// <summary>Asynchronously writes out a processing instruction with a space between the name and text as follows: &lt;?name text?&gt;.</summary>
  /// <param name="name">The name of the processing instruction.</param>
  /// <param name="text">The text to include in the processing instruction.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteProcessingInstruction` operation.</returns>
  public Task WriteProcessingInstructionAsync(string name, string text);

  /// <summary>When overridden in a derived class, writes out the namespace-qualified name. This method looks up the prefix that is in scope for the given namespace.</summary>
  /// <param name="localName">The local name to write.</param>
  /// <param name="ns">The namespace URI for the name.</param>
  /// <exception cref="T:System.ArgumentException">`localName` is either `null` or `String.Empty`. `localName` is not a valid name.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteQualifiedName(string localName, string ns);

  /// <summary>Asynchronously writes out the namespace-qualified name. This method looks up the prefix that is in scope for the given namespace.</summary>
  /// <param name="localName">The local name to write.</param>
  /// <param name="ns">The namespace URI for the name.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteQualifiedName` operation.</returns>
  public Task WriteQualifiedNameAsync(string localName, string ns);

  /// <summary>When overridden in a derived class, writes raw markup manually from a character buffer.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position within the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteRaw(char[] buffer, int index, int count);

  /// <summary>When overridden in a derived class, writes raw markup manually from a string.</summary>
  /// <param name="data">String containing the text to write.</param>
  /// <exception cref="T:System.ArgumentException">`data` is either `null` or `String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteRaw(string data);

  /// <summary>Asynchronously writes raw markup manually from a character buffer.</summary>
  /// <param name="buffer">Character array containing the text to write.</param>
  /// <param name="index">The position within the buffer indicating the start of the text to write.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteRaw` operation.</returns>
  public Task WriteRawAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes raw markup manually from a string.</summary>
  /// <param name="data">String containing the text to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteRaw` operation.</returns>
  public Task WriteRawAsync(string data);

  /// <summary>Writes the start of an attribute with the specified local name.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  public void WriteStartAttribute(string localName);

  /// <summary>Writes the start of an attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI of the attribute.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteStartAttribute(string localName, string ns);

  /// <summary>When overridden in a derived class, writes the start of an attribute with the specified prefix, local name, and namespace URI.</summary>
  /// <param name="prefix">The namespace prefix of the attribute.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI for the attribute.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteStartAttribute(string prefix, string localName, string ns);

  /// <summary>When overridden in a derived class, writes the XML declaration with the version "1.0".</summary>
  /// <exception cref="T:System.InvalidOperationException">This is not the first write method called after the constructor. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteStartDocument();

  /// <summary>When overridden in a derived class, writes the XML declaration with the version "1.0" and the standalone attribute.</summary>
  /// <param name="standalone">If `true`, it writes "standalone=yes"; if `false`, it writes "standalone=no".</param>
  /// <exception cref="T:System.InvalidOperationException">This is not the first write method called after the constructor. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteStartDocument(bool standalone);

  /// <summary>Asynchronously writes the XML declaration with the version "1.0".</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteStartDocument` operation.</returns>
  public Task WriteStartDocumentAsync();

  /// <summary>Asynchronously writes the XML declaration with the version "1.0" and the standalone attribute.</summary>
  /// <param name="standalone">If `true`, it writes "standalone=yes"; if `false`, it writes "standalone=no".</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteStartDocument` operation.</returns>
  public Task WriteStartDocumentAsync(bool standalone);

  /// <summary>When overridden in a derived class, writes out a start tag with the specified local name.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  public void WriteStartElement(string localName);

  /// <summary>When overridden in a derived class, writes the specified start tag and associates it with the given namespace.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI to associate with the element. If this namespace is already in scope and has an associated prefix, the writer automatically writes that prefix also.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  public void WriteStartElement(string localName, string ns);

  /// <summary>When overridden in a derived class, writes the specified start tag and associates it with the given namespace and prefix.</summary>
  /// <param name="prefix">The namespace prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI to associate with the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">There is a character in the buffer that is a valid XML character but is not valid for the output encoding. For example, if the output encoding is ASCII, you should only use characters from the range of 0 to 127 for element and attribute names. The invalid character might be in the argument of this method or in an argument of previous methods that were writing to the buffer. Such characters are escaped by character entity references when possible (for example, in text nodes or attribute values). However, the character entity reference is not allowed in element and attribute names, comments, processing instructions, or CDATA sections.</exception>
  public void WriteStartElement(string prefix, string localName, string ns);

  /// <summary>Asynchronously writes the specified start tag and associates it with the given namespace and prefix.</summary>
  /// <param name="prefix">The namespace prefix of the element.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="ns">The namespace URI to associate with the element.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteStartElement` operation.</returns>
  public Task WriteStartElementAsync(string prefix, string localName, string ns);

  /// <summary>When overridden in a derived class, writes the given text content.</summary>
  /// <param name="text">The text to write.</param>
  /// <exception cref="T:System.ArgumentException">The text string contains an invalid surrogate pair.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteString(string text);

  /// <summary>Asynchronously writes the given text content.</summary>
  /// <param name="text">The text to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteString` operation.</returns>
  public Task WriteStringAsync(string text);

  /// <summary>When overridden in a derived class, generates and writes the surrogate character entity for the surrogate character pair.</summary>
  /// <param name="lowChar">The low surrogate. This must be a value between 0xDC00 and 0xDFFF.</param>
  /// <param name="highChar">The high surrogate. This must be a value between 0xD800 and 0xDBFF.</param>
  /// <exception cref="T:System.ArgumentException">An invalid surrogate character pair was passed.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteSurrogateCharEntity(char lowChar, char highChar);

  /// <summary>Asynchronously generates and writes the surrogate character entity for the surrogate character pair.</summary>
  /// <param name="lowChar">The low surrogate. This must be a value between 0xDC00 and 0xDFFF.</param>
  /// <param name="highChar">The high surrogate. This must be a value between 0xD800 and 0xDBFF.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteSurrogateCharEntity` operation.</returns>
  public Task WriteSurrogateCharEntityAsync(char lowChar, char highChar);

  /// <summary>Writes a `System.Boolean` value.</summary>
  /// <param name="value">The `System.Boolean` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(bool value);

  /// <summary>Writes a `System.DateTime` value.</summary>
  /// <param name="value">The `System.DateTime` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(DateTime value);

  /// <summary>Writes a `System.DateTimeOffset` value.</summary>
  /// <param name="value">The `System.DateTimeOffset` value to write.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(DateTimeOffset value);

  /// <summary>Writes a `System.Decimal` value.</summary>
  /// <param name="value">The `System.Decimal` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(decimal value);

  /// <summary>Writes a `System.Double` value.</summary>
  /// <param name="value">The `System.Double` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(double value);

  /// <summary>Writes a `System.Int32` value.</summary>
  /// <param name="value">The `System.Int32` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(int value);

  /// <summary>Writes a `System.Int64` value.</summary>
  /// <param name="value">The `System.Int64` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(long value);

  /// <summary>Writes the object value.</summary>
  /// <param name="value">The object value to write. Note With the release of the .NET Framework 3.5, this method accepts `System.DateTimeOffset` as a parameter.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The writer is closed or in error state. -or- An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(object value);

  /// <summary>Writes a single-precision floating-point number.</summary>
  /// <param name="value">The single-precision floating-point number to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(float value);

  /// <summary>Writes a `System.String` value.</summary>
  /// <param name="value">The `System.String` value to write.</param>
  /// <exception cref="T:System.ArgumentException">An invalid value was specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteValue(string value);

  /// <summary>When overridden in a derived class, writes out the given white space.</summary>
  /// <param name="ws">The string of white space characters.</param>
  /// <exception cref="T:System.ArgumentException">The string contains non-white space characters.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void WriteWhitespace(string ws);

  /// <summary>Asynchronously writes out the given white space.</summary>
  /// <param name="ws">The string of white space characters.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlWriter` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlWriter` asynchronous method was called without setting the `System.Xml.XmlWriterSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlWriterSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The task that represents the asynchronous `WriteWhitespace` operation.</returns>
  public Task WriteWhitespaceAsync(string ws);

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources asynchronously.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();
}
