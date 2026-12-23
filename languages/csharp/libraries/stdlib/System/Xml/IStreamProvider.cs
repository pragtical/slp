using System.Xml;

/// <summary>Represents an interface that can be implemented by classes providing streams.</summary>
public interface IStreamProvider {

  /// <summary>Gets a stream.</summary>
  /// <returns>A `System.IO.Stream` object.</returns>
  public Stream GetStream();

  /// <summary>Releases a stream to output.</summary>
  /// <param name="stream">The stream being released.</param>
  public void ReleaseStream(Stream stream);
}
