using System.Collections;

/// <summary>Supplies a hash code for an object, using a custom hash function.</summary>
public interface IHashCodeProvider {

  /// <summary>Returns a hash code for the specified object.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">The type of `obj` is a reference type and `obj` is `null`.</exception>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(object obj);
}
