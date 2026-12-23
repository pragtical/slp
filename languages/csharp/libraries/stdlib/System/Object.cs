/// <summary>Supports all classes in the .NET class hierarchy and provides low-level services to derived classes. This is the ultimate base class of all .NET classes; it is the root of the type hierarchy.</summary>
public class Object {

  /// <summary>Initializes a new instance of the `System.Object` class.</summary>
  public Object();

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified object instances are considered equal.</summary>
  /// <param name="objA">The first object to compare.</param>
  /// <param name="objB">The second object to compare.</param>
  /// <returns>`true` if the objects are considered equal; otherwise, `false`. If both `objA` and `objB` are null, the method returns `true`.</returns>
  public static bool Equals(object objA, object objB);

  /// <summary>Serves as the default hash function.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Gets the `System.Type` of the current instance.</summary>
  /// <returns>The exact runtime type of the current instance.</returns>
  public Type GetType();

  /// <summary>Determines whether the specified `System.Object` instances are the same instance.</summary>
  /// <param name="objA">The first object to compare.</param>
  /// <param name="objB">The second object to compare.</param>
  /// <returns>`true` if `objA` is the same instance as `objB` or if both are null; otherwise, `false`.</returns>
  public static bool ReferenceEquals(object objA, object objB);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
