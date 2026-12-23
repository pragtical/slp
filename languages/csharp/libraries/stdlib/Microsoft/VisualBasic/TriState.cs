using Microsoft.VisualBasic;

/// <summary>Indicates a Boolean value or whether the default should be used when calling number-formatting functions.</summary>
public enum TriState {

  /// <summary>Default setting. The numeric value of this member is -2.</summary>
  UseDefault,

  /// <summary>True. The numeric value of this member is -1.</summary>
  True,

  /// <summary>False. The numeric value of this member is 0.</summary>
  False,
}
