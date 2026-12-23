using System.Xml.Linq;

/// <summary>Represents an XML document. For the components and usage of an `System.Xml.Linq.XDocument` object, see XDocument Class Overview.</summary>
public class XDocument : XContainer {

  /// <summary>Gets or sets the XML declaration for this document.</summary>
  /// <returns>An `System.Xml.Linq.XDeclaration` that contains the XML declaration for this document.</returns>
  public XDeclaration Declaration { get; set; }

  /// <summary>Gets the Document Type Definition (DTD) for this document.</summary>
  /// <returns>A `System.Xml.Linq.XDocumentType` that contains the DTD for this document.</returns>
  public XDocumentType DocumentType { get; }

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XDocument` objects, this value is `System.Xml.XmlNodeType.Document`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the root element of the XML Tree for this document.</summary>
  /// <returns>The root `System.Xml.Linq.XElement` of the XML tree.</returns>
  public XElement Root { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XDocument` class.</summary>
  public XDocument();

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XDocument` class with the specified content.</summary>
  /// <param name="content">A parameter list of content objects to add to this document.</param>
  public XDocument(params object[] content);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XDocument` class with the specified `System.Xml.Linq.XDeclaration` and content.</summary>
  /// <param name="declaration">An `System.Xml.Linq.XDeclaration` for the document.</param>
  /// <param name="content">The content of the document.</param>
  public XDocument(XDeclaration declaration, params object[] content);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XDocument` class from an existing `System.Xml.Linq.XDocument` object.</summary>
  /// <param name="other">The `System.Xml.Linq.XDocument` object that will be copied.</param>
  public XDocument(XDocument other);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` instance by using the specified stream.</summary>
  /// <param name="stream">The stream that contains the XML data.</param>
  /// <returns>An `System.Xml.Linq.XDocument` object that reads the data that is contained in the stream.</returns>
  public static XDocument Load(Stream stream);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` instance by using the specified stream, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="stream">The stream containing the XML data.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XDocument` object that reads the data that is contained in the stream.</returns>
  public static XDocument Load(Stream stream, LoadOptions options);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a `System.IO.TextReader`.</summary>
  /// <param name="textReader">A `System.IO.TextReader` that contains the content for the `System.Xml.Linq.XDocument`.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the contents of the specified `System.IO.TextReader`.</returns>
  public static XDocument Load(TextReader textReader);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a `System.IO.TextReader`, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="textReader">A `System.IO.TextReader` that contains the content for the `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the XML that was read from the specified `System.IO.TextReader`.</returns>
  public static XDocument Load(TextReader textReader, LoadOptions options);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a file.</summary>
  /// <param name="uri">A URI string that references the file to load into a new `System.Xml.Linq.XDocument`.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the contents of the specified file.</returns>
  public static XDocument Load(string uri);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a file, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="uri">A URI string that references the file to load into a new `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the contents of the specified file.</returns>
  public static XDocument Load(string uri, LoadOptions options);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from an `System.Xml.XmlReader`.</summary>
  /// <param name="reader">A `System.Xml.XmlReader` that contains the content for the `System.Xml.Linq.XDocument`.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the contents of the specified `System.Xml.XmlReader`.</returns>
  public static XDocument Load(XmlReader reader);

  /// <summary>Loads an `System.Xml.Linq.XDocument` from an `System.Xml.XmlReader`, optionally setting the base URI, and retaining line information.</summary>
  /// <param name="reader">A `System.Xml.XmlReader` that will be read for the content of the `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XDocument` that contains the XML that was read from the specified `System.Xml.XmlReader`.</returns>
  public static XDocument Load(XmlReader reader, LoadOptions options);

  /// <summary>Asynchronously creates a new `System.Xml.Linq.XDocument` and initializes its underlying XML tree from the specified stream, optionally preserving white space.</summary>
  /// <param name="stream">A stream containing the raw XML to read into the newly created `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A set of load options.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new XDocument containing the contents of the specified `System.IO.Stream`.</returns>
  public static Task<XDocument> LoadAsync(Stream stream, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` and initializes its underlying XML tree using the specified `System.IO.TextReader` parameter, optionally preserving white space.</summary>
  /// <param name="textReader">A reader that contains the raw XML to read into the newly created `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A set of load options.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new XDocument containing the contents of the specified `System.IO.TextReader`.</returns>
  public static Task<XDocument> LoadAsync(TextReader textReader, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` containing the contents of the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">A reader containing the XML to be read into the new `System.Xml.Linq.XDocument`.</param>
  /// <param name="options">A set of load options.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new XDocument containing the contents of the specified `System.Xml.XmlReader`.</returns>
  public static Task<XDocument> LoadAsync(XmlReader reader, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a string.</summary>
  /// <param name="text">A string that contains XML.</param>
  /// <returns>An `System.Xml.Linq.XDocument` populated from the string that contains XML.</returns>
  public static XDocument Parse(string text);

  /// <summary>Creates a new `System.Xml.Linq.XDocument` from a string, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="text">A string that contains XML.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XDocument` populated from the string that contains XML.</returns>
  public static XDocument Parse(string text, LoadOptions options);

  /// <summary>Outputs this `System.Xml.Linq.XDocument` to the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XDocument` to.</param>
  public void Save(Stream stream);

  /// <summary>Outputs this `System.Xml.Linq.XDocument` to the specified `System.IO.Stream`, optionally specifying formatting behavior.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XDocument` to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(Stream stream, SaveOptions options);

  /// <summary>Serialize this `System.Xml.Linq.XDocument` to a `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">A `System.IO.TextWriter` that the `System.Xml.Linq.XDocument` will be written to.</param>
  public void Save(TextWriter textWriter);

  /// <summary>Serialize this `System.Xml.Linq.XDocument` to a `System.IO.TextWriter`, optionally disabling formatting.</summary>
  /// <param name="textWriter">The `System.IO.TextWriter` to output the XML to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(TextWriter textWriter, SaveOptions options);

  /// <summary>Serialize this `System.Xml.Linq.XDocument` to a file, overwriting an existing file, if it exists.</summary>
  /// <param name="fileName">A string that contains the name of the file.</param>
  public void Save(string fileName);

  /// <summary>Serialize this `System.Xml.Linq.XDocument` to a file, optionally disabling formatting.</summary>
  /// <param name="fileName">A string that contains the name of the file.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(string fileName, SaveOptions options);

  /// <summary>Serialize this `System.Xml.Linq.XDocument` to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">A `System.Xml.XmlWriter` that the `System.Xml.Linq.XDocument` will be written to.</param>
  public void Save(XmlWriter writer);

  /// <summary>Output this `System.Xml.Linq.XDocument` to a `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to write the XML to.</param>
  /// <param name="options">A set of load options.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(Stream stream, SaveOptions options, CancellationToken cancellationToken);

  /// <summary>Writes this `System.Xml.Linq.XDocument` to a `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">The text writer to output the XML to.</param>
  /// <param name="options">A set of load options.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(TextWriter textWriter, SaveOptions options, CancellationToken cancellationToken);

  /// <summary>Writes this `System.Xml.Linq.XDocument` to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to output the XML to.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(XmlWriter writer, CancellationToken cancellationToken);

  /// <summary>Write this document to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes this XDocument's underlying XML tree to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to output the content of this `System.Xml.Linq.XDocument`.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
