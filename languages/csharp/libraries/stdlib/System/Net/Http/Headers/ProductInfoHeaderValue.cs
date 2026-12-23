using System.Net.Http.Headers;

/// <summary>Represents a value that can either be a product or a comment in a User-Agent header.</summary>
public class ProductInfoHeaderValue {

  /// <summary>Gets the comment from the `System.Net.Http.Headers.ProductInfoHeaderValue` object.</summary>
  /// <returns>The comment value this `System.Net.Http.Headers.ProductInfoHeaderValue`.</returns>
  public string Comment { get; }

  /// <summary>Gets the product from the `System.Net.Http.Headers.ProductInfoHeaderValue` object.</summary>
  /// <returns>The product value from this `System.Net.Http.Headers.ProductInfoHeaderValue`.</returns>
  public ProductHeaderValue Product { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ProductInfoHeaderValue` class.</summary>
  /// <param name="product">A `System.Net.Http.Headers.ProductHeaderValue` object used to initialize the new instance.</param>
  public ProductInfoHeaderValue(ProductHeaderValue product);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ProductInfoHeaderValue` class.</summary>
  /// <param name="comment">A comment value.</param>
  public ProductInfoHeaderValue(string comment);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ProductInfoHeaderValue` class.</summary>
  /// <param name="productName">The product name value.</param>
  /// <param name="productVersion">The product version value.</param>
  public ProductInfoHeaderValue(string productName, string productVersion);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.ProductInfoHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.ProductInfoHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.ProductInfoHeaderValue` instance.</summary>
  /// <param name="input">A string that represents product info header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid product info header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.ProductInfoHeaderValue` instance.</returns>
  public static ProductInfoHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.ProductInfoHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.ProductInfoHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.ProductInfoHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.ProductInfoHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out ProductInfoHeaderValue parsedValue);
}
