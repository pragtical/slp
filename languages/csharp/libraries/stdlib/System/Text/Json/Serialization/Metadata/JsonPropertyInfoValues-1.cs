using System.Text.Json.Serialization.Metadata;

/// <summary>Provides serialization metadata about a property or field.</summary>
public class JsonPropertyInfoValues<T> {

  /// <summary>Provides a `System.Reflection.ICustomAttributeProvider` factory that maps to `System.Text.Json.Serialization.Metadata.JsonPropertyInfo.AttributeProvider`.</summary>
  public Func<ICustomAttributeProvider> AttributeProviderFactory { get; set; }

  /// <summary>A `System.Text.Json.Serialization.JsonConverter` for the property or field, specified by `System.Text.Json.Serialization.JsonConverterAttribute`.</summary>
  public JsonConverter<T> Converter { get; set; }

  /// <summary>The declaring type of the property or field.</summary>
  public Type DeclaringType { get; set; }

  /// <summary>Provides a mechanism to get the property or field's value.</summary>
  public Func<object,T> Getter { get; set; }

  /// <summary>Whether the property was annotated with `System.Text.Json.Serialization.JsonIncludeAttribute`.</summary>
  public bool HasJsonInclude { get; set; }

  /// <summary>Specifies a condition for the member to be ignored.</summary>
  public Nullable<JsonIgnoreCondition> IgnoreCondition { get; set; }

  /// <summary>Whether the property was annotated with `System.Text.Json.Serialization.JsonExtensionDataAttribute`.</summary>
  public bool IsExtensionData { get; set; }

  /// <summary>If `true`, indicates that the member is a property, otherwise indicates the member is a field.</summary>
  public bool IsProperty { get; set; }

  /// <summary>Whether the property or field is public.</summary>
  public bool IsPublic { get; set; }

  /// <summary>Whether the property or field is a virtual property.</summary>
  public bool IsVirtual { get; set; }

  /// <summary>The name to be used when processing the property or field, specified by `System.Text.Json.Serialization.JsonPropertyNameAttribute`.</summary>
  public string JsonPropertyName { get; set; }

  /// <summary>If the property or field is a number, specifies how it should processed when serializing and deserializing.</summary>
  public Nullable<JsonNumberHandling> NumberHandling { get; set; }

  /// <summary>The name of the property or field.</summary>
  public string PropertyName { get; set; }

  /// <summary>The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` info for the property or field's type.</summary>
  public JsonTypeInfo PropertyTypeInfo { get; set; }

  /// <summary>Provides a mechanism to set the property or field's value.</summary>
  public Action<object,T> Setter { get; set; }

  /// <summary>Call `new JsonPropertyInfoValues()`.</summary>
  public JsonPropertyInfoValues();
}
