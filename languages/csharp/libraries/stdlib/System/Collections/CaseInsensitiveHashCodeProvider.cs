using System.Collections;

/// <summary>Supplies a hash code for an object, using a hashing algorithm that ignores the case of strings.</summary>
public class CaseInsensitiveHashCodeProvider {

  /// <summary>Gets an instance of `System.Collections.CaseInsensitiveHashCodeProvider` that is associated with the `System.Threading.Thread.CurrentCulture` of the current thread and that is always available.</summary>
  /// <returns>An instance of `System.Collections.CaseInsensitiveHashCodeProvider` that is associated with the `System.Threading.Thread.CurrentCulture` of the current thread.</returns>
  public static CaseInsensitiveHashCodeProvider Default { get; }

  /// <summary>Gets an instance of `System.Collections.CaseInsensitiveHashCodeProvider` that is associated with `System.Globalization.CultureInfo.InvariantCulture` and that is always available.</summary>
  /// <returns>An instance of `System.Collections.CaseInsensitiveHashCodeProvider` that is associated with `System.Globalization.CultureInfo.InvariantCulture`.</returns>
  public static CaseInsensitiveHashCodeProvider DefaultInvariant { get; }

  /// <summary>Initializes a new instance of the `System.Collections.CaseInsensitiveHashCodeProvider` class using the `System.Threading.Thread.CurrentCulture` of the current thread.</summary>
  public CaseInsensitiveHashCodeProvider();

  /// <summary>Initializes a new instance of the `System.Collections.CaseInsensitiveHashCodeProvider` class using the specified `System.Globalization.CultureInfo`.</summary>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use for the new `System.Collections.CaseInsensitiveHashCodeProvider`.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  public CaseInsensitiveHashCodeProvider(CultureInfo culture);

  /// <summary>Returns a hash code for the given object, using a hashing algorithm that ignores the case of strings.</summary>
  /// <param name="obj">The `System.Object` for which a hash code is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  /// <returns>A hash code for the given object, using a hashing algorithm that ignores the case of strings.</returns>
  public int GetHashCode(object obj);
}
