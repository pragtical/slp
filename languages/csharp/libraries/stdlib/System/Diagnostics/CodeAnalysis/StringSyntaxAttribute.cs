using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies the syntax used in a string.</summary>
public class StringSyntaxAttribute : Attribute {

  /// <summary>The syntax identifier for strings containing composite formats for string formatting.</summary>
  public const string CompositeFormat;

  /// <summary>Read `StringSyntaxAttribute.CSharp` as a `string` value.</summary>
  public const string CSharp;

  /// <summary>The syntax identifier for strings containing date format specifiers.</summary>
  public const string DateOnlyFormat;

  /// <summary>The syntax identifier for strings containing date and time format specifiers.</summary>
  public const string DateTimeFormat;

  /// <summary>The syntax identifier for strings containing `System.Enum` format specifiers.</summary>
  public const string EnumFormat;

  /// <summary>Read `StringSyntaxAttribute.FSharp` as a `string` value.</summary>
  public const string FSharp;

  /// <summary>The syntax identifier for strings containing `System.Guid` format specifiers.</summary>
  public const string GuidFormat;

  /// <summary>The syntax identifier for strings containing JavaScript Object Notation (JSON).</summary>
  public const string Json;

  /// <summary>The syntax identifier for strings containing numeric format specifiers.</summary>
  public const string NumericFormat;

  /// <summary>The syntax identifier for strings containing regular expressions.</summary>
  public const string Regex;

  /// <summary>The syntax identifier for strings containing time format specifiers.</summary>
  public const string TimeOnlyFormat;

  /// <summary>The syntax identifier for strings containing `System.TimeSpan` format specifiers.</summary>
  public const string TimeSpanFormat;

  /// <summary>The syntax identifier for strings containing URIs.</summary>
  public const string Uri;

  /// <summary>Read `StringSyntaxAttribute.VisualBasic` as a `string` value.</summary>
  public const string VisualBasic;

  /// <summary>The syntax identifier for strings containing XML.</summary>
  public const string Xml;

  /// <summary>Gets the optional arguments associated with the specific syntax employed.</summary>
  public object[] Arguments { get; }

  /// <summary>Gets the identifier of the syntax used.</summary>
  public string Syntax { get; }

  /// <summary>Initializes the `System.Diagnostics.CodeAnalysis.StringSyntaxAttribute` with the identifier of the syntax used.</summary>
  /// <param name="syntax">The syntax identifier.</param>
  public StringSyntaxAttribute(string syntax);

  /// <summary>Initializes the `System.Diagnostics.CodeAnalysis.StringSyntaxAttribute` with the identifier of the syntax used.</summary>
  /// <param name="syntax">The syntax identifier.</param>
  /// <param name="arguments">Optional arguments associated with the specific syntax employed.</param>
  public StringSyntaxAttribute(string syntax, params object[] arguments);
}
