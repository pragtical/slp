using System.Net;

/// <summary>Provides a container for a collection of `System.Net.CookieCollection` objects.</summary>
public class CookieContainer {

  /// <summary>Represents the default maximum size, in bytes, of the `System.Net.Cookie` instances that the `System.Net.CookieContainer` can hold. This field is constant.</summary>
  public const int DefaultCookieLengthLimit;

  /// <summary>Represents the default maximum number of `System.Net.Cookie` instances that the `System.Net.CookieContainer` can hold. This field is constant.</summary>
  public const int DefaultCookieLimit;

  /// <summary>Represents the default maximum number of `System.Net.Cookie` instances that the `System.Net.CookieContainer` can reference per domain. This field is constant.</summary>
  public const int DefaultPerDomainCookieLimit;

  /// <summary>Gets or sets the number of `System.Net.Cookie` instances that a `System.Net.CookieContainer` can hold.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The capacity to set is less than or equal to zero or (value is less than `System.Net.CookieContainer.PerDomainCapacity` and `System.Net.CookieContainer.PerDomainCapacity` is not equal to `System.Int32.MaxValue`).</exception>
  /// <returns>The number of `System.Net.Cookie` instances that a `System.Net.CookieContainer` can hold. This is a hard limit and cannot be exceeded by adding a `System.Net.Cookie`.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of `System.Net.Cookie` instances that a `System.Net.CookieContainer` currently holds.</summary>
  /// <returns>The number of `System.Net.Cookie` instances that a `System.Net.CookieContainer` currently holds. This is the total of `System.Net.Cookie` instances in all domains.</returns>
  public int Count { get; }

  /// <summary>Represents the maximum allowed length of a `System.Net.Cookie`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The size to set is less than or equal to zero.</exception>
  /// <returns>The maximum allowed length, in bytes, of a `System.Net.Cookie`.</returns>
  public int MaxCookieSize { get; set; }

  /// <summary>Gets or sets the number of `System.Net.Cookie` instances that a `System.Net.CookieContainer` can hold per domain.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value to set is less than or equal to zero. -or- The value to set is greater than the maximum allowable number of cookies instances, 300, and is not equal to `System.Int32.MaxValue`.</exception>
  /// <returns>The number of `System.Net.Cookie` instances that are allowed per domain.</returns>
  public int PerDomainCapacity { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.CookieContainer` class.</summary>
  public CookieContainer();

  /// <summary>Initializes a new instance of the `System.Net.CookieContainer` class with a specified value for the number of `System.Net.Cookie` instances that the container can hold.</summary>
  /// <param name="capacity">The number of `System.Net.Cookie` instances that the `System.Net.CookieContainer` can hold.</param>
  /// <exception cref="T:System.ArgumentException">`capacity` is less than or equal to zero.</exception>
  public CookieContainer(int capacity);

  /// <summary>Initializes a new instance of the `System.Net.CookieContainer` class with specific properties.</summary>
  /// <param name="capacity">The number of `System.Net.Cookie` instances that the `System.Net.CookieContainer` can hold.</param>
  /// <param name="perDomainCapacity">The number of `System.Net.Cookie` instances per domain.</param>
  /// <param name="maxCookieSize">The maximum size in bytes for any single `System.Net.Cookie` in a `System.Net.CookieContainer`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`perDomainCapacity` is not equal to `System.Int32.MaxValue`. and `perDomainCapacity` is less than or equal to zero or greater than `capacity`.</exception>
  /// <exception cref="T:System.ArgumentException">`maxCookieSize` is less than or equal to zero.</exception>
  public CookieContainer(int capacity, int perDomainCapacity, int maxCookieSize);

  /// <summary>Adds a `System.Net.Cookie` to a `System.Net.CookieContainer`. This method uses the domain from the `System.Net.Cookie` to determine which domain collection to associate the `System.Net.Cookie` with.</summary>
  /// <param name="cookie">The `System.Net.Cookie` to be added to the `System.Net.CookieContainer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookie` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The domain for `cookie` is `null` or the empty string ("").</exception>
  /// <exception cref="T:System.Net.CookieException">`cookie` is larger than `maxCookieSize`. -or- the domain for `cookie` is not a valid URI.</exception>
  public void Add(Cookie cookie);

  /// <summary>Adds the contents of a `System.Net.CookieCollection` to the `System.Net.CookieContainer`.</summary>
  /// <param name="cookies">The `System.Net.CookieCollection` to be added to the `System.Net.CookieContainer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookies` is `null`.</exception>
  public void Add(CookieCollection cookies);

  /// <summary>Adds a `System.Net.Cookie` to the `System.Net.CookieContainer` for a particular URI.</summary>
  /// <param name="uri">The URI of the `System.Net.Cookie` to be added to the `System.Net.CookieContainer`.</param>
  /// <param name="cookie">The `System.Net.Cookie` to be added to the `System.Net.CookieContainer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null` or `cookie` is `null`.</exception>
  /// <exception cref="T:System.Net.CookieException">`cookie` is larger than `maxCookieSize`. -or- The domain for `cookie` is not a valid URI.</exception>
  public void Add(Uri uri, Cookie cookie);

  /// <summary>Adds the contents of a `System.Net.CookieCollection` to the `System.Net.CookieContainer` for a particular URI.</summary>
  /// <param name="uri">The URI of the `System.Net.CookieCollection` to be added to the `System.Net.CookieContainer`.</param>
  /// <param name="cookies">The `System.Net.CookieCollection` to be added to the `System.Net.CookieContainer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookies` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The domain for one of the cookies in `cookies` is `null`.</exception>
  /// <exception cref="T:System.Net.CookieException">One of the cookies in `cookies` contains an invalid domain.</exception>
  public void Add(Uri uri, CookieCollection cookies);

  /// <summary>Gets a `System.Net.CookieCollection` that contains all of the `System.Net.Cookie` instances in the container.</summary>
  /// <returns>A `System.Net.CookieCollection` that contains all of the `System.Net.Cookie` instances in the container.</returns>
  public CookieCollection GetAllCookies();

  /// <summary>Gets the HTTP cookie header that contains the HTTP cookies that represent the `System.Net.Cookie` instances that are associated with a specific URI.</summary>
  /// <param name="uri">The URI of the `System.Net.Cookie` instances desired.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <returns>An HTTP cookie header, with strings representing `System.Net.Cookie` instances delimited by semicolons.</returns>
  public string GetCookieHeader(Uri uri);

  /// <summary>Gets a `System.Net.CookieCollection` that contains the `System.Net.Cookie` instances that are associated with a specific URI.</summary>
  /// <param name="uri">The URI of the `System.Net.Cookie` instances desired.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <returns>A `System.Net.CookieCollection` that contains the `System.Net.Cookie` instances that are associated with a specific URI.</returns>
  public CookieCollection GetCookies(Uri uri);

  /// <summary>Adds `System.Net.Cookie` instances for one or more cookies from an HTTP cookie header to the `System.Net.CookieContainer` for a specific URI.</summary>
  /// <param name="uri">The URI of the `System.Net.CookieCollection`.</param>
  /// <param name="cookieHeader">The contents of an HTTP set-cookie header as returned by a HTTP server, with `System.Net.Cookie` instances delimited by commas.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` or `cookieHeader` is `null`.</exception>
  /// <exception cref="T:System.Net.CookieException">One of the cookies is invalid. -or- An error occurred while adding one of the cookies to the container.</exception>
  public void SetCookies(Uri uri, string cookieHeader);
}
