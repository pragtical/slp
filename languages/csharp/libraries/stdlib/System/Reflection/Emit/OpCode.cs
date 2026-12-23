using System.Reflection.Emit;

/// <summary>Describes an intermediate language (IL) instruction.</summary>
public struct OpCode {

  /// <summary>Gets the value of how the IL instruction changes the evaluation stack.</summary>
  public int EvaluationStackDelta { get; }

  /// <summary>The flow control characteristics of the intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The type of flow control.</returns>
  public FlowControl FlowControl { get; }

  /// <summary>The name of the intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The name of the IL instruction.</returns>
  public string Name { get; }

  /// <summary>The type of intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The type of intermediate language (IL) instruction.</returns>
  public OpCodeType OpCodeType { get; }

  /// <summary>The operand type of an intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The operand type of an IL instruction.</returns>
  public OperandType OperandType { get; }

  /// <summary>The size of the intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The size of the IL instruction.</returns>
  public int Size { get; }

  /// <summary>How the intermediate language (IL) instruction pops the stack.</summary>
  /// <returns>Read-only. The way the IL instruction pops the stack.</returns>
  public StackBehaviour StackBehaviourPop { get; }

  /// <summary>How the intermediate language (IL) instruction pushes operand onto the stack.</summary>
  /// <returns>Read-only. The way the IL instruction pushes operand onto the stack.</returns>
  public StackBehaviour StackBehaviourPush { get; }

  /// <summary>Gets the numeric value of the intermediate language (IL) instruction.</summary>
  /// <returns>Read-only. The numeric value of the IL instruction.</returns>
  public short Value { get; }

  /// <summary>Tests whether the given object is equal to this `Opcode`.</summary>
  /// <param name="obj">The object to compare to this object.</param>
  /// <returns>`true` if `obj` is an instance of `Opcode` and is equal to this object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to the specified `System.Reflection.Emit.OpCode`.</summary>
  /// <param name="obj">The `System.Reflection.Emit.OpCode` to compare to the current instance.</param>
  /// <returns>`true` if the value of `obj` is equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(OpCode obj);

  /// <summary>Returns the generated hash code for this `Opcode`.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns this `Opcode` as a `System.String`.</summary>
  /// <returns>A string containing the name of this `Opcode`.</returns>
  public string ToString();
}
