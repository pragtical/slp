using System.Linq.Expressions;

/// <summary>Represents initializing members of a member of a newly created object.</summary>
public class MemberMemberBinding : MemberBinding {

  /// <summary>Gets the bindings that describe how to initialize the members of a member.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.MemberBinding` objects that describe how to initialize the members of the member.</returns>
  public ReadOnlyCollection<MemberBinding> Bindings { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="bindings">The `System.Linq.Expressions.MemberMemberBinding.Bindings` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MemberMemberBinding Update(IEnumerable<MemberBinding> bindings);
}
