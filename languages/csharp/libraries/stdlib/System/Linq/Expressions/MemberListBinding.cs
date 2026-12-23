using System.Linq.Expressions;

/// <summary>Represents initializing the elements of a collection member of a newly created object.</summary>
public class MemberListBinding : MemberBinding {

  /// <summary>Gets the element initializers for initializing a collection member of a newly created object.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.ElementInit` objects to initialize a collection member with.</returns>
  public ReadOnlyCollection<ElementInit> Initializers { get; }

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="initializers">The `System.Linq.Expressions.MemberListBinding.Initializers` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public MemberListBinding Update(IEnumerable<ElementInit> initializers);
}
