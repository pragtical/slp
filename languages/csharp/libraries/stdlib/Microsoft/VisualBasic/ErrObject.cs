using Microsoft.VisualBasic;

/// <summary>The `ErrObject` module contains properties and procedures used to identify and handle run-time errors using the `Err` object.</summary>
public class ErrObject {

  /// <summary>Returns or sets a `String` expression containing a descriptive string associated with an error. Read/write.</summary>
  /// <returns>Returns or sets a `String` expression containing a descriptive string associated with an error. Read/write.</returns>
  public string Description { get; set; }

  /// <summary>Gets an integer indicating the line number of the last executed statement.</summary>
  /// <returns>The line number of the last executed statement.</returns>
  public int Erl { get; }

  /// <summary>Returns or sets an `Integer` containing the context ID for a topic in a Help file. Read/write.</summary>
  /// <returns>Returns or sets an `Integer` containing the context ID for a topic in a Help file. Read/write.</returns>
  public int HelpContext { get; set; }

  /// <summary>Returns or sets a `String` expression containing the fully qualified path to a Help file. Read/write.</summary>
  /// <returns>Returns or sets a `String` expression containing the fully qualified path to a Help file. Read/write.</returns>
  public string HelpFile { get; set; }

  /// <summary>Gets a system error code produced by a call to a dynamic-link library (DLL).</summary>
  /// <returns>A system error code produced by a call to a dynamic-link library (DLL).</returns>
  public int LastDllError { get; }

  /// <summary>Returns or sets a numeric value specifying an error. Read/write.</summary>
  /// <exception cref="T:System.ArgumentException">`Number` is greater than 65535.</exception>
  /// <returns>Returns or sets a numeric value specifying an error. Read/write.</returns>
  public int Number { get; set; }

  /// <summary>Returns or sets a `String` expression specifying the name of the object or application that originally generated the error. Read/write.</summary>
  /// <returns>Returns or sets a `String` expression specifying the name of the object or application that originally generated the error. Read/write.</returns>
  public string Source { get; set; }

  /// <summary>Clears all property settings of the `Err` object.</summary>
  public void Clear();

  /// <summary>Returns the exception representing the error that occurred.</summary>
  /// <returns>The exception representing the error that occurred.</returns>
  public Exception GetException();

  /// <summary>Generates a run-time error; can be used instead of the `Error` statement.</summary>
  /// <param name="Number">Required. `Long` integer that identifies the nature of the error. Visual Basic errors are in the range 0-65535; the range 0-512 is reserved for system errors; the range 513-65535 is available for user-defined errors. When setting the `Number` property to your own error code in a class module, you add your error code number to the `vbObjectError` constant. For example, to generate the error number 513, assign `vbObjectError + 513` to the `Number` property.</param>
  /// <param name="Source">Optional. `String` expression naming the object or application that generated the error. When setting this property for an object, use the form `project`.`class`. If `Source` is not specified, the process ID of the current Visual Basic project is used.</param>
  /// <param name="Description">Optional. `String` expression describing the error. If unspecified, the value in the `Number` property is examined. If it can be mapped to a Visual Basic run-time error code, the string that would be returned by the `Error` function is used as the `Description` property. If there is no Visual Basic error corresponding to the `Number` property, the "Application-defined or object-defined error" message is used.</param>
  /// <param name="HelpFile">Optional. The fully qualified path to the Help file in which help on this error can be found. If unspecified, Visual Basic uses the fully qualified drive, path, and file name of the Visual Basic Help file.</param>
  /// <param name="HelpContext">Optional. The context ID identifying a topic within `HelpFile` that provides help for the error. If omitted, the Visual Basic Help-file context ID for the error corresponding to the `Number` property is used, if it exists.</param>
  public void Raise(int Number, object Source = default, object Description = default, object HelpFile = default, object HelpContext = default);
}
