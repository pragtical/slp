using System.Xml;

/// <summary>Provides methods for reinitializing a binary reader to read a new document.</summary>
public interface IXmlBinaryReaderInitializer {

  /// <summary>Reinitializes the binary reader using the given input buffer.</summary>
  /// <param name="buffer">The buffer from which to read.</param>
  /// <param name="offset">Starting position from which to read in `buffer`.</param>
  /// <param name="count">Number of bytes that can be read from `buffer`.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">`System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="session">`System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <param name="onClose">Delegate to call when the reader is closed.</param>
  public void SetInput(byte[] buffer, int offset, int count, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session, OnXmlDictionaryReaderClose onClose);

  /// <summary>Reinitializes the binary reader using the given input stream.</summary>
  /// <param name="stream">The stream from which to read.</param>
  /// <param name="dictionary">`System.Xml.XmlDictionary` to use.</param>
  /// <param name="quotas">`System.Xml.XmlDictionaryReaderQuotas` to apply.</param>
  /// <param name="session">`System.Xml.XmlBinaryReaderSession` to use.</param>
  /// <param name="onClose">Delegate to call when the reader is closed.</param>
  public void SetInput(Stream stream, IXmlDictionary dictionary, XmlDictionaryReaderQuotas quotas, XmlBinaryReaderSession session, OnXmlDictionaryReaderClose onClose);
}
