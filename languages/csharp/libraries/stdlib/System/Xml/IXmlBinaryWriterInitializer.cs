using System.Xml;

/// <summary>Specifies implementation requirements for XML binary writers that derive from this interface.</summary>
public interface IXmlBinaryWriterInitializer {

  /// <summary>Specifies initialization requirements for XML binary writers that implement this method.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="dictionary">The `System.Xml.XmlDictionary` to use.</param>
  /// <param name="session">The `System.Xml.XmlBinaryWriterSession` to use.</param>
  /// <param name="ownsStream">`true` to indicate the stream is closed by the writer when done; otherwise, `false`.</param>
  public void SetOutput(Stream stream, IXmlDictionary dictionary, XmlBinaryWriterSession session, bool ownsStream);
}
