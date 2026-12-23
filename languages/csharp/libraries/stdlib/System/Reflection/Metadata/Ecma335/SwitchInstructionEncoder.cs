using System.Reflection.Metadata.Ecma335;

/// <summary>Encodes the branches of an IL `switch` instruction.</summary>
public struct SwitchInstructionEncoder {

  /// <summary>Encodes a branch that is part of a switch instruction.</summary>
  public void Branch(LabelHandle label);
}
