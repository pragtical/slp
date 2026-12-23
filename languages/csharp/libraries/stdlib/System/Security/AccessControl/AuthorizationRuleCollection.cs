using System.Security.AccessControl;

/// <summary>Represents a collection of `System.Security.AccessControl.AuthorizationRule` objects.</summary>
public class AuthorizationRuleCollection : ReadOnlyCollectionBase {

  /// <summary>Gets the `System.Security.AccessControl.AuthorizationRule` object at the specified index of the collection.</summary>
  /// <param name="index">The zero-based index of the `System.Security.AccessControl.AuthorizationRule` object to get.</param>
  /// <returns>The `System.Security.AccessControl.AuthorizationRule` object at the specified index.</returns>
  public AuthorizationRule Item { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.AuthorizationRuleCollection` class.</summary>
  public AuthorizationRuleCollection();

  /// <summary>Adds an `System.Security.AccessControl.AuthorizationRule` object to the collection.</summary>
  /// <param name="rule">The `System.Security.AccessControl.AuthorizationRule` object to add to the collection.</param>
  public void AddRule(AuthorizationRule rule);

  /// <summary>Copies the contents of the collection to an array.</summary>
  /// <param name="rules">An array to which to copy the contents of the collection.</param>
  /// <param name="index">The zero-based index from which to begin copying.</param>
  public void CopyTo(AuthorizationRule[] rules, int index);
}
