using System.Globalization;

/// <summary>Defines the types of culture lists that can be retrieved using the `System.Globalization.CultureInfo.GetCultures(System.Globalization.CultureTypes)` method.</summary>
public enum CultureTypes {

  /// <summary>Cultures that are associated with a language but are not specific to a country/region.</summary>
  NeutralCultures,

  /// <summary>Cultures that are specific to a country/region.</summary>
  SpecificCultures,

  /// <summary>This member is deprecated. All cultures that are installed in the Windows operating system.</summary>
  InstalledWin32Cultures,

  /// <summary>All cultures that are recognized by .NET, including neutral and specific cultures and custom cultures created by the user. On .NET Framework 4 and later versions and .NET Core running on Windows, it includes the culture data available from the Windows operating system. On .NET Core running on Linux and macOS, it includes culture data defined in the ICU libraries. `System.Globalization.CultureTypes.AllCultures` is a composite field that includes the `System.Globalization.CultureTypes.NeutralCultures`, `System.Globalization.CultureTypes.SpecificCultures`, and `System.Globalization.CultureTypes.InstalledWin32Cultures` values.</summary>
  AllCultures,

  /// <summary>This member is deprecated. Custom cultures created by the user.</summary>
  UserCustomCulture,

  /// <summary>This member is deprecated. Custom cultures created by the user that replace cultures shipped with the .NET Framework.</summary>
  ReplacementCultures,

  /// <summary>This member is deprecated and is ignored.</summary>
  WindowsOnlyCultures,

  /// <summary>This member is deprecated; using this value with `System.Globalization.CultureInfo.GetCultures(System.Globalization.CultureTypes)` returns neutral and specific cultures shipped with .NET Framework 2.0.</summary>
  FrameworkCultures,
}
