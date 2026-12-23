using Microsoft.VisualBasic.FileIO;

/// <summary>Provides methods and properties for parsing structured text files.</summary>
public class TextFieldParser {

  /// <summary>Defines comment tokens. A comment token is a string that, when placed at the beginning of a line, indicates that the line is a comment and should be ignored by the parser.</summary>
  /// <exception cref="T:System.ArgumentException">A comment token includes white space.</exception>
  /// <returns>A string array that contains all of the comment tokens for the `Microsoft.VisualBasic.FileIO.TextFieldParser` object.</returns>
  public string[] CommentTokens { get; set; }

  /// <summary>Defines the delimiters for a text file.</summary>
  /// <exception cref="T:System.ArgumentException">A delimiter value is set to a newline character, an empty string, or `Nothing`.</exception>
  /// <returns>A string array that contains all of the field delimiters for the `Microsoft.VisualBasic.FileIO.TextFieldParser` object.</returns>
  public string[] Delimiters { get; set; }

  /// <summary>Returns `True` if there are no non-blank, non-comment lines between the current cursor position and the end of the file.</summary>
  /// <returns>`True` if there is no more data to read; otherwise, `False`.</returns>
  public bool EndOfData { get; }

  /// <summary>Returns the line that caused the most recent `Microsoft.VisualBasic.FileIO.MalformedLineException` exception.</summary>
  /// <returns>The line that caused the most recent `Microsoft.VisualBasic.FileIO.MalformedLineException` exception.</returns>
  public string ErrorLine { get; }

  /// <summary>Returns the number of the line that caused the most recent `Microsoft.VisualBasic.FileIO.MalformedLineException` exception.</summary>
  /// <returns>The number of the line that caused the most recent `Microsoft.VisualBasic.FileIO.MalformedLineException` exception.</returns>
  public long ErrorLineNumber { get; }

  /// <summary>Denotes the width of each column in the text file being parsed.</summary>
  /// <exception cref="T:System.ArgumentException">A width value in any location other than the last entry of the array is less than or equal to zero.</exception>
  /// <returns>An integer array that contains the width of each column in the text file that is being parsed.</returns>
  public int[] FieldWidths { get; set; }

  /// <summary>Denotes whether fields are enclosed in quotation marks when a delimited file is being parsed.</summary>
  /// <returns>`True` if fields are enclosed in quotation marks; otherwise, `False`.</returns>
  public bool HasFieldsEnclosedInQuotes { get; set; }

  /// <summary>Returns the current line number, or returns -1 if no more characters are available in the stream.</summary>
  /// <returns>The current line number.</returns>
  public long LineNumber { get; }

  /// <summary>Indicates whether the file to be parsed is delimited or fixed-width.</summary>
  /// <returns>A `Microsoft.VisualBasic.FileIO.TextFieldParser.TextFieldType` value that indicates whether the file to be parsed is delimited or fixed-width.</returns>
  public FieldType TextFieldType { get; set; }

  /// <summary>Indicates whether leading and trailing white space should be trimmed from field values.</summary>
  /// <returns>`True` if leading and trailing white space should be trimmed from field values; otherwise, `False`.</returns>
  public bool TrimWhiteSpace { get; set; }

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="stream">`System.IO.Stream`. The stream to be parsed.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `Nothing`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` cannot be read from.</exception>
  public TextFieldParser(Stream stream);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="stream">`System.IO.Stream`. The stream to be parsed.</param>
  /// <param name="defaultEncoding">`System.Text.Encoding`. The character encoding to use if encoding is not determined from file. Default is `System.Text.Encoding.UTF8`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `defaultEncoding` is `Nothing`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` cannot be read from.</exception>
  public TextFieldParser(Stream stream, Encoding defaultEncoding);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="stream">`System.IO.Stream`. The stream to be parsed.</param>
  /// <param name="defaultEncoding">`System.Text.Encoding`. The character encoding to use if encoding is not determined from file. Default is `System.Text.Encoding.UTF8`.</param>
  /// <param name="detectEncoding">`Boolean`. Indicates whether to look for byte order marks at the beginning of the file. Default is `True`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `defaultEncoding` is `Nothing`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` cannot be read from.</exception>
  public TextFieldParser(Stream stream, Encoding defaultEncoding, bool detectEncoding);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="stream">`System.IO.Stream`. The stream to be parsed.</param>
  /// <param name="defaultEncoding">`System.Text.Encoding`. The character encoding to use if encoding is not determined from file. Default is `System.Text.Encoding.UTF8`.</param>
  /// <param name="detectEncoding">`Boolean`. Indicates whether to look for byte order marks at the beginning of the file. Default is `True`.</param>
  /// <param name="leaveOpen">`Boolean`. Indicates whether to leave `stream` open when the `TextFieldParser` object is closed. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `defaultEncoding` is `Nothing`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` cannot be read from.</exception>
  public TextFieldParser(Stream stream, Encoding defaultEncoding, bool detectEncoding, bool leaveOpen);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="reader">`System.IO.TextReader`. The `System.IO.TextReader` stream to be parsed.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `Nothing`.</exception>
  public TextFieldParser(TextReader reader);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="path">`String`. The complete path of the file to be parsed.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is an empty string.</exception>
  public TextFieldParser(string path);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="path">`String`. The complete path of the file to be parsed.</param>
  /// <param name="defaultEncoding">`System.Text.Encoding`. The character encoding to use if encoding is not determined from file. Default is `System.Text.Encoding.UTF8`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is an empty string or `defaultEncoding` is `Nothing`.</exception>
  public TextFieldParser(string path, Encoding defaultEncoding);

  /// <summary>Initializes a new instance of the `TextFieldParser` class.</summary>
  /// <param name="path">`String`. The complete path of the file to be parsed.</param>
  /// <param name="defaultEncoding">`System.Text.Encoding`. The character encoding to use if encoding is not determined from file. Default is `System.Text.Encoding.UTF8`.</param>
  /// <param name="detectEncoding">`Boolean`. Indicates whether to look for byte order marks at the beginning of the file. Default is `True`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is an empty string or `defaultEncoding` is `Nothing`.</exception>
  public TextFieldParser(string path, Encoding defaultEncoding, bool detectEncoding);

  /// <summary>Closes the current `TextFieldParser` object.</summary>
  public void Close();

  /// <summary>Reads the specified number of characters without advancing the cursor.</summary>
  /// <param name="numberOfChars">The number of characters to read. Required.</param>
  /// <exception cref="T:System.ArgumentException">`numberOfChars` is less than 0.</exception>
  /// <returns>A string that contains the specified number of characters read.</returns>
  public string PeekChars(int numberOfChars);

  /// <summary>Reads all fields on the current line, returns them as an array of strings, and advances the cursor to the next line containing data.</summary>
  /// <exception cref="T:Microsoft.VisualBasic.FileIO.MalformedLineException">A field cannot be parsed by using the specified format.</exception>
  /// <returns>An array of strings that contains field values for the current line.</returns>
  public string[] ReadFields();

  /// <summary>Returns the current line as a string and advances the cursor to the next line.</summary>
  /// <returns>The current line from the file or stream.</returns>
  public string ReadLine();

  /// <summary>Reads the remainder of the text file and returns it as a string.</summary>
  /// <returns>The remaining text from the file or stream.</returns>
  public string ReadToEnd();

  /// <summary>Sets the delimiters for the reader to the specified values, and sets the field type to `Delimited`.</summary>
  /// <param name="delimiters">Array of type `String`.</param>
  /// <exception cref="T:System.ArgumentException">A delimiter is zero-length.</exception>
  public void SetDelimiters(params string[] delimiters);

  /// <summary>Sets the delimiters for the reader to the specified values.</summary>
  /// <param name="fieldWidths">Array of `Integer`.</param>
  public void SetFieldWidths(params int[] fieldWidths);

  /// <summary>Releases resources used by the `Microsoft.VisualBasic.FileIO.TextFieldParser` object.</summary>
  public void Dispose();
}
