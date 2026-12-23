using System.Net.Http.Headers;

/// <summary>Represents a product token value in a User-Agent header.</summary>
public class ProductHeaderValue {

  /// <summary>Gets the name of the product token.</summary>
  /// <returns>The name of the product token.</returns>
  public string Name { get; }

  /// <summary>Gets the version of the product token.</summary>
  /// <returns>The version of the product token.</returns>
  public string Version { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ProductHeaderValue` class.</summary>
  /// <param name="name">The product name.</param>
  public ProductHeaderValue(string name);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ProductHeaderValue` class.</summary>
  /// <param name="name">The product name value.</param>
  /// <param name="version">The product version value.</param>
  public ProductHeaderValue(string name, string version);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.ProductHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.ProductHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.ProductHeaderValue` instance.</summary>
  /// <param name="input">A string that represents product header value information.</param>
  /// <returns>A `System.Net.Http.Headers.ProductHeaderValue` instance.</returns>
  public static ProductHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.ProductHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.ProductHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.ProductHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.ProductHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out ProductHeaderValue parsedValue);
}
