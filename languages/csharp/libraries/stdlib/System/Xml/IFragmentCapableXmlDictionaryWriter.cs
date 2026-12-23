using System.Xml;

/// <summary>Contains properties and methods that when implemented by a `System.Xml.XmlDictionaryWriter`, allows processing of XML fragments.</summary>
public interface IFragmentCapableXmlDictionaryWriter {

  /// <summary>Gets a value that indicates whether this `System.Xml.XmlDictionaryWriter` can process XML fragments.</summary>
  /// <returns>`true` if this `System.Xml.XmlDictionaryWriter` can process XML fragments; otherwise, `false`.</returns>
  public bool CanFragment { get; }

  /// <summary>Ends the processing of an XML fragment.</summary>
  public void EndFragment();

  /// <summary>Starts the processing of an XML fragment.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="generateSelfContainedTextFragment">If `true`, any namespaces declared outside the fragment is declared again if used inside of it; if `false` the namespaces are not declared again.</param>
  public void StartFragment(Stream stream, bool generateSelfContainedTextFragment);

  /// <summary>Writes an XML fragment to the underlying stream of the writer.</summary>
  /// <param name="buffer">The buffer to write to.</param>
  /// <param name="offset">The starting position from which to write in `buffer`.</param>
  /// <param name="count">The number of bytes to be written to the `buffer`.</param>
  public void WriteFragment(byte[] buffer, int offset, int count);
}
