using System.Linq.Expressions;

/// <summary>Provides the base class from which the classes that represent bindings that are used to initialize members of a newly created object derive.</summary>
public class MemberBinding {

  /// <summary>Gets the type of binding that is represented.</summary>
  /// <returns>One of the `System.Linq.Expressions.MemberBindingType` values.</returns>
  public MemberBindingType BindingType { get; }

  /// <summary>Gets the field or property to be initialized.</summary>
  /// <returns>The `System.Reflection.MemberInfo` that represents the field or property to be initialized.</returns>
  public MemberInfo Member { get; }

  /// <summary>Returns a textual representation of the `System.Linq.Expressions.MemberBinding`.</summary>
  /// <returns>A textual representation of the `System.Linq.Expressions.MemberBinding`.</returns>
  public string ToString();
}
