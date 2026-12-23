using System.Globalization;

/// <summary>Provides information about a specific culture (called a locale for unmanaged code development). The information includes the names for the culture, the writing system, the calendar used, the sort order of strings, and formatting for dates and numbers.</summary>
public class CultureInfo {

  /// <summary>Gets the default calendar used by the culture.</summary>
  /// <returns>A `System.Globalization.Calendar` that represents the default calendar used by the culture.</returns>
  public Calendar Calendar { get; }

  /// <summary>Gets the `System.Globalization.CompareInfo` that defines how to compare strings for the culture.</summary>
  /// <returns>The `System.Globalization.CompareInfo` that defines how to compare strings for the culture.</returns>
  public CompareInfo CompareInfo { get; }

  /// <summary>Gets the culture types that pertain to the current `System.Globalization.CultureInfo` object.</summary>
  /// <returns>A bitwise combination of one or more `System.Globalization.CultureTypes` values. There is no default value.</returns>
  public CultureTypes CultureTypes { get; }

  /// <summary>Gets or sets the `System.Globalization.CultureInfo` object that represents the culture used by the current thread and task-based asynchronous operations.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to `null`.</exception>
  /// <returns>The culture used by the current thread and task-based asynchronous operations.</returns>
  public static CultureInfo CurrentCulture { get; set; }

  /// <summary>Gets or sets the `System.Globalization.CultureInfo` object that represents the current user interface culture used by the Resource Manager to look up culture-specific resources at run time.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is set to a culture name that cannot be used to locate a resource file. Resource filenames can include only letters, numbers, hyphens, or underscores.</exception>
  /// <returns>The culture used by the Resource Manager to look up culture-specific resources at run time.</returns>
  public static CultureInfo CurrentUICulture { get; set; }

  /// <summary>Gets or sets a `System.Globalization.DateTimeFormatInfo` that defines the culturally appropriate format of displaying dates and times.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Globalization.CultureInfo.DateTimeFormat` property or any of the `System.Globalization.DateTimeFormatInfo` properties is set, and the `System.Globalization.CultureInfo` is read-only.</exception>
  /// <returns>A `System.Globalization.DateTimeFormatInfo` that defines the culturally appropriate format of displaying dates and times.</returns>
  public DateTimeFormatInfo DateTimeFormat { get; set; }

  /// <summary>Gets or sets the default culture for threads in the current application domain.</summary>
  /// <returns>The default culture for threads in the current application domain, or `null` if the current system culture is the default thread culture in the application domain.</returns>
  public static CultureInfo DefaultThreadCurrentCulture { get; set; }

  /// <summary>Gets or sets the default UI culture for threads in the current application domain.</summary>
  /// <exception cref="T:System.ArgumentException">In a set operation, the `System.Globalization.CultureInfo.Name` property value is invalid.</exception>
  /// <returns>The default UI culture for threads in the current application domain, or `null` if the current system UI culture is the default thread UI culture in the application domain.</returns>
  public static CultureInfo DefaultThreadCurrentUICulture { get; set; }

  /// <summary>Gets the full localized culture name.</summary>
  /// <returns>The full localized culture name in the format languagefull [country/regionfull], where languagefull is the full name of the language and country/regionfull is the full name of the country/region.</returns>
  public string DisplayName { get; }

  /// <summary>Gets the culture name in the format languagefull [country/regionfull] in English.</summary>
  /// <returns>The culture name in the format languagefull [country/regionfull] in English, where languagefull is the full name of the language and country/regionfull is the full name of the country/region.</returns>
  public string EnglishName { get; }

  /// <summary>Deprecated. Gets the RFC 4646 standard identification for a language.</summary>
  /// <returns>A string that is the RFC 4646 standard identification for a language.</returns>
  public string IetfLanguageTag { get; }

  /// <summary>Gets the `System.Globalization.CultureInfo` that represents the culture installed with the operating system.</summary>
  /// <returns>The `System.Globalization.CultureInfo` that represents the culture installed with the operating system.</returns>
  public static CultureInfo InstalledUICulture { get; }

  /// <summary>Gets the `System.Globalization.CultureInfo` object that is culture-independent (invariant).</summary>
  /// <returns>The object that is culture-independent (invariant).</returns>
  public static CultureInfo InvariantCulture { get; }

  /// <summary>Gets a value indicating whether the current `System.Globalization.CultureInfo` represents a neutral culture.</summary>
  /// <returns>`true` if the current `System.Globalization.CultureInfo` represents a neutral culture; otherwise, `false`.</returns>
  public bool IsNeutralCulture { get; }

  /// <summary>Gets a value indicating whether the current `System.Globalization.CultureInfo` is read-only.</summary>
  /// <returns>`true` if the current `System.Globalization.CultureInfo` is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the active input locale identifier.</summary>
  /// <returns>A 32-bit signed number that specifies an input locale identifier.</returns>
  public int KeyboardLayoutId { get; }

  /// <summary>Gets the culture identifier for the current `System.Globalization.CultureInfo`.</summary>
  /// <returns>The culture identifier for the current `System.Globalization.CultureInfo`.</returns>
  public int LCID { get; }

  /// <summary>Gets the culture name in the format languagecode2-country/regioncode2.</summary>
  /// <returns>The culture name in the format languagecode2-country/regioncode2, if the current `System.Globalization.CultureInfo` is culture-dependent; or an empty string, if it's an invariant culture. languagecode2 is a lowercase two-letter code as defined in ISO 639-1, or, if no two-letter code is available, a three-letter code as defined in ISO 639-3. country/regioncode2 contains a value defined in ISO 3166 and usually consists of two uppercase letters, or a BCP-47 language tag.</returns>
  public string Name { get; }

  /// <summary>Gets the culture name, consisting of the language, the country/region, and the optional script, that the culture is set to display.</summary>
  /// <returns>The culture name, consisting of the full name of the language, the full name of the country/region, and the optional script. The format is discussed in the description of the `System.Globalization.CultureInfo` class.</returns>
  public string NativeName { get; }

  /// <summary>Gets or sets a `System.Globalization.NumberFormatInfo` that defines the culturally appropriate format of displaying numbers, currency, and percentage.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Globalization.CultureInfo.NumberFormat` property or any of the `System.Globalization.NumberFormatInfo` properties is set, and the `System.Globalization.CultureInfo` is read-only.</exception>
  /// <returns>A `System.Globalization.NumberFormatInfo` that defines the culturally appropriate format of displaying numbers, currency, and percentage.</returns>
  public NumberFormatInfo NumberFormat { get; set; }

  /// <summary>Gets the list of calendars that can be used by the culture.</summary>
  /// <returns>An array of type `System.Globalization.Calendar` that represents the calendars that can be used by the culture represented by the current `System.Globalization.CultureInfo`.</returns>
  public Calendar[] OptionalCalendars { get; }

  /// <summary>Gets the `System.Globalization.CultureInfo` that represents the parent culture of the current `System.Globalization.CultureInfo`.</summary>
  /// <returns>The `System.Globalization.CultureInfo` that represents the parent culture of the current `System.Globalization.CultureInfo`.</returns>
  public CultureInfo Parent { get; }

  /// <summary>Gets the `System.Globalization.TextInfo` that defines the writing system associated with the culture.</summary>
  /// <returns>The `System.Globalization.TextInfo` that defines the writing system associated with the culture.</returns>
  public TextInfo TextInfo { get; }

  /// <summary>Gets the ISO 639-2 three-letter code for the language of the current `System.Globalization.CultureInfo`.</summary>
  /// <returns>The ISO 639-2 three-letter code for the language of the current `System.Globalization.CultureInfo`.</returns>
  public string ThreeLetterISOLanguageName { get; }

  /// <summary>Gets the three-letter code for the language as defined in the Windows API.</summary>
  /// <returns>The three-letter code for the language as defined in the Windows API.</returns>
  public string ThreeLetterWindowsLanguageName { get; }

  /// <summary>Gets the ISO 639-1 two-letter or ISO 639-3 three-letter code for the language of the current `System.Globalization.CultureInfo`.</summary>
  /// <returns>The ISO 639-1 two-letter code for the language of the current `System.Globalization.CultureInfo`. If no two-letter code is available, the three-letter code from ISO 639-3 is used.</returns>
  public string TwoLetterISOLanguageName { get; }

  /// <summary>Gets a value indicating whether the current `System.Globalization.CultureInfo` object uses the user-selected culture settings.</summary>
  /// <returns>`true` if the current `System.Globalization.CultureInfo` uses the user-selected culture settings; otherwise, `false`.</returns>
  public bool UseUserOverride { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.CultureInfo` class based on the culture specified by the culture identifier.</summary>
  /// <param name="culture">A predefined `System.Globalization.CultureInfo` identifier, `System.Globalization.CultureInfo.LCID` property of an existing `System.Globalization.CultureInfo` object, or Windows-only culture identifier.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`culture` is less than zero.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`culture` is not a valid culture identifier. See the Notes to Callers section for more information.</exception>
  public CultureInfo(int culture);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureInfo` class based on the culture specified by the culture identifier and on a value that specifies whether to use the user-selected culture settings from Windows.</summary>
  /// <param name="culture">A predefined `System.Globalization.CultureInfo` identifier, `System.Globalization.CultureInfo.LCID` property of an existing `System.Globalization.CultureInfo` object, or Windows-only culture identifier.</param>
  /// <param name="useUserOverride">`true` to use the user-selected culture settings (Windows only); `false` to use the default culture settings.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`culture` is less than zero.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`culture` is not a valid culture identifier. See the Notes to Callers section for more information.</exception>
  public CultureInfo(int culture, bool useUserOverride);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureInfo` class based on the culture specified by name.</summary>
  /// <param name="name">A predefined `System.Globalization.CultureInfo` name, `System.Globalization.CultureInfo.Name` of an existing `System.Globalization.CultureInfo`, or Windows-only culture name. `name` is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is null.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` is not a valid culture name. For more information, see the Notes to Callers section.</exception>
  public CultureInfo(string name);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureInfo` class based on the culture specified by name and on a value that specifies whether to use the user-selected culture settings from Windows.</summary>
  /// <param name="name">A predefined `System.Globalization.CultureInfo` name, `System.Globalization.CultureInfo.Name` of an existing `System.Globalization.CultureInfo`, or Windows-only culture name. `name` is not case-sensitive.</param>
  /// <param name="useUserOverride">`true` to use the user-selected culture settings (Windows only); `false` to use the default culture settings.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is null.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` is not a valid culture name. See the Notes to Callers section for more information.</exception>
  public CultureInfo(string name, bool useUserOverride);

  /// <summary>Refreshes cached culture-related information.</summary>
  public void ClearCachedData();

  /// <summary>Creates a copy of the current `System.Globalization.CultureInfo`.</summary>
  /// <returns>A copy of the current `System.Globalization.CultureInfo`.</returns>
  public object Clone();

  /// <summary>Creates a `System.Globalization.CultureInfo` that represents the specific culture that is associated with the specified name.</summary>
  /// <param name="name">A predefined `System.Globalization.CultureInfo` name or the name of an existing `System.Globalization.CultureInfo` object. `name` is not case-sensitive.</param>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` is not a valid culture name. -or- The culture specified by `name` does not have a specific culture associated with it.</exception>
  /// <exception cref="T:System.NullReferenceException">`name` is null.</exception>
  /// <returns>A `System.Globalization.CultureInfo` object that represents: The invariant culture, if `name` is an empty string (""). -or- The specific culture associated with `name`, if `name` is a neutral culture. -or- The culture specified by `name`, if `name` is already a specific culture.</returns>
  public static CultureInfo CreateSpecificCulture(string name);

  /// <summary>Determines whether the specified object is the same culture as the current `System.Globalization.CultureInfo`.</summary>
  /// <param name="value">The object to compare with the current `System.Globalization.CultureInfo`.</param>
  /// <returns>`true` if `value` is the same culture as the current `System.Globalization.CultureInfo`; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Gets an alternate user interface culture suitable for console applications when the default graphic user interface culture is unsuitable.</summary>
  /// <returns>An alternate culture that is used to read and display text on the console.</returns>
  public CultureInfo GetConsoleFallbackUICulture();

  /// <summary>Retrieves a cached, read-only instance of a culture by using the specified culture identifier.</summary>
  /// <param name="culture">A locale identifier (LCID).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`culture` is less than zero.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`culture` specifies a culture that is not supported. See the Notes to Caller section for more information.</exception>
  /// <returns>A read-only `System.Globalization.CultureInfo` object.</returns>
  public static CultureInfo GetCultureInfo(int culture);

  /// <summary>Retrieves a cached, read-only instance of a culture using the specified culture name.</summary>
  /// <param name="name">The name of a culture. `name` is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is null.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` specifies a culture that is not supported. See the Notes to Callers section for more information.</exception>
  /// <returns>A read-only `System.Globalization.CultureInfo` object.</returns>
  public static CultureInfo GetCultureInfo(string name);

  /// <summary>Retrieves a cached, read-only instance of a culture.</summary>
  /// <param name="name">The name of a culture. It is not case-sensitive.</param>
  /// <param name="predefinedOnly">`true` if requesting to create an instance of a culture that is known by the platform. `false` if it is ok to retreive a made-up culture even if the platform does not carry data for it.</param>
  /// <returns>A read-only instance of a culture.</returns>
  public static CultureInfo GetCultureInfo(string name, bool predefinedOnly);

  /// <summary>Retrieves a cached, read-only instance of a culture. Parameters specify a culture that is initialized with the `System.Globalization.TextInfo` and `System.Globalization.CompareInfo` objects specified by another culture.</summary>
  /// <param name="name">The name of a culture. `name` is not case-sensitive.</param>
  /// <param name="altName">The name of a culture that supplies the `System.Globalization.TextInfo` and `System.Globalization.CompareInfo` objects used to initialize `name`. `altName` is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` or `altName` is null.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` or `altName` specifies a culture that is not supported. See the Notes to Callers section for more information.</exception>
  /// <returns>A read-only `System.Globalization.CultureInfo` object.</returns>
  public static CultureInfo GetCultureInfo(string name, string altName);

  /// <summary>Deprecated. Retrieves a read-only `System.Globalization.CultureInfo` object having linguistic characteristics that are identified by the specified RFC 4646 language tag.</summary>
  /// <param name="name">The name of a language as specified by the RFC 4646 standard.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is null.</exception>
  /// <exception cref="T:System.Globalization.CultureNotFoundException">`name` does not correspond to a supported culture.</exception>
  /// <returns>A read-only `System.Globalization.CultureInfo` object.</returns>
  public static CultureInfo GetCultureInfoByIetfLanguageTag(string name);

  /// <summary>Gets the list of supported cultures filtered by the specified `System.Globalization.CultureTypes` parameter.</summary>
  /// <param name="types">A bitwise combination of the enumeration values that filter the cultures to retrieve.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`types` specifies an invalid combination of `System.Globalization.CultureTypes` values.</exception>
  /// <returns>An array that contains the cultures specified by the `types` parameter. The array of cultures is unsorted.</returns>
  public static CultureInfo[] GetCultures(CultureTypes types);

  /// <summary>Gets an object that defines how to format the specified type.</summary>
  /// <param name="formatType">The `System.Type` for which to get a formatting object. This method only supports the `System.Globalization.NumberFormatInfo` and `System.Globalization.DateTimeFormatInfo` types.</param>
  /// <returns>The value of the `System.Globalization.CultureInfo.NumberFormat` property, which is a `System.Globalization.NumberFormatInfo` containing the default number format information for the current `System.Globalization.CultureInfo`, if `formatType` is the `System.Type` object for the `System.Globalization.NumberFormatInfo` class. -or- The value of the `System.Globalization.CultureInfo.DateTimeFormat` property, which is a `System.Globalization.DateTimeFormatInfo` containing the default date and time format information for the current `System.Globalization.CultureInfo`, if `formatType` is the `System.Type` object for the `System.Globalization.DateTimeFormatInfo` class. -or- null, if `formatType` is any other object.</returns>
  public object GetFormat(Type formatType);

  /// <summary>Serves as a hash function for the current `System.Globalization.CultureInfo`, suitable for hashing algorithms and data structures, such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Globalization.CultureInfo`.</returns>
  public int GetHashCode();

  /// <summary>Returns a read-only wrapper around the specified `System.Globalization.CultureInfo` object.</summary>
  /// <param name="ci">The `System.Globalization.CultureInfo` object to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`ci` is null.</exception>
  /// <returns>A read-only `System.Globalization.CultureInfo` wrapper around `ci`.</returns>
  public static CultureInfo ReadOnly(CultureInfo ci);

  /// <summary>Returns a string containing the name of the current `System.Globalization.CultureInfo` in the format languagecode2-country/regioncode2.</summary>
  /// <returns>A string containing the name of the current `System.Globalization.CultureInfo`.</returns>
  public string ToString();
}
