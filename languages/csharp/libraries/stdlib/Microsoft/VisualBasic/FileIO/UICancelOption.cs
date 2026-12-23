using Microsoft.VisualBasic.FileIO;

/// <summary>Specifies whether an exception is thrown if the user clicks Cancel during an operation.</summary>
public enum UICancelOption {

  /// <summary>Do nothing when the user clicks Cancel.</summary>
  DoNothing,

  /// <summary>Throw an exception when the user clicks Cancel.</summary>
  ThrowException,
}
