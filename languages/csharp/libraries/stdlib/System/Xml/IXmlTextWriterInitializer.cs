using System.Xml;

/// <summary>Specifies implementation requirements for XML text writers that derive from this interface.</summary>
public interface IXmlTextWriterInitializer {

  /// <summary>Specifies initialization requirements for XML text writers that implement this method.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding of the stream.</param>
  /// <param name="ownsStream">`true` to indicate the stream is closed by the writer when done; otherwise, `false`.</param>
  public void SetOutput(Stream stream, Encoding encoding, bool ownsStream);
}
