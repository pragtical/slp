using System.Reflection.Metadata;

/// <summary>Use `ILOpCodeExtensions` from `System.Reflection.Metadata.ILOpCodeExtensions`.</summary>
public class ILOpCodeExtensions {

  /// <summary>Calculates the size of the specified branch instruction operand.</summary>
  /// <param name="opCode">The branch op-code.</param>
  /// <exception cref="T:System.ArgumentException">The specified `opCode` is not a branch op-code.</exception>
  /// <returns>1 if `opCode` is a short branch, or 4 if it is a long branch.</returns>
  public static int GetBranchOperandSize(ILOpCode opCode);

  /// <summary>Gets a long form of the specified branch op-code.</summary>
  /// <param name="opCode">The branch op-code.</param>
  /// <exception cref="T:System.ArgumentException">The specified `opCode` is not a branch op-code.</exception>
  /// <returns>The long form of the branch op-code.</returns>
  public static ILOpCode GetLongBranch(ILOpCode opCode);

  /// <summary>Gets a short form of the specified branch op-code.</summary>
  /// <param name="opCode">The branch op-code.</param>
  /// <exception cref="T:System.ArgumentException">The specified `opCode` is not a branch op-code.</exception>
  /// <returns>The short form of the branch op-code.</returns>
  public static ILOpCode GetShortBranch(ILOpCode opCode);

  /// <summary>Verifies if the specified op-code is a branch to a label.</summary>
  /// <returns>`true` if the specified op-code is a branch to a label, `false` otherwise.</returns>
  public static bool IsBranch(ILOpCode opCode);
}
