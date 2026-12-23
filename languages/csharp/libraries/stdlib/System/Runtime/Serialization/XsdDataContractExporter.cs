using System.Runtime.Serialization;

/// <summary>Allows the transformation of a set of .NET types that are used in data contracts into an XML schema file (.xsd).</summary>
public class XsdDataContractExporter {

  /// <summary>Gets or sets an `System.Runtime.Serialization.ExportOptions` that contains options that can be set for the export operation.</summary>
  /// <returns>An `System.Runtime.Serialization.ExportOptions` that contains options used to customize how types are exported to schemas.</returns>
  public ExportOptions Options { get; set; }

  /// <summary>Gets the collection of exported XML schemas.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaSet` that contains the schemas transformed from the set of common language runtime (CLR) types after calling the `erload:System.Runtime.Serialization.XsdDataContractExporter.Export` method.</returns>
  public XmlSchemaSet Schemas { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.XsdDataContractExporter` class.</summary>
  public XsdDataContractExporter();

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.XsdDataContractExporter` class with the specified set of schemas.</summary>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` that contains the schemas to be exported.</param>
  public XsdDataContractExporter(XmlSchemaSet schemas);

  /// <summary>Gets a value that indicates whether the set of .common language runtime (CLR) types contained in a set of assemblies can be exported.</summary>
  /// <param name="assemblies">A `System.Collections.Generic.ICollection` of `System.Reflection.Assembly` that contains the assemblies with the types to export.</param>
  /// <returns>`true` if the types can be exported; otherwise, `false`.</returns>
  public bool CanExport(ICollection<Assembly> assemblies);

  /// <summary>Gets a value that indicates whether the set of .common language runtime (CLR) types contained in a `System.Collections.Generic.ICollection` can be exported.</summary>
  /// <param name="types">A `System.Collections.Generic.ICollection` that contains the specified types to export.</param>
  /// <returns>`true` if the types can be exported; otherwise, `false`.</returns>
  public bool CanExport(ICollection<Type> types);

  /// <summary>Gets a value that indicates whether the specified common language runtime (CLR) type can be exported.</summary>
  /// <param name="type">The `System.Type` to export.</param>
  /// <returns>`true` if the type can be exported; otherwise, `false`.</returns>
  public bool CanExport(Type type);

  /// <summary>Transforms the types contained in the specified collection of assemblies.</summary>
  /// <param name="assemblies">A `System.Collections.Generic.ICollection` (of `System.Reflection.Assembly`) that contains the types to export.</param>
  /// <exception cref="T:System.ArgumentNullException">The `assemblies` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An `System.Reflection.Assembly` in the collection is `null`.</exception>
  public void Export(ICollection<Assembly> assemblies);

  /// <summary>Transforms the types contained in the `System.Collections.Generic.ICollection` passed to this method.</summary>
  /// <param name="types">A `System.Collections.Generic.ICollection` (of `System.Type`) that contains the types to export.</param>
  /// <exception cref="T:System.ArgumentNullException">The `types` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A type in the collection is `null`.</exception>
  public void Export(ICollection<Type> types);

  /// <summary>Transforms the specified .NET type into an XML schema definition language (XSD) schema.</summary>
  /// <param name="type">The `System.Type` to transform into an XML schema.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` argument is `null`.</exception>
  public void Export(Type type);

  /// <summary>Returns the top-level name and namespace for the `System.Type`.</summary>
  /// <param name="type">The `System.Type` to query.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` argument is `null`.</exception>
  /// <returns>The `System.Xml.XmlQualifiedName` that represents the top-level name and namespace for this `System.Type`, which is written to the stream when writing this object.</returns>
  public XmlQualifiedName GetRootElementName(Type type);

  /// <summary>Returns the XML schema type for the specified type.</summary>
  /// <param name="type">The type to return a schema for.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` argument is `null`.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` that contains the XML schema.</returns>
  public XmlSchemaType GetSchemaType(Type type);

  /// <summary>Returns the contract name and contract namespace for the `System.Type`.</summary>
  /// <param name="type">The `System.Type` that was exported.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` argument is `null`.</exception>
  /// <returns>An `System.Xml.XmlQualifiedName` that represents the contract name of the type and its namespace.</returns>
  public XmlQualifiedName GetSchemaTypeName(Type type);
}
