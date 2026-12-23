using System.Runtime.CompilerServices;

/// <summary>Generates debug information for lambda expressions in an expression tree.</summary>
public class DebugInfoGenerator {

  /// <summary>Creates a program database (PDB) symbol generator.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>A PDB symbol generator.</returns>
  public static DebugInfoGenerator CreatePdbGenerator();

  /// <summary>Marks a sequence point in Microsoft intermediate language (MSIL) code.</summary>
  /// <param name="method">The lambda expression that is generated.</param>
  /// <param name="ilOffset">The offset within MSIL code at which to mark the sequence point.</param>
  /// <param name="sequencePoint">Debug information that corresponds to the sequence point.</param>
  public void MarkSequencePoint(LambdaExpression method, int ilOffset, DebugInfoExpression sequencePoint);
}
