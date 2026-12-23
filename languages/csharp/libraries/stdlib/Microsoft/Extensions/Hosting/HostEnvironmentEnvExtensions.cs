using Microsoft.Extensions.Hosting;

/// <summary>Extension methods for `Microsoft.Extensions.Hosting.IHostEnvironment`.</summary>
public class HostEnvironmentEnvExtensions {

  /// <summary>Checks if the current host environment name is `Microsoft.Extensions.Hosting.Environments.Development`.</summary>
  /// <param name="hostEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.Environments.Development`, otherwise `false`.</returns>
  public static bool IsDevelopment(IHostEnvironment hostEnvironment);

  /// <summary>Compares the current host environment name against the specified value.</summary>
  /// <param name="hostEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostEnvironment`.</param>
  /// <param name="environmentName">Environment name to validate against.</param>
  /// <returns>`true` if the specified name is the same as the current environment, otherwise `false`.</returns>
  public static bool IsEnvironment(IHostEnvironment hostEnvironment, string environmentName);

  /// <summary>Checks if the current host environment name is `Microsoft.Extensions.Hosting.Environments.Production`.</summary>
  /// <param name="hostEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.Environments.Production`, otherwise `false`.</returns>
  public static bool IsProduction(IHostEnvironment hostEnvironment);

  /// <summary>Checks if the current host environment name is `Microsoft.Extensions.Hosting.Environments.Staging`.</summary>
  /// <param name="hostEnvironment">An instance of `Microsoft.Extensions.Hosting.IHostEnvironment`.</param>
  /// <returns>`true` if the environment name is `Microsoft.Extensions.Hosting.Environments.Staging`, otherwise `false`.</returns>
  public static bool IsStaging(IHostEnvironment hostEnvironment);
}
