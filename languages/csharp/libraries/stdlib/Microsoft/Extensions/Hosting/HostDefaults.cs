using Microsoft.Extensions.Hosting;

/// <summary>Constants for HostBuilder configuration keys.</summary>
public class HostDefaults {

  /// <summary>The configuration key used to set `Microsoft.Extensions.Hosting.IHostEnvironment.ApplicationName`.</summary>
  public static string ApplicationKey;

  /// <summary>The configuration key used to set `Microsoft.Extensions.Hosting.IHostEnvironment.ContentRootPath` and `Microsoft.Extensions.Hosting.IHostEnvironment.ContentRootFileProvider`.</summary>
  public static string ContentRootKey;

  /// <summary>The configuration key used to set `Microsoft.Extensions.Hosting.IHostEnvironment.EnvironmentName`.</summary>
  public static string EnvironmentKey;
}
