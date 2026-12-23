using System;

/// <summary>Provides members for setting and retrieving data about an application's context.</summary>
public class AppContext {

  /// <summary>Gets the file path of the base directory that the assembly resolver uses to probe for assemblies.</summary>
  /// <returns>The file path of the base directory that the assembly resolver uses to probe for assemblies.</returns>
  public static string BaseDirectory { get; }

  /// <summary>Gets the name of the framework version targeted by the current application.</summary>
  /// <returns>The name of the framework version targeted by the current application.</returns>
  public static string TargetFrameworkName { get; }

  /// <summary>Returns the value of the named data element assigned to the current application domain.</summary>
  /// <param name="name">The name of the data element.</param>
  /// <returns>The value of `name`, if `name` identifies a named value; otherwise, `null`.</returns>
  public static object GetData(string name);

  /// <summary>Sets the value of the named data element assigned to the current application domain.</summary>
  /// <param name="name">The name of the data element</param>
  /// <param name="data">The value of `name`</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  public static void SetData(string name, object data);

  /// <summary>Sets the value of a switch.</summary>
  /// <param name="switchName">The name of the switch.</param>
  /// <param name="isEnabled">The value of the switch.</param>
  /// <exception cref="T:System.ArgumentNullException">`switchName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`switchName` is `System.String.Empty`.</exception>
  public static void SetSwitch(string switchName, bool isEnabled);

  /// <summary>Tries to get the value of a switch.</summary>
  /// <param name="switchName">The name of the switch.</param>
  /// <param name="isEnabled">When this method returns, contains the value of `switchName` if `switchName` was found, or `false` if `switchName` was not found. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`switchName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`switchName` is `System.String.Empty`.</exception>
  /// <returns>`true` if `switchName` was set and the `isEnabled` argument contains the value of the switch; otherwise, `false`.</returns>
  public static bool TryGetSwitch(string switchName, out bool isEnabled);
}
