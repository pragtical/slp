using System.Linq.Expressions;

/// <summary>Describes the binding types that are used in `System.Linq.Expressions.MemberInitExpression` objects.</summary>
public enum MemberBindingType {

  /// <summary>A binding that represents initializing a member with the value of an expression.</summary>
  Assignment,

  /// <summary>A binding that represents recursively initializing members of a member.</summary>
  MemberBinding,

  /// <summary>A binding that represents initializing a member of type `System.Collections.IList` or `System.Collections.Generic.ICollection` from a list of elements.</summary>
  ListBinding,
}
