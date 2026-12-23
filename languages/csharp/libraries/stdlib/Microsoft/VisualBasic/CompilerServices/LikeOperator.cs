using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class provides helpers that the Visual Basic compiler uses to do the work for the Like Operator. It is not meant to be called directly from your code.</summary>
public class LikeOperator {

  /// <summary>Performs binary or text string comparison given two objects. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Source">The string to compare.</param>
  /// <param name="Pattern">The string against which `Source` is being compared.</param>
  /// <param name="CompareOption">A `Microsoft.VisualBasic.CompareMethod` enumeration specifying whether or not to use text comparison. If `Microsoft.VisualBasic.CompareMethod.Text`, this method uses text comparison; if `Microsoft.VisualBasic.CompareMethod.Binary`, this method uses binary comparison.</param>
  /// <returns>`True` if the strings match; otherwise, `False`.</returns>
  public static object LikeObject(object Source, object Pattern, CompareMethod CompareOption);

  /// <summary>Performs binary or text string comparison given two strings. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Source">The string to compare.</param>
  /// <param name="Pattern">The string against which `Source` is being compared.</param>
  /// <param name="CompareOption">A `Microsoft.VisualBasic.CompareMethod` enumeration specifying whether or not to use text comparison. If `Microsoft.VisualBasic.CompareMethod.Text`, this method uses text comparison; if `Microsoft.VisualBasic.CompareMethod.Binary`, this method uses binary comparison.</param>
  /// <returns>`True` if the strings match; otherwise, `False`.</returns>
  public static bool LikeString(string Source, string Pattern, CompareMethod CompareOption);
}
