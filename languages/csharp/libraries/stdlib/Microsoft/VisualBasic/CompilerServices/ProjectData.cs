using Microsoft.VisualBasic.CompilerServices;

/// <summary>Provides helpers for the Visual Basic `Err` object.</summary>
public class ProjectData {

  /// <summary>Performs the work for the `Clear` method of the `Err` object. A helper method.</summary>
  public static void ClearProjectError();

  /// <summary>Performs the work for the `Raise` method of the `Err` object. A helper method.</summary>
  /// <param name="hr">An integer value that identifies the nature of the error. Visual Basic errors are in the range 0-65535; the range 0-512 is reserved for system errors; the range 513-65535 is available for user-defined errors.</param>
  /// <returns>An `System.Exception` object.</returns>
  public static Exception CreateProjectError(int hr);

  /// <summary>Closes all files for the calling assembly and stops the process.</summary>
  public static void EndApp();

  /// <summary>The Visual Basic compiler uses this helper method to capture exceptions in the `Err` object.</summary>
  /// <param name="ex">The `System.Exception` object to be caught.</param>
  public static void SetProjectError(Exception ex);

  /// <summary>The Visual Basic compiler uses this helper method to capture exceptions in the `Err` object.</summary>
  /// <param name="ex">The `System.Exception` object to be caught.</param>
  /// <param name="lErl">The line number of the exception.</param>
  public static void SetProjectError(Exception ex, int lErl);
}
