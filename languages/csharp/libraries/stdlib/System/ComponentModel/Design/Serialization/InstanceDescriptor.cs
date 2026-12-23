using System.ComponentModel.Design.Serialization;

/// <summary>Provides the information necessary to create an instance of an object. This class cannot be inherited.</summary>
public class InstanceDescriptor {

  /// <summary>Gets the collection of arguments that can be used to reconstruct an instance of the object that this instance descriptor represents.</summary>
  /// <returns>An `System.Collections.ICollection` of arguments that can be used to create the object.</returns>
  public ICollection Arguments { get; }

  /// <summary>Gets a value indicating whether the contents of this `System.ComponentModel.Design.Serialization.InstanceDescriptor` completely identify the instance.</summary>
  /// <returns>`true` if the instance is completely described; otherwise, `false`.</returns>
  public bool IsComplete { get; }

  /// <summary>Gets the member information that describes the instance this descriptor is associated with.</summary>
  /// <returns>A `System.Reflection.MemberInfo` that describes the instance that this object is associated with.</returns>
  public MemberInfo MemberInfo { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.InstanceDescriptor` class using the specified member information and arguments.</summary>
  /// <param name="member">The member information for the descriptor. This can be a `System.Reflection.MethodInfo`, `System.Reflection.ConstructorInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`. If this is a `System.Reflection.MethodInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`, it must represent a `static` member.</param>
  /// <param name="arguments">The collection of arguments to pass to the member. This parameter can be `null` or an empty collection if there are no arguments. The collection can also consist of other instances of `System.ComponentModel.Design.Serialization.InstanceDescriptor`.</param>
  /// <exception cref="T:System.ArgumentException">`member` is of type `System.Reflection.MethodInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`, and it does not represent a `static` member. -or- `member` is of type `System.Reflection.PropertyInfo` and is not readable. -or- `member` is of type `System.Reflection.MethodInfo` or `System.Reflection.ConstructorInfo`, and the number of arguments in `arguments` does not match the signature of `member`. -or- `member` is of type `System.Reflection.ConstructorInfo` and represents a `static` member. -or- `member` is of type `System.Reflection.FieldInfo`, and the number of arguments in `arguments` is not zero.</exception>
  public InstanceDescriptor(MemberInfo member, ICollection arguments);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.InstanceDescriptor` class using the specified member information, arguments, and value indicating whether the specified information completely describes the instance.</summary>
  /// <param name="member">The member information for the descriptor. This can be a `System.Reflection.MethodInfo`, `System.Reflection.ConstructorInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`. If this is a `System.Reflection.MethodInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`, it must represent a `static` member.</param>
  /// <param name="arguments">The collection of arguments to pass to the member. This parameter can be `null` or an empty collection if there are no arguments. The collection can also consist of other instances of `System.ComponentModel.Design.Serialization.InstanceDescriptor`.</param>
  /// <param name="isComplete">`true` if the specified information completely describes the instance; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`member` is of type `System.Reflection.MethodInfo`, `System.Reflection.FieldInfo`, or `System.Reflection.PropertyInfo`, and it does not represent a `static` member `member` is of type `System.Reflection.PropertyInfo` and is not readable. `member` is of type `System.Reflection.MethodInfo` or `System.Reflection.ConstructorInfo` and the number of arguments in `arguments` does not match the signature of `member`. `member` is of type `System.Reflection.ConstructorInfo` and represents a `static` member `member` is of type `System.Reflection.FieldInfo`, and the number of arguments in `arguments` is not zero.</exception>
  public InstanceDescriptor(MemberInfo member, ICollection arguments, bool isComplete);

  /// <summary>Invokes this instance descriptor and returns the object the descriptor describes.</summary>
  /// <returns>The object this instance descriptor describes.</returns>
  public object Invoke();
}
