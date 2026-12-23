using System.Runtime.Serialization.Formatters;

/// <summary>Allows access to field names and field types of objects that support the `System.Runtime.Serialization.ISerializable` interface.</summary>
public interface IFieldInfo {

  /// <summary>Gets or sets the field names of serialized objects.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The field names of serialized objects.</returns>
  public string[] FieldNames { get; set; }

  /// <summary>Gets or sets the field types of the serialized objects.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The field types of the serialized objects.</returns>
  public Type[] FieldTypes { get; set; }
}
