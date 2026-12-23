using System.Xml.Linq;

/// <summary>Represents an XML element. See XElement Class Overview and the Remarks section on this page for usage information and examples.</summary>
public class XElement : XContainer {

  /// <summary>Gets an empty collection of elements.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains an empty collection.</returns>
  public static IEnumerable<XElement> EmptySequence { get; }

  /// <summary>Gets the first attribute of this element.</summary>
  /// <returns>An `System.Xml.Linq.XAttribute` that contains the first attribute of this element.</returns>
  public XAttribute FirstAttribute { get; }

  /// <summary>Gets a value indicating whether this element has at least one attribute.</summary>
  /// <returns>`true` if this element has at least one attribute; otherwise `false`.</returns>
  public bool HasAttributes { get; }

  /// <summary>Gets a value indicating whether this element has at least one child element.</summary>
  /// <returns>`true` if this element has at least one child element; otherwise `false`.</returns>
  public bool HasElements { get; }

  /// <summary>Gets a value indicating whether this element contains no content.</summary>
  /// <returns>`true` if this element contains no content; otherwise `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the last attribute of this element.</summary>
  /// <returns>An `System.Xml.Linq.XAttribute` that contains the last attribute of this element.</returns>
  public XAttribute LastAttribute { get; }

  /// <summary>Gets or sets the name of this element.</summary>
  /// <returns>An `System.Xml.Linq.XName` that contains the name of this element.</returns>
  public XName Name { get; set; }

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XElement` objects, this value is `System.Xml.XmlNodeType.Element`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the concatenated text contents of this element.</summary>
  /// <returns>A `System.String` that contains all of the text content of this element. If there are multiple text nodes, they will be concatenated.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class from another `System.Xml.Linq.XElement` object.</summary>
  /// <param name="other">An `System.Xml.Linq.XElement` object to copy from.</param>
  public XElement(XElement other);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class with the specified name.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the name of the element.</param>
  public XElement(XName name);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class with the specified name and content.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the element name.</param>
  /// <param name="content">The contents of the element.</param>
  public XElement(XName name, object content);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class with the specified name and content.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the element name.</param>
  /// <param name="content">The initial content of the element.</param>
  public XElement(XName name, params object[] content);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class from an `System.Xml.Linq.XStreamingElement` object.</summary>
  /// <param name="other">An `System.Xml.Linq.XStreamingElement` that contains unevaluated queries that will be iterated for the contents of this `System.Xml.Linq.XElement`.</param>
  public XElement(XStreamingElement other);

  /// <summary>Returns a collection of elements that contain this element, and the ancestors of this element.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of elements that contain this element, and the ancestors of this element.</returns>
  public IEnumerable<XElement> AncestorsAndSelf();

  /// <summary>Returns a filtered collection of elements that contain this element, and the ancestors of this element. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contain this element, and the ancestors of this element. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public IEnumerable<XElement> AncestorsAndSelf(XName name);

  /// <summary>Returns the `System.Xml.Linq.XAttribute` of this `System.Xml.Linq.XElement` that has the specified `System.Xml.Linq.XName`.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` of the `System.Xml.Linq.XAttribute` to get.</param>
  /// <returns>An `System.Xml.Linq.XAttribute` that has the specified `System.Xml.Linq.XName`; `null` if there is no attribute with the specified name.</returns>
  public XAttribute Attribute(XName name);

  /// <summary>Returns a collection of attributes of this element.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` of attributes of this element.</returns>
  public IEnumerable<XAttribute> Attributes();

  /// <summary>Returns a filtered collection of attributes of this element. Only attributes that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` that contains the attributes of this element. Only attributes that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public IEnumerable<XAttribute> Attributes(XName name);

  /// <summary>Returns a collection of nodes that contain this element, and all descendant nodes of this element, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contain this element, and all descendant nodes of this element, in document order.</returns>
  public IEnumerable<XNode> DescendantNodesAndSelf();

  /// <summary>Returns a collection of elements that contain this element, and all descendant elements of this element, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of elements that contain this element, and all descendant elements of this element, in document order.</returns>
  public IEnumerable<XElement> DescendantsAndSelf();

  /// <summary>Returns a filtered collection of elements that contain this element, and all descendant elements of this element, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contain this element, and all descendant elements of this element, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public IEnumerable<XElement> DescendantsAndSelf(XName name);

  /// <summary>Gets the default `System.Xml.Linq.XNamespace` of this `System.Xml.Linq.XElement`.</summary>
  /// <returns>An `System.Xml.Linq.XNamespace` that contains the default namespace of this `System.Xml.Linq.XElement`.</returns>
  public XNamespace GetDefaultNamespace();

  /// <summary>Gets the namespace associated with a particular prefix for this `System.Xml.Linq.XElement`.</summary>
  /// <param name="prefix">A string that contains the namespace prefix to look up.</param>
  /// <returns>An `System.Xml.Linq.XNamespace` for the namespace associated with the prefix for this `System.Xml.Linq.XElement`.</returns>
  public XNamespace GetNamespaceOfPrefix(string prefix);

  /// <summary>Gets the prefix associated with a namespace for this `System.Xml.Linq.XElement`.</summary>
  /// <param name="ns">An `System.Xml.Linq.XNamespace` to look up.</param>
  /// <returns>A `System.String` that contains the namespace prefix.</returns>
  public string GetPrefixOfNamespace(XNamespace ns);

  /// <summary>Creates a new `System.Xml.Linq.XElement` instance by using the specified stream.</summary>
  /// <param name="stream">The stream that contains the XML data.</param>
  /// <returns>An `System.Xml.Linq.XElement` object used to read the data that is contained in the stream.</returns>
  public static XElement Load(Stream stream);

  /// <summary>Creates a new `System.Xml.Linq.XElement` instance by using the specified stream, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="stream">The stream containing the XML data.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` object that specifies whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XElement` object used to read the data that the stream contains.</returns>
  public static XElement Load(Stream stream, LoadOptions options);

  /// <summary>Loads an `System.Xml.Linq.XElement` from a `System.IO.TextReader`.</summary>
  /// <param name="textReader">A `System.IO.TextReader` that will be read for the `System.Xml.Linq.XElement` content.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the XML that was read from the specified `System.IO.TextReader`.</returns>
  public static XElement Load(TextReader textReader);

  /// <summary>Loads an `System.Xml.Linq.XElement` from a `System.IO.TextReader`, optionally preserving white space and retaining line information.</summary>
  /// <param name="textReader">A `System.IO.TextReader` that will be read for the `System.Xml.Linq.XElement` content.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the XML that was read from the specified `System.IO.TextReader`.</returns>
  public static XElement Load(TextReader textReader, LoadOptions options);

  /// <summary>Loads an `System.Xml.Linq.XElement` from a file.</summary>
  /// <param name="uri">A URI string referencing the file to load into a new `System.Xml.Linq.XElement`.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the contents of the specified file.</returns>
  public static XElement Load(string uri);

  /// <summary>Loads an `System.Xml.Linq.XElement` from a file, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="uri">A URI string referencing the file to load into an `System.Xml.Linq.XElement`.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the contents of the specified file.</returns>
  public static XElement Load(string uri, LoadOptions options);

  /// <summary>Loads an `System.Xml.Linq.XElement` from an `System.Xml.XmlReader`.</summary>
  /// <param name="reader">A `System.Xml.XmlReader` that will be read for the content of the `System.Xml.Linq.XElement`.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the XML that was read from the specified `System.Xml.XmlReader`.</returns>
  public static XElement Load(XmlReader reader);

  /// <summary>Loads an `System.Xml.Linq.XElement` from an `System.Xml.XmlReader`, optionally preserving white space, setting the base URI, and retaining line information.</summary>
  /// <param name="reader">A `System.Xml.XmlReader` that will be read for the content of the `System.Xml.Linq.XElement`.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XElement` that contains the XML that was read from the specified `System.Xml.XmlReader`.</returns>
  public static XElement Load(XmlReader reader, LoadOptions options);

  /// <summary>Asynchronously creates a new `System.Xml.Linq.XElement` and initializes its underlying XML tree using the specified stream, optionally preserving white space.</summary>
  /// <param name="stream">The stream containing the raw XML to read.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify the load options to parse the XML.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new `System.Xml.Linq.XElement` containing the contents of the specified stream.</returns>
  public static Task<XElement> LoadAsync(Stream stream, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Asynchronously creates a new `System.Xml.Linq.XElement` and initializes its underlying XML tree using the specified text reader, optionally preserving white space.</summary>
  /// <param name="textReader">A reader containing the raw XML to read.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify the load options to parse the XML.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new `System.Xml.Linq.XElement` containing the contents of the specified reader.</returns>
  public static Task<XElement> LoadAsync(TextReader textReader, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Asynchronously creates a new `System.Xml.Linq.XElement` and initializes its underlying XML tree using the specified XML reader, optionally preserving white space.</summary>
  /// <param name="reader">A reader containing the XML to be read.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify the load options to parse the XML.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new `System.Xml.Linq.XElement` containing the contents of the specified reader.</returns>
  public static Task<XElement> LoadAsync(XmlReader reader, LoadOptions options, CancellationToken cancellationToken);

  /// <summary>Load an `System.Xml.Linq.XElement` from a string that contains XML.</summary>
  /// <param name="text">A `System.String` that contains XML.</param>
  /// <returns>An `System.Xml.Linq.XElement` populated from the string that contains XML.</returns>
  public static XElement Parse(string text);

  /// <summary>Load an `System.Xml.Linq.XElement` from a string that contains XML, optionally preserving white space and retaining line information.</summary>
  /// <param name="text">A `System.String` that contains XML.</param>
  /// <param name="options">A `System.Xml.Linq.LoadOptions` that specifies white space behavior, and whether to load base URI and line information.</param>
  /// <returns>An `System.Xml.Linq.XElement` populated from the string that contains XML.</returns>
  public static XElement Parse(string text, LoadOptions options);

  /// <summary>Removes nodes and attributes from this `System.Xml.Linq.XElement`.</summary>
  public void RemoveAll();

  /// <summary>Removes the attributes of this `System.Xml.Linq.XElement`.</summary>
  public void RemoveAttributes();

  /// <summary>Replaces the child nodes and the attributes of this element with the specified content.</summary>
  /// <param name="content">The content that will replace the child nodes and attributes of this element.</param>
  public void ReplaceAll(object content);

  /// <summary>Replaces the child nodes and the attributes of this element with the specified content.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  public void ReplaceAll(params object[] content);

  /// <summary>Replaces the attributes of this element with the specified content.</summary>
  /// <param name="content">The content that will replace the attributes of this element.</param>
  public void ReplaceAttributes(object content);

  /// <summary>Replaces the attributes of this element with the specified content.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  public void ReplaceAttributes(params object[] content);

  /// <summary>Outputs this `System.Xml.Linq.XElement` to the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XElement` to.</param>
  public void Save(Stream stream);

  /// <summary>Outputs this `System.Xml.Linq.XElement` to the specified `System.IO.Stream`, optionally specifying formatting behavior.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XElement` to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` object that specifies formatting behavior.</param>
  public void Save(Stream stream, SaveOptions options);

  /// <summary>Serialize this element to a `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">A `System.IO.TextWriter` that the `System.Xml.Linq.XElement` will be written to.</param>
  public void Save(TextWriter textWriter);

  /// <summary>Serialize this element to a `System.IO.TextWriter`, optionally disabling formatting.</summary>
  /// <param name="textWriter">The `System.IO.TextWriter` to output the XML to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(TextWriter textWriter, SaveOptions options);

  /// <summary>Serialize this element to a file.</summary>
  /// <param name="fileName">A `System.String` that contains the name of the file.</param>
  public void Save(string fileName);

  /// <summary>Serialize this element to a file, optionally disabling formatting.</summary>
  /// <param name="fileName">A `System.String` that contains the name of the file.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(string fileName, SaveOptions options);

  /// <summary>Serialize this element to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">A `System.Xml.XmlWriter` that the `System.Xml.Linq.XElement` will be written to.</param>
  public void Save(XmlWriter writer);

  /// <summary>Asynchronously outputs this `System.Xml.Linq.XElement` to a `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to output the XML to.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify the serialization options.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(Stream stream, SaveOptions options, CancellationToken cancellationToken);

  /// <summary>Asynchronously outputs this `System.Xml.Linq.XElement` to a `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">The writer to output the XML to.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify the serialization options.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(TextWriter textWriter, SaveOptions options, CancellationToken cancellationToken);

  /// <summary>Asynchronously outputs this `System.Xml.Linq.XElement` to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to output the XML to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous save operation.</returns>
  public Task SaveAsync(XmlWriter writer, CancellationToken cancellationToken);

  /// <summary>Sets the value of an attribute, adds an attribute, or removes an attribute.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the name of the attribute to change.</param>
  /// <param name="value">The value to assign to the attribute. The attribute is removed if the value is `null`. Otherwise, the value is converted to its string representation and assigned to the `System.Xml.Linq.XAttribute.Value` property of the attribute.</param>
  /// <exception cref="T:System.ArgumentException">The `value` is an instance of `System.Xml.Linq.XObject`.</exception>
  public void SetAttributeValue(XName name, object value);

  /// <summary>Sets the value of a child element, adds a child element, or removes a child element.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the name of the child element to change.</param>
  /// <param name="value">The value to assign to the child element. The child element is removed if the value is `null`. Otherwise, the value is converted to its string representation and assigned to the `System.Xml.Linq.XElement.Value` property of the child element.</param>
  /// <exception cref="T:System.ArgumentException">The `value` is an instance of `System.Xml.Linq.XObject`.</exception>
  public void SetElementValue(XName name, object value);

  /// <summary>Sets the value of this element.</summary>
  /// <param name="value">The value to assign to this element. The value is converted to its string representation and assigned to the `System.Xml.Linq.XElement.Value` property.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `value` is an `System.Xml.Linq.XObject`.</exception>
  public void SetValue(object value);

  /// <summary>Write this element to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Asynchronously writes this `System.Xml.Linq.XElement` to the specified writer.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XElement` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
