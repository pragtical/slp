using System.Net.Http.Headers;

/// <summary>Represents an entity-tag header value.</summary>
public class EntityTagHeaderValue {

  /// <summary>Gets the entity-tag header value.</summary>
  /// <returns>Returns `System.Net.Http.Headers.EntityTagHeaderValue`.</returns>
  public static EntityTagHeaderValue Any { get; }

  /// <summary>Gets whether the entity-tag is prefaced by a weakness indicator.</summary>
  /// <returns>`true` if the entity-tag is prefaced by a weakness indicator; otherwise, `false`.</returns>
  public bool IsWeak { get; }

  /// <summary>Gets the opaque quoted string.</summary>
  /// <returns>An opaque quoted string.</returns>
  public string Tag { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.EntityTagHeaderValue` class.</summary>
  /// <param name="tag">A string that contains an `System.Net.Http.Headers.EntityTagHeaderValue`.</param>
  public EntityTagHeaderValue(string tag);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.EntityTagHeaderValue` class.</summary>
  /// <param name="tag">A string that contains an `System.Net.Http.Headers.EntityTagHeaderValue`.</param>
  /// <param name="isWeak">A value that indicates if this entity-tag header is a weak validator. If the entity-tag header is weak validator, then `isWeak` should be set to `true`. If the entity-tag header is a strong validator, then `isWeak` should be set to `false`.</param>
  public EntityTagHeaderValue(string tag, bool isWeak);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.EntityTagHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.EntityTagHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.EntityTagHeaderValue` instance.</summary>
  /// <param name="input">A string that represents entity tag header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid entity tag header value information.</exception>
  /// <returns>An `System.Net.Http.Headers.EntityTagHeaderValue` instance.</returns>
  public static EntityTagHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.EntityTagHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.EntityTagHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.EntityTagHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.EntityTagHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out EntityTagHeaderValue parsedValue);
}
