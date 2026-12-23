using System.ComponentModel;

/// <summary>Specifies values that succinctly describe the results of a masked text parsing operation.</summary>
public enum MaskedTextResultHint {

  /// <summary>Operation did not succeed. The specified position is not in the range of the target string; typically it is either less than zero or greater then the length of the target string.</summary>
  PositionOutOfRange,

  /// <summary>Operation did not succeed. The current position in the formatted string is a literal character.</summary>
  NonEditPosition,

  /// <summary>Operation did not succeed. There were not enough edit positions available to fulfill the request.</summary>
  UnavailableEditPosition,

  /// <summary>Operation did not succeed. The prompt character is not valid at input, perhaps because the `System.ComponentModel.MaskedTextProvider.AllowPromptAsInput` property is set to `false`.</summary>
  PromptCharNotAllowed,

  /// <summary>Operation did not succeed. The program encountered an input character that was not valid. For more information about characters that are not valid, see the `System.ComponentModel.MaskedTextProvider.IsValidInputChar(System.Char)` method.</summary>
  InvalidInput,

  /// <summary>Operation did not succeed. An input character was encountered that was not a signed digit.</summary>
  SignedDigitExpected,

  /// <summary>Operation did not succeed. An input character was encountered that was not a letter.</summary>
  LetterExpected,

  /// <summary>Operation did not succeed. An input character was encountered that was not a digit.</summary>
  DigitExpected,

  /// <summary>Operation did not succeed.An input character was encountered that was not alphanumeric. .</summary>
  AlphanumericCharacterExpected,

  /// <summary>Operation did not succeed.An input character was encountered that was not a member of the ASCII character set.</summary>
  AsciiCharacterExpected,

  /// <summary>Unknown. The result of the operation could not be determined.</summary>
  Unknown,

  /// <summary>Success. The operation succeeded because a literal, prompt or space character was an escaped character. For more information about escaped characters, see the `System.ComponentModel.MaskedTextProvider.VerifyEscapeChar(System.Char,System.Int32)` method.</summary>
  CharacterEscaped,

  /// <summary>Success. The primary operation was not performed because it was not needed; therefore, no side effect was produced.</summary>
  NoEffect,

  /// <summary>Success. The primary operation was not performed because it was not needed, but the method produced a side effect. For example, the `erload:System.ComponentModel.MaskedTextProvider.RemoveAt` method can delete an unassigned edit position, which causes left-shifting of subsequent characters in the formatted string.</summary>
  SideEffect,

  /// <summary>Success. The primary operation succeeded.</summary>
  Success,
}
