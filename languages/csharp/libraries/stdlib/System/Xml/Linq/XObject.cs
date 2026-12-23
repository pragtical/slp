using System.Xml.Linq;

/// <summary>Represents a node or an attribute in an XML tree.</summary>
public class XObject {

  /// <summary>Gets the base URI for this `System.Xml.Linq.XObject`.</summary>
  /// <returns>A `System.String` that contains the base URI for this `System.Xml.Linq.XObject`.</returns>
  public string BaseUri { get; }

  /// <summary>Gets the `System.Xml.Linq.XDocument` for this `System.Xml.Linq.XObject`.</summary>
  /// <returns>The `System.Xml.Linq.XDocument` for this `System.Xml.Linq.XObject`.</returns>
  public XDocument Document { get; }

  /// <summary>Gets the node type for this `System.Xml.Linq.XObject`.</summary>
  /// <returns>The node type for this `System.Xml.Linq.XObject`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the parent `System.Xml.Linq.XElement` of this `System.Xml.Linq.XObject`.</summary>
  /// <returns>The parent `System.Xml.Linq.XElement` of this `System.Xml.Linq.XObject`.</returns>
  public XElement Parent { get; }

  /// <summary>Raised when this `System.Xml.Linq.XObject` or any of its descendants have changed.</summary>
  public event EventHandler<XObjectChangeEventArgs> Changed;

  /// <summary>Raised when this `System.Xml.Linq.XObject` or any of its descendants are about to change.</summary>
  public event EventHandler<XObjectChangeEventArgs> Changing;

  /// <summary>Adds an object to the annotation list of this `System.Xml.Linq.XObject`.</summary>
  /// <param name="annotation">An object that contains the annotation to add.</param>
  public void AddAnnotation(object annotation);

  /// <summary>Gets the first annotation object of the specified type from this `System.Xml.Linq.XObject`.</summary>
  /// <param name="type">The type of the annotation to retrieve.</param>
  /// <returns>The `System.Object` that contains the first annotation object that matches the specified type, or `null` if no annotation is of the specified type.</returns>
  public object Annotation(Type type);

  /// <summary>Gets a collection of annotations of the specified type for this `System.Xml.Linq.XObject`.</summary>
  /// <param name="type">The type of the annotations to retrieve.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Object` that contains the annotations that match the specified type for this `System.Xml.Linq.XObject`.</returns>
  public IEnumerable<object> Annotations(Type type);

  /// <summary>Gets a collection of annotations of the specified type for this `System.Xml.Linq.XObject`.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the annotations for this `System.Xml.Linq.XObject`.</returns>
  public IEnumerable<T> Annotations<T>();

  /// <summary>Gets the first annotation object of the specified type from this `System.Xml.Linq.XObject`.</summary>
  /// <returns>The first annotation object that matches the specified type, or `null` if no annotation is of the specified type.</returns>
  public T Annotation<T>();

  /// <summary>Removes the annotations of the specified type from this `System.Xml.Linq.XObject`.</summary>
  /// <param name="type">The type of annotations to remove.</param>
  public void RemoveAnnotations(Type type);

  /// <summary>Removes the annotations of the specified type from this `System.Xml.Linq.XObject`.</summary>
  public void RemoveAnnotations<T>();
}
