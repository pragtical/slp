using System.Runtime.Serialization.Json;

/// <summary>Produces instances of `System.Xml.XmlDictionaryReader` that can read data encoded with JavaScript Object Notation (JSON) from a stream or buffer and map it to an XML Infoset and instances of `System.Xml.XmlDictionaryWriter` that can map an XML Infoset to JSON and write JSON-encoded data to a stream.</summary>
public class JsonReaderWriterFactory {

  /// <summary>Creates an `System.Xml.XmlDictionaryReader` that can map buffers encoded with JavaScript Object Notation (JSON), with a specified size and offset and character encoding, to an XML Infoset.</summary>
  /// <param name="buffer">The input `System.Byte` buffer array from which to read.</param>
  /// <param name="offset">Starting position from which to read in `buffer`.</param>
  /// <param name="count">Number of bytes that can be read from `buffer`.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the reader. If `null` is specified as the value, the reader attempts to auto-detect the encoding.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` used to prevent Denial of Service attacks when reading untrusted data.</param>
  /// <param name="onClose">The `System.Xml.OnXmlDictionaryReaderClose` delegate to call when the reader is closed. The default value is `null`.</param>
  /// <returns>An `System.Xml.XmlDictionaryReader` that can read JavaScript Object Notation (JSON).</returns>
  public static XmlDictionaryReader CreateJsonReader(byte[] buffer, int offset, int count, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an `System.Xml.XmlDictionaryReader` that can map buffers encoded with JavaScript Object Notation (JSON), of a specified size and offset, to an XML Infoset.</summary>
  /// <param name="buffer">The input `System.Byte` buffer array from which to read.</param>
  /// <param name="offset">Starting position from which to read in `buffer`.</param>
  /// <param name="count">Number of bytes that can be read from `buffer`.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` used to prevent Denial of Service attacks when reading untrusted data.</param>
  /// <returns>An `System.Xml.XmlDictionaryReader` that can read JavaScript Object Notation (JSON).</returns>
  public static XmlDictionaryReader CreateJsonReader(byte[] buffer, int offset, int count, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an `System.Xml.XmlDictionaryReader` that can map buffers encoded with JavaScript Object Notation (JSON) to an XML Infoset.</summary>
  /// <param name="buffer">The input `System.Byte` buffer array from which to read.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` used to prevent Denial of Service attacks when reading untrusted data.</param>
  /// <returns>An `System.Xml.XmlDictionaryReader` that can process JavaScript Object Notation (JSON) data.</returns>
  public static XmlDictionaryReader CreateJsonReader(byte[] buffer, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an `System.Xml.XmlDictionaryReader` that can map streams encoded with JavaScript Object Notation (JSON), of a specified size and offset, to an XML Infoset.</summary>
  /// <param name="stream">The input `System.IO.Stream` from which to read.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the reader. If `null` is specified as the value, the reader attempts to auto-detect the encoding.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` used to prevent Denial of Service attacks when reading untrusted data.</param>
  /// <param name="onClose">The `System.Xml.OnXmlDictionaryReaderClose` delegate to call when the reader is closed.</param>
  /// <returns>An `System.Xml.XmlDictionaryReader` that can read JavaScript Object Notation (JSON).</returns>
  public static XmlDictionaryReader CreateJsonReader(Stream stream, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);

  /// <summary>Creates an `System.Xml.XmlDictionaryReader` that can map streams encoded with JavaScript Object Notation (JSON) to an XML Infoset.</summary>
  /// <param name="stream">The input `System.IO.Stream` from which to read.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` used to prevent Denial of Service attacks when reading untrusted data.</param>
  /// <returns>An `System.Xml.XmlDictionaryReader` that can read JavaScript Object Notation (JSON).</returns>
  public static XmlDictionaryReader CreateJsonReader(Stream stream, XmlDictionaryReaderQuotas quotas);

  /// <summary>Creates an `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to a stream.</summary>
  /// <param name="stream">The output `System.IO.Stream` for the JSON writer.</param>
  /// <returns>An `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to the stream based on an XML Infoset.</returns>
  public static XmlDictionaryWriter CreateJsonWriter(Stream stream);

  /// <summary>Creates an `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to a stream with a specified character encoding.</summary>
  /// <param name="stream">The output `System.IO.Stream` for the JSON writer.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the writer. The default encoding is UTF-8.</param>
  /// <returns>An `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to the stream based on an XML Infoset.</returns>
  public static XmlDictionaryWriter CreateJsonWriter(Stream stream, Encoding encoding);

  /// <summary>Creates an `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to a stream with a specified character encoding.</summary>
  /// <param name="stream">The output `System.IO.Stream` for the JSON writer.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the writer. The default encoding is UTF-8.</param>
  /// <param name="ownsStream">If `true`, the output stream is closed by the writer when done; otherwise `false`. The default value is `true`.</param>
  /// <returns>An `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to the stream based on an XML Infoset.</returns>
  public static XmlDictionaryWriter CreateJsonWriter(Stream stream, Encoding encoding, bool ownsStream);

  /// <summary>Creates an `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to a stream with a specified character.</summary>
  /// <param name="stream">The output `System.IO.Stream` for the JSON writer.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the writer. The default encoding is UTF-8.</param>
  /// <param name="ownsStream">If `true`, the output stream is closed by the writer when done; otherwise `false`. The default value is `true`.</param>
  /// <param name="indent">If `true`, the output uses multiline format, indenting each level properly; otherwise, `false`.</param>
  /// <returns>An `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to the stream based on an XML Infoset.</returns>
  public static XmlDictionaryWriter CreateJsonWriter(Stream stream, Encoding encoding, bool ownsStream, bool indent);

  /// <summary>Creates an `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to a stream with a specified character.</summary>
  /// <param name="stream">The output `System.IO.Stream` for the JSON writer.</param>
  /// <param name="encoding">The `System.Text.Encoding` that specifies the character encoding used by the writer. The default encoding is UTF-8.</param>
  /// <param name="ownsStream">If `true`, the output stream is closed by the writer when done; otherwise `false`. The default value is `true`.</param>
  /// <param name="indent">If `true`, the output uses multiline format, indenting each level properly; otherwise, `false`.</param>
  /// <param name="indentChars">The string used to indent each level.</param>
  /// <returns>An `System.Xml.XmlDictionaryWriter` that writes data encoded with JSON to the stream based on an XML Infoset.</returns>
  public static XmlDictionaryWriter CreateJsonWriter(Stream stream, Encoding encoding, bool ownsStream, bool indent, string indentChars);
}
