using Microsoft.Extensions.Hosting;

/// <summary>Extension methods for `Microsoft.Extensions.Hosting.IHostingEnvironment`.</summary>
public class HostingEnvironmentExtensions {

  /// <summary>Checks if the current hosting environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Development`.</summary>
  /// <param name="hostingEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostingEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Development`, otherwise `false`.</returns>
  public static bool IsDevelopment(IHostingEnvironment hostingEnvironment);

  /// <summary>Compares the current hosting environment name against the specified value.</summary>
  /// <param name="hostingEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostingEnvironment`.</param>
  /// <param name="environmentName">Environment name to validate against.</param>
  /// <returns>`true` if the specified name is the same as the current environment, otherwise `false`.</returns>
  public static bool IsEnvironment(IHostingEnvironment hostingEnvironment, string environmentName);

  /// <summary>Checks if the current hosting environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Production`.</summary>
  /// <param name="hostingEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostingEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Production`, otherwise `false`.</returns>
  public static bool IsProduction(IHostingEnvironment hostingEnvironment);

  /// <summary>Checks if the current hosting environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Staging`.</summary>
  /// <param name="hostingEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostingEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.EnvironmentName.Staging`, otherwise `false`.</returns>
  public static bool IsStaging(IHostingEnvironment hostingEnvironment);
}
