using System.ComponentModel.Design.Serialization;

/// <summary>Indicates the base serializer to use for a root designer object. This class cannot be inherited.</summary>
public class RootDesignerSerializerAttribute : Attribute {

  /// <summary>Gets a value indicating whether the root serializer supports reloading of the design document without first disposing the designer host.</summary>
  /// <returns>`true` if the root serializer supports reloading; otherwise, `false`.</returns>
  public bool Reloadable { get; }

  /// <summary>Gets the fully qualified type name of the base type of the serializer.</summary>
  /// <returns>The name of the base type of the serializer.</returns>
  public string SerializerBaseTypeName { get; }

  /// <summary>Gets the fully qualified type name of the serializer.</summary>
  /// <returns>The name of the type of the serializer.</returns>
  public string SerializerTypeName { get; }

  /// <summary>Gets a unique ID for this attribute type.</summary>
  /// <returns>An object containing a unique ID for this attribute type.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.RootDesignerSerializerAttribute` class using the specified attributes.</summary>
  /// <param name="serializerTypeName">The fully qualified name of the data type of the serializer.</param>
  /// <param name="baseSerializerTypeName">The name of the base type of the serializer. A class can include multiple serializers as they all have different base types.</param>
  /// <param name="reloadable">`true` if this serializer supports dynamic reloading of the document; otherwise, `false`.</param>
  public RootDesignerSerializerAttribute(string serializerTypeName, string baseSerializerTypeName, bool reloadable);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.RootDesignerSerializerAttribute` class using the specified attributes.</summary>
  /// <param name="serializerTypeName">The fully qualified name of the data type of the serializer.</param>
  /// <param name="baseSerializerType">The name of the base type of the serializer. A class can include multiple serializers, as they all have different base types.</param>
  /// <param name="reloadable">`true` if this serializer supports dynamic reloading of the document; otherwise, `false`.</param>
  public RootDesignerSerializerAttribute(string serializerTypeName, Type baseSerializerType, bool reloadable);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.RootDesignerSerializerAttribute` class using the specified attributes.</summary>
  /// <param name="serializerType">The data type of the serializer.</param>
  /// <param name="baseSerializerType">The base type of the serializer. A class can include multiple serializers as they all have different base types.</param>
  /// <param name="reloadable">`true` if this serializer supports dynamic reloading of the document; otherwise, `false`.</param>
  public RootDesignerSerializerAttribute(Type serializerType, Type baseSerializerType, bool reloadable);
}
