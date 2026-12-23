using System.Dynamic;

/// <summary>Represents a dynamic object, that can have its operations bound at runtime.</summary>
public interface IDynamicMetaObjectProvider {

  /// <summary>Returns the `System.Dynamic.DynamicMetaObject` responsible for binding operations performed on this object.</summary>
  /// <param name="parameter">The expression tree representation of the runtime value.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` to bind this object.</returns>
  public DynamicMetaObject GetMetaObject(Expression parameter);
}
