using System.Text.Json.Serialization.Metadata;

/// <summary>Provides JSON serialization-related metadata about a property or field.</summary>
public class JsonPropertyInfo {

  /// <summary>Gets the constructor parameter associated with the current property.</summary>
  public JsonParameterInfo AssociatedParameter { get; }

  /// <summary>Gets or sets the custom attribute provider for the current property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public ICustomAttributeProvider AttributeProvider { get; set; }

  /// <summary>Gets or sets a custom converter override for the current property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public JsonConverter CustomConverter { get; set; }

  /// <summary>Gets the declaring type of the property.</summary>
  public Type DeclaringType { get; }

  /// <summary>Gets or sets a getter delegate for the property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public Func<object,object> Get { get; set; }

  /// <summary>Gets or sets a value that indicates whether the current property is a special extension data property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification. -or- The current `System.Text.Json.Serialization.Metadata.JsonPropertyInfo.PropertyType` is not valid for use with extension data.</exception>
  public bool IsExtensionData { get; set; }

  /// <summary>Gets or sets a value indicating whether the return type of the getter is annotated as nullable.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification. -or- The current `System.Text.Json.Serialization.Metadata.JsonPropertyInfo.PropertyType` is not a reference type or `System.Nullable`.</exception>
  public bool IsGetNullable { get; set; }

  /// <summary>Gets or sets a value that indicates whether the current property is required for deserialization to be successful.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public bool IsRequired { get; set; }

  /// <summary>Gets or sets a value indicating whether the input type of the setter is annotated as nullable.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification. -or- The current `System.Text.Json.Serialization.Metadata.JsonPropertyInfo.PropertyType` is not a reference type or `System.Nullable`.</exception>
  public bool IsSetNullable { get; set; }

  /// <summary>Gets or sets the JSON property name used when serializing the property.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public string Name { get; set; }

  /// <summary>Gets or sets the `System.Text.Json.Serialization.JsonNumberHandling` applied to the current property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public Nullable<JsonNumberHandling> NumberHandling { get; set; }

  /// <summary>Gets or sets a value indicating if the property or field should be replaced or populated during deserialization.</summary>
  public Nullable<JsonObjectCreationHandling> ObjectCreationHandling { get; set; }

  /// <summary>Gets the `System.Text.Json.JsonSerializerOptions` value associated with the current contract instance.</summary>
  public JsonSerializerOptions Options { get; }

  /// <summary>Gets or sets the serialization order for the current property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public int Order { get; set; }

  /// <summary>Gets the type of the current property.</summary>
  public Type PropertyType { get; }

  /// <summary>Gets or sets a setter delegate for the property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public Action<object,object> Set { get; set; }

  /// <summary>Gets or sets a predicate that determines whether the current property value should be serialized.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public Func<object,object,bool> ShouldSerialize { get; set; }
}
