using System.Security;

/// <summary>Defines methods implemented by permission types.</summary>
public interface IPermission {

  /// <summary>Creates and returns an identical copy of the current permission.</summary>
  /// <returns>A copy of the current permission.</returns>
  public IPermission Copy();

  /// <summary>Throws a `System.Security.SecurityException` at run time if the security requirement is not met.</summary>
  public void Demand();

  /// <summary>Creates and returns a permission that is the intersection of the current permission and the specified permission.</summary>
  /// <param name="target">A permission to intersect with the current permission. It must be of the same type as the current permission.</param>
  /// <exception cref="T:System.ArgumentException">The `target` parameter is not `null` and is not an instance of the same class as the current permission.</exception>
  /// <returns>A new permission that represents the intersection of the current permission and the specified permission. This new permission is `null` if the intersection is empty.</returns>
  public IPermission Intersect(IPermission target);

  /// <summary>Determines whether the current permission is a subset of the specified permission.</summary>
  /// <param name="target">A permission that is to be tested for the subset relationship. This permission must be of the same type as the current permission.</param>
  /// <exception cref="T:System.ArgumentException">The `target` parameter is not `null` and is not of the same type as the current permission.</exception>
  /// <returns>`true` if the current permission is a subset of the specified permission; otherwise, `false`.</returns>
  public bool IsSubsetOf(IPermission target);

  /// <summary>Creates a permission that is the union of the current permission and the specified permission.</summary>
  /// <param name="target">A permission to combine with the current permission. It must be of the same type as the current permission.</param>
  /// <exception cref="T:System.ArgumentException">The `target` parameter is not `null` and is not of the same type as the current permission.</exception>
  /// <returns>A new permission that represents the union of the current permission and the specified permission.</returns>
  public IPermission Union(IPermission target);
}
