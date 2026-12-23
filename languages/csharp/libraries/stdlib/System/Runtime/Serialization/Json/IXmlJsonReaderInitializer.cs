using System.Runtime.Serialization.Json;

/// <summary>Specifies the interface for initializing a JavaScript Object Notation (JSON) reader when reusing them to read from a particular stream or buffer.</summary>
public interface IXmlJsonReaderInitializer {

  /// <summary>Reinitializes a JavaScript Object Notation (JSON) enabled reader to a specified buffer that contains JSON-encoded data.</summary>
  /// <param name="buffer">The input `System.Byte` buffer array from which to read.</param>
  /// <param name="offset">The starting position from which to read in `buffer`.</param>
  /// <param name="count">The number of bytes that can be read from `buffer`.</param>
  /// <param name="encoding">The `System.Text.Encoding` used by the reader.</param>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="onClose">The `System.Xml.OnXmlDictionaryReaderClose` delegate to call when the reader is closed.</param>
  public void SetInput(byte[] buffer, int offset, int count, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);

  /// <summary>Reinitializes a JavaScript Object Notation (JSON) enabled reader to a specified stream that contains JSON-encoded data.</summary>
  /// <param name="stream">The input `System.IO.Stream` from which to read.</param>
  /// <param name="encoding">The `System.Text.Encoding` used by the reader.</param>
  /// <param name="quotas">`System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="onClose">Delegate to call when the reader is closed.</param>
  public void SetInput(Stream stream, Encoding encoding, XmlDictionaryReaderQuotas quotas, OnXmlDictionaryReaderClose onClose);
}
