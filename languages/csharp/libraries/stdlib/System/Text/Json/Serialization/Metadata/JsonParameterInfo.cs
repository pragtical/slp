using System.Text.Json.Serialization.Metadata;

/// <summary>Provides JSON serialization-related metadata about a constructor parameter.</summary>
public class JsonParameterInfo {

  /// <summary>Gets the declaring type of the constructor.</summary>
  public Type DeclaringType { get; }

  /// <summary>Gets a custom attribute provider for the current parameter.</summary>
  public ICustomAttributeProvider AttributeProvider { get; }

  /// <summary>Gets a value indicating the default value if the parameter has a default value.</summary>
  public object DefaultValue { get; }

  /// <summary>Gets a value indicating whether the parameter has a default value.</summary>
  public bool HasDefaultValue { get; }

  /// <summary>Gets a value indicating whether the constructor parameter is annotated as nullable.</summary>
  public bool IsNullable { get; }

  /// <summary>Gets a value indicating whether the parameter represents a required or init-only member initializer.</summary>
  public bool IsMemberInitializer { get; }

  /// <summary>Gets the name of the parameter.</summary>
  public string Name { get; }

  /// <summary>Gets the type of this parameter.</summary>
  public Type ParameterType { get; }

  /// <summary>Gets the zero-based position of the parameter in the formal parameter list.</summary>
  public int Position { get; }
}
