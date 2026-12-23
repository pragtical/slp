using System.Reflection.Metadata;

/// <summary>Use `IConstructedTypeProvider` from `System.Reflection.Metadata.IConstructedTypeProvider`1`.</summary>
public interface IConstructedTypeProvider<TType> {

  /// <summary>Gets the type symbol for a generalized array of the given element type and shape.</summary>
  /// <param name="elementType">The type of the elements in the array.</param>
  /// <param name="shape">The shape (rank, sizes, and lower bounds) of the array.</param>
  public TType GetArrayType(TType elementType, ArrayShape shape);

  /// <summary>Gets the type symbol for a managed pointer to the given element type.</summary>
  public TType GetByReferenceType(TType elementType);

  /// <summary>Gets the type symbol for a generic instantiation of the given generic type with the given type arguments.</summary>
  public TType GetGenericInstantiation(TType genericType, ImmutableArray<TType> typeArguments);

  /// <summary>Gets the type symbol for an unmanaged pointer to the given element type.</summary>
  public TType GetPointerType(TType elementType);
}
