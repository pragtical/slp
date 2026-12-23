using Microsoft.VisualBasic;

/// <summary>The `Constants` module contains miscellaneous constants. These constants can be used anywhere in your code.</summary>
public class Constants {

  /// <summary>Indicates that the `Abort` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbAbort;

  /// <summary>Indicates that the `Abort`, `Retry`, and `Ignore` buttons will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbAbortRetryIgnore;

  /// <summary>Indicates that the message box will be displayed as a modal dialog box when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbApplicationModal;

  /// <summary>Indicates that the file has changed since the last backup operation for file-access functions.</summary>
  public const FileAttribute vbArchive;

  /// <summary>Indicates that the type of a variant object is an array. Returned by the `VarType` function.</summary>
  public const VariantType vbArray;

  /// <summary>Represents a backspace character for print and display functions.</summary>
  public const string vbBack;

  /// <summary>Specifies that a binary comparison should be performed when comparison functions are called.</summary>
  public const CompareMethod vbBinaryCompare;

  /// <summary>Indicates that the type of a variant object is `Boolean`. Returned by the `VarType` function.</summary>
  public const VariantType vbBoolean;

  /// <summary>Indicates that the type of a variant object is `Byte`. Returned by the `VarType` function.</summary>
  public const VariantType vbByte;

  /// <summary>Indicates that the `Cancel` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbCancel;

  /// <summary>Represents a carriage-return character for print and display functions.</summary>
  public const string vbCr;

  /// <summary>Indicates that the critical message icon will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbCritical;

  /// <summary>Represents a carriage-return character combined with a linefeed character for print and display functions.</summary>
  public const string vbCrLf;

  /// <summary>Indicates that the type of a variant object is `Currency`. Returned by the `VarType` function.</summary>
  public const VariantType vbCurrency;

  /// <summary>Indicates that the type of a variant object is `Date`. Returned by the `VarType` function.</summary>
  public const VariantType vbDate;

  /// <summary>Indicates that the type of a variant object is `Decimal`. Returned by the `VarType` function.</summary>
  public const VariantType vbDecimal;

  /// <summary>Indicates that the leftmost button is selected as the default button when the message box appears.</summary>
  public const MsgBoxStyle vbDefaultButton1;

  /// <summary>Indicates that the second button from the left is selected as the default button when the message box appears.</summary>
  public const MsgBoxStyle vbDefaultButton2;

  /// <summary>Indicates that the third button from the left is selected as the default button when the message box appears.</summary>
  public const MsgBoxStyle vbDefaultButton3;

  /// <summary>Indicates that the file is a directory or folder for file-access functions.</summary>
  public const FileAttribute vbDirectory;

  /// <summary>Indicates that the type of a variant object is `Double`. Returned by the `VarType` function.</summary>
  public const VariantType vbDouble;

  /// <summary>Indicates that the type of a variant object is `Empty`. Returned by the `VarType` function.</summary>
  public const VariantType vbEmpty;

  /// <summary>Indicates that the exclamation icon will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbExclamation;

  /// <summary>Indicates that a `Boolean` value of `False` should be used when number-formatting functions are called.</summary>
  public const TriState vbFalse;

  /// <summary>Indicates that the first week of the year that has at least four days should be used when date-related functions are called.</summary>
  public const FirstWeekOfYear vbFirstFourDays;

  /// <summary>Indicates that the first full week of the year should be used when date-related functions are called.</summary>
  public const FirstWeekOfYear vbFirstFullWeek;

  /// <summary>Indicates that the week of the year in which January 1 occurs should be used when date-related functions are called.</summary>
  public const FirstWeekOfYear vbFirstJan1;

  /// <summary>Represents a form-feed character for print functions.</summary>
  public const string vbFormFeed;

  /// <summary>Specifies that Friday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbFriday;

  /// <summary>Indicates that the general date format for the current culture should be used when the `FormatDateTime` function is called.</summary>
  public const DateFormat vbGeneralDate;

  /// <summary>Specifies that a property value should be retrieved when the `CallByName` function is called.</summary>
  public const CallType vbGet;

  /// <summary>Indicates that the file is a hidden file for file-access functions.</summary>
  public const FileAttribute vbHidden;

  /// <summary>Indicates that the window style is hidden for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbHide;

  /// <summary>Indicates Hiragana characters should be converted to Katakana characters when the `StrConv` function is called.</summary>
  public const VbStrConv vbHiragana;

  /// <summary>Indicates that the `Ignore` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbIgnore;

  /// <summary>Indicates that the information icon will display when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbInformation;

  /// <summary>Indicates that the type of a variant object is `Integer`. Returned by the `VarType` function.</summary>
  public const VariantType vbInteger;

  /// <summary>Indicates that Katakana characters should be converted to Hiragana characters when the `StrConv` function is called.</summary>
  public const VbStrConv vbKatakana;

  /// <summary>Indicates that a property value should be set to an object instance when the `CallByName` function is called.</summary>
  public const CallType vbLet;

  /// <summary>Represents a linefeed character for print and display functions.</summary>
  public const string vbLf;

  /// <summary>Indicates that characters should be converted to use linguistic rules for casing instead of file system rules for casing to when the `StrConv` function is called.</summary>
  public const VbStrConv vbLinguisticCasing;

  /// <summary>Indicates the type of a variant object is `Long`. Returned by the `VarType` function.</summary>
  public const VariantType vbLong;

  /// <summary>Indicates that the long date format for the current culture should be used when the `FormatDateTime` function is called.</summary>
  public const DateFormat vbLongDate;

  /// <summary>Indicates that the long time format for the current culture should be used when the `FormatDateTime` function is called.</summary>
  public const DateFormat vbLongTime;

  /// <summary>Indicates that characters should be converted to lowercase when the `StrConv` function is called.</summary>
  public const VbStrConv vbLowerCase;

  /// <summary>Indicates that the window style is maximized with focus for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbMaximizedFocus;

  /// <summary>Specifies that a method should be called when the `CallByName` function is called.</summary>
  public const CallType vbMethod;

  /// <summary>Indicates that the window style is minimized with focus for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbMinimizedFocus;

  /// <summary>Indicates that the window style is minimized without focus for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbMinimizedNoFocus;

  /// <summary>Specifies that Monday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbMonday;

  /// <summary>Indicates that the `Help` button will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbMsgBoxHelp;

  /// <summary>Indicates that text will be right-aligned when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbMsgBoxRight;

  /// <summary>Indicates that right-to-left reading text (Hebrew and Arabic systems) will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbMsgBoxRtlReading;

  /// <summary>Indicates that the message box will display in the foreground when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbMsgBoxSetForeground;

  /// <summary>Indicates that wide (double-byte) characters should be converted to narrow (single-byte) characters when the `StrConv` function is called.</summary>
  public const VbStrConv vbNarrow;

  /// <summary>Represents a newline character for print and display functions.</summary>
  public const string vbNewLine;

  /// <summary>Indicates that the `No` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbNo;

  /// <summary>Indicates that the file is a normal file for file-access functions.</summary>
  public const FileAttribute vbNormal;

  /// <summary>Indicates that the window style is normal with focus for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbNormalFocus;

  /// <summary>Indicates that the window style is normal without focus for the invoked program when the `Shell` function is called.</summary>
  public const AppWinStyle vbNormalNoFocus;

  /// <summary>Indicates that the type of a variant object is `Nothing`. Returned by the `VarType` function.</summary>
  public const VariantType vbNull;

  /// <summary>Represents a null character for print and display functions.</summary>
  public const string vbNullChar;

  /// <summary>Represents a zero-length string for print and display functions, and for calling external procedures.</summary>
  public const string vbNullString;

  /// <summary>Indicates that the type of a variant object is `Object`. Returned by the `VarType` function.</summary>
  public const VariantType vbObject;

  /// <summary>Represents the object error number. User-defined error numbers should be greater than this value.</summary>
  public const int vbObjectError;

  /// <summary>Indicates that the `OK` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbOK;

  /// <summary>Indicates that the `OK` and `Cancel` buttons will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbOKCancel;

  /// <summary>Indicates that only the `OK` button will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbOKOnly;

  /// <summary>Indicates that the first letter of every word in a string should be converted to uppercase and the remaining characters to lowercase when the `StrConv` function is called.</summary>
  public const VbStrConv vbProperCase;

  /// <summary>Indicates that the question icon will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbQuestion;

  /// <summary>Indicates that the file is a read-only file for file-access functions.</summary>
  public const FileAttribute vbReadOnly;

  /// <summary>Indicates that the `Retry` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbRetry;

  /// <summary>Indicates that the `Retry` and `Cancel` buttons will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbRetryCancel;

  /// <summary>Specifies that Saturday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbSaturday;

  /// <summary>Indicates that a property value should be set when the `CallByName` function is called.</summary>
  public const CallType vbSet;

  /// <summary>Indicates that the short-date format for the current culture should be used when the `FormatDateTime` function is called.</summary>
  public const DateFormat vbShortDate;

  /// <summary>Indicates that the short-time format for the current culture should be used when the `FormatDateTime` function is called.</summary>
  public const DateFormat vbShortTime;

  /// <summary>Indicates that characters should be converted to Simplified Chinese when the `StrConv` function is called.</summary>
  public const VbStrConv vbSimplifiedChinese;

  /// <summary>Indicates that the type of a variant object is `System.Single`. Returned by the `VarType` function.</summary>
  public const VariantType vbSingle;

  /// <summary>Indicates that the type of a variant object is `String`. Returned by the `VarType` function.</summary>
  public const VariantType vbString;

  /// <summary>Specifies that Sunday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbSunday;

  /// <summary>Indicates that the file is a system file for file-access functions.</summary>
  public const FileAttribute vbSystem;

  /// <summary>Indicates that the message box will be displayed as a modal dialog box when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbSystemModal;

  /// <summary>Represents a tab character for print and display functions.</summary>
  public const string vbTab;

  /// <summary>Indicates that a text comparison should be performed when comparison functions are called.</summary>
  public const CompareMethod vbTextCompare;

  /// <summary>Specifies that Thursday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbThursday;

  /// <summary>Indicates that characters should be converted to Traditional Chinese when the `StrConv` function is called.</summary>
  public const VbStrConv vbTraditionalChinese;

  /// <summary>Indicates that a `Boolean` value of `True` should be used when number-formatting functions are called.</summary>
  public const TriState vbTrue;

  /// <summary>Specifies that Tuesday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbTuesday;

  /// <summary>Indicates that characters should be converted to uppercase when the `StrConv` function is called.</summary>
  public const VbStrConv vbUpperCase;

  /// <summary>Indicates that the default `Boolean` value should be used when number-formatting functions are called.</summary>
  public const TriState vbUseDefault;

  /// <summary>Indicates that the type of a variant object is a user-defined type. Returned by the `VarType` function.</summary>
  public const VariantType vbUserDefinedType;

  /// <summary>Indicates that the week specified by your system as the first week of the year should be used when date-related functions are called.</summary>
  public const FirstWeekOfYear vbUseSystem;

  /// <summary>Indicates that the day specified by your system as the first day of the week should be used when date-related functions are called.</summary>
  public const FirstDayOfWeek vbUseSystemDayOfWeek;

  /// <summary>Indicates that the type of a variant object is `Variant`. Returned by the `VarType` function.</summary>
  public const VariantType vbVariant;

  /// <summary>Represents a carriage-return character for print functions.</summary>
  public const string vbVerticalTab;

  /// <summary>Indicates the volume label file attribute for file-access functions.</summary>
  public const FileAttribute vbVolume;

  /// <summary>Specifies that Wednesday should be used as the first day of the week when date-related functions are called.</summary>
  public const FirstDayOfWeek vbWednesday;

  /// <summary>Indicates that narrow (single-byte) characters should be converted to wide (double-byte) characters when the `StrConv` function is called.</summary>
  public const VbStrConv vbWide;

  /// <summary>Indicates that the `Yes` button was clicked in a message box. Returned by the `MsgBox` function.</summary>
  public const MsgBoxResult vbYes;

  /// <summary>Indicates that the `Yes` and `No` buttons will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbYesNo;

  /// <summary>Indicates that the `Yes`, `No`, and `Cancel` buttons will be displayed when the `MsgBox` function is called.</summary>
  public const MsgBoxStyle vbYesNoCancel;
}
