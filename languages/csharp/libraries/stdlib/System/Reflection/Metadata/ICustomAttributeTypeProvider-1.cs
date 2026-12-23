using System.Reflection.Metadata;

/// <summary>Use `ICustomAttributeTypeProvider` from `System.Reflection.Metadata.ICustomAttributeTypeProvider`1`.</summary>
public interface ICustomAttributeTypeProvider<TType> {

  /// <summary>Gets the `TType` representation for `System.Type`.</summary>
  public TType GetSystemType();

  /// <summary>Gets the type symbol for the given serialized type name.</summary>
  /// <param name="name">The serialized type name in so-called "reflection notation" format (as understood by the `System.Type.GetType(System.String)` method.)</param>
  /// <exception cref="T:System.BadImageFormatException">The name is malformed.</exception>
  /// <returns>A `TType` instance.</returns>
  public TType GetTypeFromSerializedName(string name);

  /// <summary>Gets the underlying type of the given enum type symbol.</summary>
  /// <param name="type">An enum type.</param>
  /// <exception cref="T:System.BadImageFormatException">The given type symbol does not represent an enum.</exception>
  /// <returns>A type code that indicates the underlying type of the enumeration.</returns>
  public PrimitiveTypeCode GetUnderlyingEnumType(TType type);

  /// <summary>Verifies if the given type represents `System.Type`.</summary>
  /// <param name="type">The type to verify.</param>
  /// <returns>`true` if the given type is a `System.Type`, `false` otherwise.</returns>
  public bool IsSystemType(TType type);
}
