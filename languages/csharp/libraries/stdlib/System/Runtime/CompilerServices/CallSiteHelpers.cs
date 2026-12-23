using System.Runtime.CompilerServices;

/// <summary>Class that contains helper methods for DLR CallSites.</summary>
public class CallSiteHelpers {

  /// <summary>Checks if a `System.Reflection.MethodBase` is internally used by DLR and should not be displayed on the language code's stack.</summary>
  /// <param name="mb">The input `System.Reflection.MethodBase`.</param>
  /// <returns>`true` if the input `System.Reflection.MethodBase` is internally used by DLR and should not be displayed on the language code's stack. Otherwise, `false`.</returns>
  public static bool IsInternalFrame(MethodBase mb);
}
