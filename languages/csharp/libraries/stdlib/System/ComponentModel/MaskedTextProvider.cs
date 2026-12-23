using System.ComponentModel;

/// <summary>Represents a mask-parsing service that can be used by any number of controls that support masking, such as the `System.Windows.Forms.MaskedTextBox` control.</summary>
public class MaskedTextProvider {

  /// <summary>Gets a value indicating whether the prompt character should be treated as a valid input character or not.</summary>
  /// <returns>`true` if the user can enter `System.ComponentModel.MaskedTextProvider.PromptChar` into the control; otherwise, `false`. The default is `true`.</returns>
  public bool AllowPromptAsInput { get; }

  /// <summary>Gets a value indicating whether the mask accepts characters outside of the ASCII character set.</summary>
  /// <returns>`true` if only ASCII is accepted; `false` if `System.ComponentModel.MaskedTextProvider` can accept any arbitrary Unicode character. The default is `false`.</returns>
  public bool AsciiOnly { get; }

  /// <summary>Gets the number of editable character positions that have already been successfully assigned an input value.</summary>
  /// <returns>An `System.Int32` containing the number of editable character positions in the input mask that have already been assigned a character value in the formatted string.</returns>
  public int AssignedEditPositionCount { get; }

  /// <summary>Gets the number of editable character positions in the input mask that have not yet been assigned an input value.</summary>
  /// <returns>An `System.Int32` containing the number of editable character positions that not yet been assigned a character value.</returns>
  public int AvailableEditPositionCount { get; }

  /// <summary>Gets the culture that determines the value of the localizable separators and placeholders in the input mask.</summary>
  /// <returns>A `System.Globalization.CultureInfo` containing the culture information associated with the input mask.</returns>
  public CultureInfo Culture { get; }

  /// <summary>Gets the default password character used obscure user input.</summary>
  /// <returns>A `System.Char` that represents the default password character.</returns>
  public static char DefaultPasswordChar { get; }

  /// <summary>Gets the number of editable positions in the formatted string.</summary>
  /// <returns>An `System.Int32` containing the number of editable positions in the formatted string.</returns>
  public int EditPositionCount { get; }

  /// <summary>Gets a newly created enumerator for the editable positions in the formatted string.</summary>
  /// <returns>An `System.Collections.IEnumerator` that supports enumeration over the editable positions in the formatted string.</returns>
  public IEnumerator EditPositions { get; }

  /// <summary>Gets or sets a value that indicates whether literal characters in the input mask should be included in the formatted string.</summary>
  /// <returns>`true` if literals are included; otherwise, `false`. The default is `true`.</returns>
  public bool IncludeLiterals { get; set; }

  /// <summary>Gets or sets a value indicating whether `System.Windows.Forms.MaskedTextBox.PromptChar` is used to represent the absence of user input when displaying the formatted string.</summary>
  /// <returns>`true` if the prompt character is used to represent the positions where no user input was provided; otherwise, `false`. The default is `true`.</returns>
  public bool IncludePrompt { get; set; }

  /// <summary>Gets the upper bound of the range of invalid indexes.</summary>
  /// <returns>A value representing the largest invalid index, as determined by the provider implementation. For example, if the lowest valid index is 0, this property will return -1.</returns>
  public static int InvalidIndex { get; }

  /// <summary>Gets or sets a value that determines whether password protection should be applied to the formatted string.</summary>
  /// <returns>`true` if the input string is to be treated as a password string; otherwise, `false`. The default is `false`.</returns>
  public bool IsPassword { get; set; }

  /// <summary>Gets the element at the specified position in the formatted string.</summary>
  /// <param name="index">A zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less than zero or greater than or equal to the `System.ComponentModel.MaskedTextProvider.Length` of the mask.</exception>
  /// <returns>The `System.Char` at the specified position in the formatted string.</returns>
  public char Item { get; }

  /// <summary>Gets the index in the mask of the rightmost input character that has been assigned to the mask.</summary>
  /// <returns>If at least one input character has been assigned to the mask, an `System.Int32` containing the index of rightmost assigned position; otherwise, if no position has been assigned, `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int LastAssignedPosition { get; }

  /// <summary>Gets the length of the mask, absent any mask modifier characters.</summary>
  /// <returns>An `System.Int32` containing the number of positions in the mask, excluding characters that modify mask input.</returns>
  public int Length { get; }

  /// <summary>Gets the input mask.</summary>
  /// <returns>A `System.String` containing the full mask.</returns>
  public string Mask { get; }

  /// <summary>Gets a value indicating whether all required inputs have been entered into the formatted string.</summary>
  /// <returns>`true` if all required input has been entered into the mask; otherwise, `false`.</returns>
  public bool MaskCompleted { get; }

  /// <summary>Gets a value indicating whether all required and optional inputs have been entered into the formatted string.</summary>
  /// <returns>`true` if all required and optional inputs have been entered; otherwise, `false`.</returns>
  public bool MaskFull { get; }

  /// <summary>Gets or sets the character to be substituted for the actual input characters.</summary>
  /// <exception cref="T:System.InvalidOperationException">The password character specified when setting this property is the same as the current prompt character, `System.ComponentModel.MaskedTextProvider.PromptChar`. The two are required to be different.</exception>
  /// <exception cref="T:System.ArgumentException">The character specified when setting this property is not a valid password character, as determined by the `System.ComponentModel.MaskedTextProvider.IsValidPasswordChar(System.Char)` method.</exception>
  /// <returns>The `System.Char` value used as the password character.</returns>
  public char PasswordChar { get; set; }

  /// <summary>Gets or sets the character used to represent the absence of user input for all available edit positions.</summary>
  /// <exception cref="T:System.InvalidOperationException">The prompt character specified when setting this property is the same as the current password character, `System.ComponentModel.MaskedTextProvider.PasswordChar`. The two are required to be different.</exception>
  /// <exception cref="T:System.ArgumentException">The character specified when setting this property is not a valid password character, as determined by the `System.ComponentModel.MaskedTextProvider.IsValidPasswordChar(System.Char)` method.</exception>
  /// <returns>The character used to prompt the user for input. The default is an underscore (_).</returns>
  public char PromptChar { get; set; }

  /// <summary>Gets or sets a value that determines how an input character that matches the prompt character should be handled.</summary>
  /// <returns>`true` if the prompt character entered as input causes the current editable position in the mask to be reset; otherwise, `false` to indicate that the prompt character is to be processed as a normal input character. The default is `true`.</returns>
  public bool ResetOnPrompt { get; set; }

  /// <summary>Gets or sets a value that determines how a space input character should be handled.</summary>
  /// <returns>`true` if the space input character causes the current editable position in the mask to be reset; otherwise, `false` to indicate that it is to be processed as a normal input character. The default is `true`.</returns>
  public bool ResetOnSpace { get; set; }

  /// <summary>Gets or sets a value indicating whether literal character positions in the mask can be overwritten by their same values.</summary>
  /// <returns>`true` to allow literals to be added back; otherwise, `false` to not allow the user to overwrite literal characters. The default is `true`.</returns>
  public bool SkipLiterals { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  public MaskedTextProvider(string mask);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask and ASCII restriction value.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="restrictToAscii">`true` to restrict input to ASCII-compatible characters; otherwise `false` to allow the entire Unicode set.</param>
  public MaskedTextProvider(string mask, bool restrictToAscii);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask, password character, and prompt usage value.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="passwordChar">A `System.Char` that will be displayed for characters entered into a password string.</param>
  /// <param name="allowPromptAsInput">`true` to allow the prompt character as input; otherwise `false`.</param>
  public MaskedTextProvider(string mask, char passwordChar, bool allowPromptAsInput);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask and culture.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that is used to set region-sensitive separator characters.</param>
  public MaskedTextProvider(string mask, CultureInfo culture);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask, culture, and ASCII restriction value.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that is used to set region-sensitive separator characters.</param>
  /// <param name="restrictToAscii">`true` to restrict input to ASCII-compatible characters; otherwise `false` to allow the entire Unicode set.</param>
  public MaskedTextProvider(string mask, CultureInfo culture, bool restrictToAscii);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask, culture, prompt usage value, prompt character, password character, and ASCII restriction value.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that is used to set region-sensitive separator characters.</param>
  /// <param name="allowPromptAsInput">A `System.Boolean` value that specifies whether the prompt character should be allowed as a valid input character.</param>
  /// <param name="promptChar">A `System.Char` that will be displayed as a placeholder for user input.</param>
  /// <param name="passwordChar">A `System.Char` that will be displayed for characters entered into a password string.</param>
  /// <param name="restrictToAscii">`true` to restrict input to ASCII-compatible characters; otherwise `false` to allow the entire Unicode set.</param>
  /// <exception cref="T:System.ArgumentException">The mask parameter is `null` or `System.String.Empty`. -or- The mask contains one or more non-printable characters.</exception>
  public MaskedTextProvider(string mask, CultureInfo culture, bool allowPromptAsInput, char promptChar, char passwordChar, bool restrictToAscii);

  /// <summary>Initializes a new instance of the `System.ComponentModel.MaskedTextProvider` class using the specified mask, culture, password character, and prompt usage value.</summary>
  /// <param name="mask">A `System.String` that represents the input mask.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that is used to set region-sensitive separator characters.</param>
  /// <param name="passwordChar">A `System.Char` that will be displayed for characters entered into a password string.</param>
  /// <param name="allowPromptAsInput">`true` to allow the prompt character as input; otherwise `false`.</param>
  public MaskedTextProvider(string mask, CultureInfo culture, char passwordChar, bool allowPromptAsInput);

  /// <summary>Adds the specified input character to the end of the formatted string.</summary>
  /// <param name="input">A `System.Char` value to be appended to the formatted string.</param>
  /// <returns>`true` if the input character was added successfully; otherwise `false`.</returns>
  public bool Add(char input);

  /// <summary>Adds the specified input character to the end of the formatted string, and then outputs position and descriptive information.</summary>
  /// <param name="input">A `System.Char` value to be appended to the formatted string.</param>
  /// <param name="testPosition">The zero-based position in the formatted string where the attempt was made to add the character. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  /// <returns>`true` if the input character was added successfully; otherwise `false`.</returns>
  public bool Add(char input, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Adds the characters in the specified input string to the end of the formatted string.</summary>
  /// <param name="input">A `System.String` containing character values to be appended to the formatted string.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if all the characters from the input string were added successfully; otherwise `false` to indicate that no characters were added.</returns>
  public bool Add(string input);

  /// <summary>Adds the characters in the specified input string to the end of the formatted string, and then outputs position and descriptive information.</summary>
  /// <param name="input">A `System.String` containing character values to be appended to the formatted string.</param>
  /// <param name="testPosition">The zero-based position in the formatted string where the attempt was made to add the character. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  /// <returns>`true` if all the characters from the input string were added successfully; otherwise `false` to indicate that no characters were added.</returns>
  public bool Add(string input, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Clears all the editable input characters from the formatted string, replacing them with prompt characters.</summary>
  public void Clear();

  /// <summary>Clears all the editable input characters from the formatted string, replacing them with prompt characters, and then outputs descriptive information.</summary>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  public void Clear(out MaskedTextResultHint resultHint);

  /// <summary>Creates a copy of the current `System.ComponentModel.MaskedTextProvider`.</summary>
  /// <returns>The `System.ComponentModel.MaskedTextProvider` object this method creates, cast as an object.</returns>
  public object Clone();

  /// <summary>Returns the position of the first assigned editable position after the specified position using the specified search direction.</summary>
  /// <param name="position">The zero-based position in the formatted string to start the search.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first assigned editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindAssignedEditPositionFrom(int position, bool direction);

  /// <summary>Returns the position of the first assigned editable position between the specified positions using the specified search direction.</summary>
  /// <param name="startPosition">The zero-based position in the formatted string where the search starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the search ends.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first assigned editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindAssignedEditPositionInRange(int startPosition, int endPosition, bool direction);

  /// <summary>Returns the position of the first editable position after the specified position using the specified search direction.</summary>
  /// <param name="position">The zero-based position in the formatted string to start the search.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindEditPositionFrom(int position, bool direction);

  /// <summary>Returns the position of the first editable position between the specified positions using the specified search direction.</summary>
  /// <param name="startPosition">The zero-based position in the formatted string where the search starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the search ends.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindEditPositionInRange(int startPosition, int endPosition, bool direction);

  /// <summary>Returns the position of the first non-editable position after the specified position using the specified search direction.</summary>
  /// <param name="position">The zero-based position in the formatted string to start the search.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first literal position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindNonEditPositionFrom(int position, bool direction);

  /// <summary>Returns the position of the first non-editable position between the specified positions using the specified search direction.</summary>
  /// <param name="startPosition">The zero-based position in the formatted string where the search starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the search ends.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first literal position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindNonEditPositionInRange(int startPosition, int endPosition, bool direction);

  /// <summary>Returns the position of the first unassigned editable position after the specified position using the specified search direction.</summary>
  /// <param name="position">The zero-based position in the formatted string to start the search.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first unassigned editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindUnassignedEditPositionFrom(int position, bool direction);

  /// <summary>Returns the position of the first unassigned editable position between the specified positions using the specified search direction.</summary>
  /// <param name="startPosition">The zero-based position in the formatted string where the search starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the search ends.</param>
  /// <param name="direction">A `System.Boolean` indicating the search direction; either `true` to search forward or `false` to search backward.</param>
  /// <returns>If successful, an `System.Int32` representing the zero-based position of the first unassigned editable position encountered; otherwise `System.ComponentModel.MaskedTextProvider.InvalidIndex`.</returns>
  public int FindUnassignedEditPositionInRange(int startPosition, int endPosition, bool direction);

  /// <summary>Determines whether the specified `System.ComponentModel.MaskedTextResultHint` denotes success or failure.</summary>
  /// <param name="hint">A `System.ComponentModel.MaskedTextResultHint` value typically obtained as an output parameter from a previous operation.</param>
  /// <returns>`true` if the specified `System.ComponentModel.MaskedTextResultHint` value represents a success; otherwise, `false` if it represents failure.</returns>
  public static bool GetOperationResultFromHint(MaskedTextResultHint hint);

  /// <summary>Inserts the specified character at the specified position within the formatted string.</summary>
  /// <param name="input">The `System.Char` to be inserted.</param>
  /// <param name="position">The zero-based position in the formatted string to insert the character.</param>
  /// <returns>`true` if the insertion was successful; otherwise, `false`.</returns>
  public bool InsertAt(char input, int position);

  /// <summary>Inserts the specified character at the specified position within the formatted string, returning the last insertion position and the status of the operation.</summary>
  /// <param name="input">The `System.Char` to be inserted.</param>
  /// <param name="position">The zero-based position in the formatted string to insert the character.</param>
  /// <param name="testPosition">If the method is successful, the last position where a character was inserted; otherwise, the first position where the insertion failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the insertion operation. An output parameter.</param>
  /// <returns>`true` if the insertion was successful; otherwise, `false`.</returns>
  public bool InsertAt(char input, int position, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Inserts the specified string at a specified position within the formatted string.</summary>
  /// <param name="input">The `System.String` to be inserted.</param>
  /// <param name="position">The zero-based position in the formatted string to insert the input string.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if the insertion was successful; otherwise, `false`.</returns>
  public bool InsertAt(string input, int position);

  /// <summary>Inserts the specified string at a specified position within the formatted string, returning the last insertion position and the status of the operation.</summary>
  /// <param name="input">The `System.String` to be inserted.</param>
  /// <param name="position">The zero-based position in the formatted string to insert the input string.</param>
  /// <param name="testPosition">If the method is successful, the last position where a character was inserted; otherwise, the first position where the insertion failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the insertion operation. An output parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if the insertion was successful; otherwise, `false`.</returns>
  public bool InsertAt(string input, int position, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Determines whether the specified position is available for assignment.</summary>
  /// <param name="position">The zero-based position in the mask to test.</param>
  /// <returns>`true` if the specified position in the formatted string is editable and has not been assigned to yet; otherwise `false`.</returns>
  public bool IsAvailablePosition(int position);

  /// <summary>Determines whether the specified position is editable.</summary>
  /// <param name="position">The zero-based position in the mask to test.</param>
  /// <returns>`true` if the specified position in the formatted string is editable; otherwise `false`.</returns>
  public bool IsEditPosition(int position);

  /// <summary>Determines whether the specified character is a valid input character.</summary>
  /// <param name="c">The `System.Char` value to test.</param>
  /// <returns>`true` if the specified character contains a valid input value; otherwise `false`.</returns>
  public static bool IsValidInputChar(char c);

  /// <summary>Determines whether the specified character is a valid mask character.</summary>
  /// <param name="c">The `System.Char` value to test.</param>
  /// <returns>`true` if the specified character contains a valid mask value; otherwise `false`.</returns>
  public static bool IsValidMaskChar(char c);

  /// <summary>Determines whether the specified character is a valid password character.</summary>
  /// <param name="c">The `System.Char` value to test.</param>
  /// <returns>`true` if the specified character contains a valid password value; otherwise `false`.</returns>
  public static bool IsValidPasswordChar(char c);

  /// <summary>Removes the last assigned character from the formatted string.</summary>
  /// <returns>`true` if the character was successfully removed; otherwise, `false`.</returns>
  public bool Remove();

  /// <summary>Removes the last assigned character from the formatted string, and then outputs the removal position and descriptive information.</summary>
  /// <param name="testPosition">The zero-based position in the formatted string where the character was actually removed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  /// <returns>`true` if the character was successfully removed; otherwise, `false`.</returns>
  public bool Remove(out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Removes the assigned character at the specified position from the formatted string.</summary>
  /// <param name="position">The zero-based position of the assigned character to remove.</param>
  /// <returns>`true` if the character was successfully removed; otherwise, `false`.</returns>
  public bool RemoveAt(int position);

  /// <summary>Removes the assigned characters between the specified positions from the formatted string.</summary>
  /// <param name="startPosition">The zero-based index of the first assigned character to remove.</param>
  /// <param name="endPosition">The zero-based index of the last assigned character to remove.</param>
  /// <returns>`true` if the character was successfully removed; otherwise, `false`.</returns>
  public bool RemoveAt(int startPosition, int endPosition);

  /// <summary>Removes the assigned characters between the specified positions from the formatted string, and then outputs the removal position and descriptive information.</summary>
  /// <param name="startPosition">The zero-based index of the first assigned character to remove.</param>
  /// <param name="endPosition">The zero-based index of the last assigned character to remove.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string of where the characters were actually removed; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  /// <returns>`true` if the character was successfully removed; otherwise, `false`.</returns>
  public bool RemoveAt(int startPosition, int endPosition, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Replaces a single character at or beyond the specified position with the specified character value.</summary>
  /// <param name="input">The `System.Char` value that replaces the existing value.</param>
  /// <param name="position">The zero-based position to search for the first editable character to replace.</param>
  /// <returns>`true` if the character was successfully replaced; otherwise, `false`.</returns>
  public bool Replace(char input, int position);

  /// <summary>Replaces a single character between the specified starting and ending positions with the specified character value, and then outputs the removal position and descriptive information.</summary>
  /// <param name="input">The `System.Char` value that replaces the existing value.</param>
  /// <param name="startPosition">The zero-based position in the formatted string where the replacement starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the replacement ends.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string where the last character was actually replaced; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the replacement operation. An output parameter.</param>
  /// <returns>`true` if the character was successfully replaced; otherwise, `false`.</returns>
  public bool Replace(char input, int startPosition, int endPosition, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Replaces a single character at or beyond the specified position with the specified character value, and then outputs the removal position and descriptive information.</summary>
  /// <param name="input">The `System.Char` value that replaces the existing value.</param>
  /// <param name="position">The zero-based position to search for the first editable character to replace.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string where the last character was actually replaced; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the replacement operation. An output parameter.</param>
  /// <returns>`true` if the character was successfully replaced; otherwise, `false`.</returns>
  public bool Replace(char input, int position, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Replaces a range of editable characters starting at the specified position with the specified string.</summary>
  /// <param name="input">The `System.String` value used to replace the existing editable characters.</param>
  /// <param name="position">The zero-based position to search for the first editable character to replace.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if all the characters were successfully replaced; otherwise, `false`.</returns>
  public bool Replace(string input, int position);

  /// <summary>Replaces a range of editable characters between the specified starting and ending positions with the specified string, and then outputs the removal position and descriptive information.</summary>
  /// <param name="input">The `System.String` value used to replace the existing editable characters.</param>
  /// <param name="startPosition">The zero-based position in the formatted string where the replacement starts.</param>
  /// <param name="endPosition">The zero-based position in the formatted string where the replacement ends.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string where the last character was actually replaced; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the replacement operation. An output parameter.</param>
  /// <returns>`true` if all the characters were successfully replaced; otherwise, `false`.</returns>
  public bool Replace(string input, int startPosition, int endPosition, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Replaces a range of editable characters starting at the specified position with the specified string, and then outputs the removal position and descriptive information.</summary>
  /// <param name="input">The `System.String` value used to replace the existing editable characters.</param>
  /// <param name="position">The zero-based position to search for the first editable character to replace.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string where the last character was actually replaced; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the replacement operation. An output parameter.</param>
  /// <returns>`true` if all the characters were successfully replaced; otherwise, `false`.</returns>
  public bool Replace(string input, int position, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Sets the formatted string to the specified input string.</summary>
  /// <param name="input">The `System.String` value used to set the formatted string.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if all the characters were successfully set; otherwise, `false`.</returns>
  public bool Set(string input);

  /// <summary>Sets the formatted string to the specified input string, and then outputs the removal position and descriptive information.</summary>
  /// <param name="input">The `System.String` value used to set the formatted string.</param>
  /// <param name="testPosition">If successful, the zero-based position in the formatted string where the last character was actually set; otherwise, the first position where the operation failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the set operation. An output parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` parameter is `null`.</exception>
  /// <returns>`true` if all the characters were successfully set; otherwise, `false`.</returns>
  public bool Set(string input, out int testPosition, out MaskedTextResultHint resultHint);

  /// <summary>Returns the formatted string in a displayable form.</summary>
  /// <returns>The formatted `System.String` that includes prompts and mask literals.</returns>
  public string ToDisplayString();

  /// <summary>Returns the formatted string that includes all the assigned character values.</summary>
  /// <returns>The formatted `System.String` that includes all the assigned character values.</returns>
  public string ToString();

  /// <summary>Returns the formatted string, optionally including password characters.</summary>
  /// <param name="ignorePasswordChar">`true` to return the actual editable characters; otherwise, `false` to indicate that the `System.ComponentModel.MaskedTextProvider.PasswordChar` property is to be honored.</param>
  /// <returns>The formatted `System.String` that includes literals, prompts, and optionally password characters.</returns>
  public string ToString(bool ignorePasswordChar);

  /// <summary>Returns the formatted string, optionally including prompt and literal characters.</summary>
  /// <param name="includePrompt">`true` to include prompt characters in the return string; otherwise, `false`.</param>
  /// <param name="includeLiterals">`true` to include literal characters in the return string; otherwise, `false`.</param>
  /// <returns>The formatted `System.String` that includes all the assigned character values and optionally includes literals and prompts.</returns>
  public string ToString(bool includePrompt, bool includeLiterals);

  /// <summary>Returns a substring of the formatted string, optionally including prompt, literal, and password characters.</summary>
  /// <param name="ignorePasswordChar">`true` to return the actual editable characters; otherwise, `false` to indicate that the `System.ComponentModel.MaskedTextProvider.PasswordChar` property is to be honored.</param>
  /// <param name="includePrompt">`true` to include prompt characters in the return string; otherwise, `false`.</param>
  /// <param name="includeLiterals">`true` to return literal characters in the return string; otherwise, `false`.</param>
  /// <param name="startPosition">The zero-based position in the formatted string where the output begins.</param>
  /// <param name="length">The number of characters to return.</param>
  /// <returns>If successful, a substring of the formatted `System.String`, which includes all the assigned character values and optionally includes literals, prompts, and password characters; otherwise the `System.String.Empty` string.</returns>
  public string ToString(bool ignorePasswordChar, bool includePrompt, bool includeLiterals, int startPosition, int length);

  /// <summary>Returns a substring of the formatted string, optionally including prompt and literal characters.</summary>
  /// <param name="includePrompt">`true` to include prompt characters in the return string; otherwise, `false`.</param>
  /// <param name="includeLiterals">`true` to include literal characters in the return string; otherwise, `false`.</param>
  /// <param name="startPosition">The zero-based position in the formatted string where the output begins.</param>
  /// <param name="length">The number of characters to return.</param>
  /// <returns>If successful, a substring of the formatted `System.String`, which includes all the assigned character values and optionally includes literals and prompts; otherwise the `System.String.Empty` string.</returns>
  public string ToString(bool includePrompt, bool includeLiterals, int startPosition, int length);

  /// <summary>Returns a substring of the formatted string, optionally including password characters.</summary>
  /// <param name="ignorePasswordChar">`true` to return the actual editable characters; otherwise, `false` to indicate that the `System.ComponentModel.MaskedTextProvider.PasswordChar` property is to be honored.</param>
  /// <param name="startPosition">The zero-based position in the formatted string where the output begins.</param>
  /// <param name="length">The number of characters to return.</param>
  /// <returns>If successful, a substring of the formatted `System.String`, which includes literals, prompts, and optionally password characters; otherwise the `System.String.Empty` string.</returns>
  public string ToString(bool ignorePasswordChar, int startPosition, int length);

  /// <summary>Returns a substring of the formatted string.</summary>
  /// <param name="startPosition">The zero-based position in the formatted string where the output begins.</param>
  /// <param name="length">The number of characters to return.</param>
  /// <returns>If successful, a substring of the formatted `System.String`, which includes all the assigned character values; otherwise the `System.String.Empty` string.</returns>
  public string ToString(int startPosition, int length);

  /// <summary>Tests whether the specified character could be set successfully at the specified position.</summary>
  /// <param name="input">The `System.Char` value to test.</param>
  /// <param name="position">The position in the mask to test the input character against.</param>
  /// <param name="hint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the operation. An output parameter.</param>
  /// <returns>`true` if the specified character is valid for the specified position; otherwise, `false`.</returns>
  public bool VerifyChar(char input, int position, out MaskedTextResultHint hint);

  /// <summary>Tests whether the specified character would be escaped at the specified position.</summary>
  /// <param name="input">The `System.Char` value to test.</param>
  /// <param name="position">The position in the mask to test the input character against.</param>
  /// <returns>`true` if the specified character would be escaped at the specified position; otherwise, `false`.</returns>
  public bool VerifyEscapeChar(char input, int position);

  /// <summary>Tests whether the specified string could be set successfully.</summary>
  /// <param name="input">The `System.String` value to test.</param>
  /// <returns>`true` if the specified string represents valid input; otherwise, `false`.</returns>
  public bool VerifyString(string input);

  /// <summary>Tests whether the specified string could be set successfully, and then outputs position and descriptive information.</summary>
  /// <param name="input">The `System.String` value to test.</param>
  /// <param name="testPosition">If successful, the zero-based position of the last character actually tested; otherwise, the first position where the test failed. An output parameter.</param>
  /// <param name="resultHint">A `System.ComponentModel.MaskedTextResultHint` that succinctly describes the result of the test operation. An output parameter.</param>
  /// <returns>`true` if the specified string represents valid input; otherwise, `false`.</returns>
  public bool VerifyString(string input, out int testPosition, out MaskedTextResultHint resultHint);
}
