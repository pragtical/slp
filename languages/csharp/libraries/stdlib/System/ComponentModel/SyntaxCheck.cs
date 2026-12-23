using System.ComponentModel;

/// <summary>Provides methods to verify the machine name and path conform to a specific syntax. This class cannot be inherited.</summary>
public class SyntaxCheck {

  /// <summary>Checks the syntax of the machine name to confirm that it does not contain "\".</summary>
  /// <param name="value">A string containing the machine name to check.</param>
  /// <returns>`true` if `value` matches the proper machine name format; otherwise, `false`.</returns>
  public static bool CheckMachineName(string value);

  /// <summary>Checks the syntax of the path to see whether it starts with "\\".</summary>
  /// <param name="value">A string containing the path to check.</param>
  /// <returns>`true` if `value` matches the proper path format; otherwise, `false`.</returns>
  public static bool CheckPath(string value);

  /// <summary>Checks the syntax of the path to see if it starts with "\" or drive letter "C:".</summary>
  /// <param name="value">A string containing the path to check.</param>
  /// <returns>`true` if `value` matches the proper path format; otherwise, `false`.</returns>
  public static bool CheckRootedPath(string value);
}
