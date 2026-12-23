using System.Globalization;

/// <summary>Contains information about the country/region.</summary>
public class RegionInfo {

  /// <summary>Gets the name, in English, of the currency used in the country/region.</summary>
  /// <returns>The name, in English, of the currency used in the country/region.</returns>
  public string CurrencyEnglishName { get; }

  /// <summary>Gets the name of the currency used in the country/region, formatted in the native language of the country/region.</summary>
  /// <returns>The native name of the currency used in the country/region, formatted in the language associated with the ISO 3166 country/region code.</returns>
  public string CurrencyNativeName { get; }

  /// <summary>Gets the currency symbol associated with the country/region.</summary>
  /// <returns>The currency symbol associated with the country/region.</returns>
  public string CurrencySymbol { get; }

  /// <summary>Gets the `System.Globalization.RegionInfo` that represents the country/region used by the current thread.</summary>
  /// <returns>The `System.Globalization.RegionInfo` that represents the country/region used by the current thread.</returns>
  public static RegionInfo CurrentRegion { get; }

  /// <summary>Gets the full name of the country/region in the language of the localized version of .NET.</summary>
  /// <returns>The full name of the country/region in the language of the localized version of .NET.</returns>
  public string DisplayName { get; }

  /// <summary>Gets the full name of the country/region in English.</summary>
  /// <returns>The full name of the country/region in English.</returns>
  public string EnglishName { get; }

  /// <summary>Gets a unique identification number for a geographical region, country, city, or location.</summary>
  /// <returns>A 32-bit signed number that uniquely identifies a geographical location.</returns>
  public int GeoId { get; }

  /// <summary>Gets a value indicating whether the country/region uses the metric system for measurements.</summary>
  /// <returns>`true` if the country/region uses the metric system for measurements; otherwise, `false`.</returns>
  public bool IsMetric { get; }

  /// <summary>Gets the three-character ISO 4217 currency symbol associated with the country/region.</summary>
  /// <returns>The three-character ISO 4217 currency symbol associated with the country/region.</returns>
  public string ISOCurrencySymbol { get; }

  /// <summary>Gets the name or ISO 3166 two-letter country/region code for the current `System.Globalization.RegionInfo` object.</summary>
  /// <returns>The value specified by the `name` parameter of the `System.Globalization.RegionInfo.#ctor(System.String)` constructor. The return value is in uppercase. -or- The two-letter code defined in ISO 3166 for the country/region specified by the `culture` parameter of the `System.Globalization.RegionInfo.#ctor(System.Int32)` constructor. The return value is in uppercase.</returns>
  public string Name { get; }

  /// <summary>Gets the name of a country/region formatted in the native language of the country/region.</summary>
  /// <returns>The native name of the country/region formatted in the language associated with the ISO 3166 country/region code.</returns>
  public string NativeName { get; }

  /// <summary>Gets the three-letter code defined in ISO 3166 for the country/region.</summary>
  /// <returns>The three-letter code defined in ISO 3166 for the country/region.</returns>
  public string ThreeLetterISORegionName { get; }

  /// <summary>Gets the three-letter code assigned by Windows to the country/region represented by this `System.Globalization.RegionInfo`.</summary>
  /// <returns>The three-letter code assigned by Windows to the country/region represented by this `System.Globalization.RegionInfo`.</returns>
  public string ThreeLetterWindowsRegionName { get; }

  /// <summary>Gets the two-letter code defined in ISO 3166 for the country/region.</summary>
  /// <returns>The two-letter code defined in ISO 3166 for the country/region.</returns>
  public string TwoLetterISORegionName { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.RegionInfo` class based on the country/region associated with the specified culture identifier.</summary>
  /// <param name="culture">A culture identifier.</param>
  /// <exception cref="T:System.ArgumentException">`culture` specifies either an invariant, custom, or neutral culture. -or- .NET 6+ only: Globalization-invariant mode is enabled in the environment.</exception>
  public RegionInfo(int culture);

  /// <summary>Initializes a new instance of the `System.Globalization.RegionInfo` class based on the country/region or specific culture, specified by name.</summary>
  /// <param name="name">A string that contains a two-letter code defined in ISO 3166 for country/region. -or- A string that contains the culture name for a specific culture, custom culture, or Windows-only culture. If the culture name is not in RFC 4646 format, your application should specify the entire culture name instead of just the country/region.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid country/region name or specific culture name. -or- .NET 6+ only: Globalization-invariant mode is enabled in the environment.</exception>
  public RegionInfo(string name);

  /// <summary>Determines whether the specified object is the same instance as the current `System.Globalization.RegionInfo`.</summary>
  /// <param name="value">The object to compare with the current `System.Globalization.RegionInfo`.</param>
  /// <returns>`true` if the `value` parameter is a `System.Globalization.RegionInfo` object and its `System.Globalization.RegionInfo.Name` property is the same as the `System.Globalization.RegionInfo.Name` property of the current `System.Globalization.RegionInfo` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Serves as a hash function for the current `System.Globalization.RegionInfo`, suitable for hashing algorithms and data structures, such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Globalization.RegionInfo`.</returns>
  public int GetHashCode();

  /// <summary>Returns a string containing the culture name or ISO 3166 two-letter country/region codes specified for the current `System.Globalization.RegionInfo`.</summary>
  /// <returns>A string containing the culture name or ISO 3166 two-letter country/region codes defined for the current `System.Globalization.RegionInfo`.</returns>
  public string ToString();
}
