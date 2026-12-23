using System.Reflection.Metadata;

/// <summary>Use `HandleComparer` from `System.Reflection.Metadata.HandleComparer`.</summary>
public class HandleComparer {

  /// <summary>Access the `HandleComparer` property `HandleComparer.Default`.</summary>
  public static HandleComparer Default { get; }

  /// <summary>Compares two entity handles.</summary>
  /// <param name="x">The first entity handle to compare.</param>
  /// <param name="y">The second entity handle to compare.</param>
  /// <returns>Zero if the two entity handles are equal, and a non-zero value of they are not.</returns>
  public int Compare(EntityHandle x, EntityHandle y);

  /// <summary>Compares two handles.</summary>
  /// <param name="x">The first handle to compare.</param>
  /// <param name="y">The second handle to compare.</param>
  /// <returns>Zero if the two handles are equal, and a non-zero value if they are not.</returns>
  public int Compare(Handle x, Handle y);

  /// <summary>Determines whether the specified objects are equal.</summary>
  /// <param name="x">The first object of type `T` to compare.</param>
  /// <param name="y">The second object of type `T` to compare.</param>
  /// <returns>`true` if the specified objects are equal; otherwise, `false`.</returns>
  public bool Equals(EntityHandle x, EntityHandle y);

  /// <summary>Determines whether the specified objects are equal.</summary>
  /// <param name="x">The first object of type `T` to compare.</param>
  /// <param name="y">The second object of type `T` to compare.</param>
  /// <returns>`true` if the specified objects are equal; otherwise, `false`.</returns>
  public bool Equals(Handle x, Handle y);

  /// <summary>Returns a hash code for the specified object.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(EntityHandle obj);

  /// <summary>Returns a hash code for the specified object.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(Handle obj);
}
