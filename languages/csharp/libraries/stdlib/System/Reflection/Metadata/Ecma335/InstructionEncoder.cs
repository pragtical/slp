using System.Reflection.Metadata.Ecma335;

/// <summary>Encodes Common Intermediate Language (CIL) instructions.</summary>
public struct InstructionEncoder {

  /// <summary>Underlying builder where encoded instructions are written to.</summary>
  public BlobBuilder CodeBuilder { get; }

  /// <summary>Builder tracking labels, branches and exception handlers.</summary>
  public ControlFlowBuilder ControlFlowBuilder { get; }

  /// <summary>Offset of the next encoded instruction.</summary>
  public int Offset { get; }

  /// <summary>Creates an encoder backed by code and control-flow builders.</summary>
  /// <param name="codeBuilder">Builder to write encoded instructions to.</param>
  /// <param name="controlFlowBuilder">Builder tracking labels, branches and exception handlers. Must be specified to be able to use some of the control-flow factory methods of `System.Reflection.Metadata.Ecma335.InstructionEncoder`, such as `System.Reflection.Metadata.Ecma335.InstructionEncoder.Branch(System.Reflection.Metadata.ILOpCode,System.Reflection.Metadata.Ecma335.LabelHandle)`, `System.Reflection.Metadata.Ecma335.InstructionEncoder.DefineLabel`, `System.Reflection.Metadata.Ecma335.InstructionEncoder.MarkLabel(System.Reflection.Metadata.Ecma335.LabelHandle)` etc.</param>
  public InstructionEncoder(BlobBuilder codeBuilder, ControlFlowBuilder controlFlowBuilder = default);

  /// <summary>Encodes a branch instruction.</summary>
  /// <param name="code">Branch instruction to encode.</param>
  /// <param name="label">Label of the target location in instruction stream.</param>
  /// <exception cref="T:System.ArgumentException">`code` is not a branch instruction. -or- `label` was not defined by this encoder.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Metadata.Ecma335.InstructionEncoder.ControlFlowBuilder` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`label` has default value.</exception>
  public void Branch(ILOpCode code, LabelHandle label);

  /// <summary>Encodes `call` instruction and its operand.</summary>
  public void Call(EntityHandle methodHandle);

  /// <summary>Encodes `call` instruction and its operand.</summary>
  public void Call(MemberReferenceHandle methodHandle);

  /// <summary>Encodes `call` instruction and its operand.</summary>
  public void Call(MethodDefinitionHandle methodHandle);

  /// <summary>Encodes `call` instruction and its operand.</summary>
  public void Call(MethodSpecificationHandle methodHandle);

  /// <summary>Encodes `calli` instruction and its operand.</summary>
  public void CallIndirect(StandaloneSignatureHandle signature);

  /// <summary>Defines a label that can later be used to mark and refer to a location in the instruction stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Metadata.Ecma335.InstructionEncoder.ControlFlowBuilder` is `null`.</exception>
  /// <returns>Label handle.</returns>
  public LabelHandle DefineLabel();

  /// <summary>Encodes argument load instruction.</summary>
  /// <param name="argumentIndex">Index of the argument.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`argumentIndex` is negative.</exception>
  public void LoadArgument(int argumentIndex);

  /// <summary>Encodes argument address load instruction.</summary>
  /// <param name="argumentIndex">Index of the argument.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`argumentIndex` is negative.</exception>
  public void LoadArgumentAddress(int argumentIndex);

  /// <summary>Encodes `System.Int32` constant load instruction.</summary>
  public void LoadConstantI4(int value);

  /// <summary>Encodes `System.Int64` constant load instruction.</summary>
  public void LoadConstantI8(long value);

  /// <summary>Encodes `System.Single` constant load instruction.</summary>
  public void LoadConstantR4(float value);

  /// <summary>Encodes `System.Double` constant load instruction.</summary>
  public void LoadConstantR8(double value);

  /// <summary>Encodes local variable load instruction.</summary>
  /// <param name="slotIndex">Index of the local variable slot.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`slotIndex` is negative.</exception>
  public void LoadLocal(int slotIndex);

  /// <summary>Encodes local variable address load instruction.</summary>
  /// <param name="slotIndex">Index of the local variable slot.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`slotIndex` is negative.</exception>
  public void LoadLocalAddress(int slotIndex);

  /// <summary>Encodes `ldstr` instruction and its operand.</summary>
  public void LoadString(UserStringHandle handle);

  /// <summary>Associates specified label with the current IL offset.</summary>
  /// <param name="label">Label to mark.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Metadata.Ecma335.InstructionEncoder.ControlFlowBuilder` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`label` was not defined by this encoder.</exception>
  /// <exception cref="T:System.ArgumentNullException">`label` has default value.</exception>
  public void MarkLabel(LabelHandle label);

  /// <summary>Encodes specified op-code.</summary>
  public void OpCode(ILOpCode code);

  /// <summary>Encodes argument store instruction.</summary>
  /// <param name="argumentIndex">Index of the argument.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`argumentIndex` is negative.</exception>
  public void StoreArgument(int argumentIndex);

  /// <summary>Encodes local variable store instruction.</summary>
  /// <param name="slotIndex">Index of the local variable slot.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`slotIndex` is negative.</exception>
  public void StoreLocal(int slotIndex);

  /// <summary>Starts encoding a switch instruction.</summary>
  /// <param name="branchCount">The number of branches the instruction will have.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`branchCount` is less than or equal to zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Metadata.Ecma335.SwitchInstructionEncoder.Branch(System.Reflection.Metadata.Ecma335.LabelHandle)` was not called on the returned value exactly `branchCount` times.</exception>
  /// <returns>A `System.Reflection.Metadata.Ecma335.SwitchInstructionEncoder` that will be used to emit the labels for the branches.</returns>
  public SwitchInstructionEncoder Switch(int branchCount);

  /// <summary>Encodes a token.</summary>
  public void Token(int token);

  /// <summary>Encodes a token.</summary>
  public void Token(EntityHandle handle);
}
