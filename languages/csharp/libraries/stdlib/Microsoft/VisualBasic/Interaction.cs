using Microsoft.VisualBasic;

/// <summary>The `Interaction` module contains procedures used to interact with objects, applications, and systems.</summary>
public class Interaction {

  /// <summary>Activates an application that is already running.</summary>
  /// <param name="ProcessId">`Integer` specifying the Win32 process ID number assigned to this process. You can use the ID returned by the `Microsoft.VisualBasic.Interaction.Shell(System.String,Microsoft.VisualBasic.AppWinStyle,System.Boolean,System.Int32)`, provided it is not zero.</param>
  public static void AppActivate(int ProcessId);

  /// <summary>Activates an application that is already running.</summary>
  /// <param name="Title">`String` expression specifying the title in the title bar of the application you want to activate. You can use the title assigned to the application when it was launched.</param>
  public static void AppActivate(string Title);

  /// <summary>Sounds a tone through the computer's speaker.</summary>
  public static void Beep();

  /// <summary>Executes a method on an object, or sets or returns a property on an object.</summary>
  /// <param name="ObjectRef">Required. `Object`. A pointer to the object exposing the property or method.</param>
  /// <param name="ProcName">Required. `String`. A string expression containing the name of the property or method on the object.</param>
  /// <param name="UseCallType">Required. An enumeration member of type `Microsoft.VisualBasic.CallType` representing the type of procedure being called. The value of `CallType` can be `Method`, `Get`, or `Set`.</param>
  /// <param name="Args">Optional. `ParamArray`. A parameter array containing the arguments to be passed to the property or method being called.</param>
  /// <exception cref="T:System.ArgumentException">Invalid `UseCallType` value; must be `Method`, `Get`, or `Set`.</exception>
  /// <returns>Executes a method on an object, or sets or returns a property on an object.</returns>
  public static object CallByName(object ObjectRef, string ProcName, CallType UseCallType, params object[] Args);

  /// <summary>Selects and returns a value from a list of arguments.</summary>
  /// <param name="Index">Required. `System.Double`. Numeric expression that results in a value between 1 and the number of elements passed in the `Choice` argument.</param>
  /// <param name="Choice">Required. `Object` parameter array. You can supply either a single variable or an expression that evaluates to the `Object` data type, to a list of `Object` variables or expressions separated by commas, or to a single-dimensional array of `Object` elements.</param>
  /// <returns>Selects and returns a value from a list of arguments.</returns>
  public static object Choose(double Index, params object[] Choice);

  /// <summary>Returns the argument portion of the command line used to start Visual Basic or an executable program developed with Visual Basic. The `My` feature provides greater productivity and performance than the `Command` function. For more information, see `Microsoft.VisualBasic.ApplicationServices.ConsoleApplicationBase.CommandLineArgs`.</summary>
  /// <returns>The argument portion of the command line used to start Visual Basic or an executable program developed with Visual Basic. The `My` feature provides greater productivity and performance than the `Command` function. For more information, see `Microsoft.VisualBasic.ApplicationServices.ConsoleApplicationBase.CommandLineArgs`.</returns>
  public static string Command();

  /// <summary>Creates and returns a reference to a COM object. `CreateObject` cannot be used to create instances of classes in Visual Basic unless those classes are explicitly exposed as COM components.</summary>
  /// <param name="ProgId">Required. `String`. The program ID of the object to create.</param>
  /// <param name="ServerName">Optional. `String`. The name of the network server where the object will be created. If `ServerName` is an empty string (""), the local computer is used.</param>
  /// <exception cref="T:System.Exception">Server is unavailable</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No object of the specified type exists.</exception>
  /// <returns>Creates and returns a reference to a COM object. `CreateObject` cannot be used to create instances of classes in Visual Basic unless those classes are explicitly exposed as COM components.</returns>
  public static object CreateObject(string ProgId, string ServerName = "");

  /// <summary>Deletes a section or key setting from an application's entry in the Windows registry. The `My` feature gives you greater productivity and performance in registry operations than the `DeleteSetting` function. For more information, see `Microsoft.VisualBasic.Devices.ServerComputer.Registry` .</summary>
  /// <param name="AppName">Required. `String` expression containing the name of the application or project to which the section or key setting applies.</param>
  /// <param name="Section">Required. `String` expression containing the name of the section from which the key setting is being deleted. If only `AppName` and `Section` are provided, the specified section is deleted along with all related key settings.</param>
  /// <param name="Key">Optional. `String` expression containing the name of the key setting being deleted.</param>
  /// <exception cref="T:System.ArgumentException">User is not logged in.</exception>
  public static void DeleteSetting(string AppName, string Section = default, string Key = default);

  /// <summary>Returns the string associated with an operating-system environment variable.</summary>
  /// <param name="Expression">Required. Expression that evaluates either a string containing the name of an environment variable, or an integer corresponding to the numeric order of an environment string in the environment-string table.</param>
  /// <exception cref="T:System.ArgumentException">`Expression` is missing.</exception>
  /// <returns>The string associated with an operating-system environment variable.</returns>
  public static string Environ(string Expression);

  /// <summary>Returns the string associated with an operating-system environment variable.</summary>
  /// <param name="Expression">Required. Expression that evaluates either a string containing the name of an environment variable, or an integer corresponding to the numeric order of an environment string in the environment-string table.</param>
  /// <exception cref="T:System.ArgumentException">`Expression` is missing.</exception>
  /// <returns>The string associated with an operating-system environment variable.</returns>
  public static string Environ(int Expression);

  /// <summary>Returns a list of key settings and their respective values (originally created with `SaveSetting`) from an application's entry in the Windows registry. Using the `My` feature gives you greater productivity and performance in registry operations than `GetAllSettings`. For more information, see `Microsoft.VisualBasic.Devices.ServerComputer.Registry`.</summary>
  /// <param name="AppName">Required. `String` expression containing the name of the application or project whose key settings are requested.</param>
  /// <param name="Section">Required. `String` expression containing the name of the section whose key settings are requested. `GetAllSettings` returns an object that contains a two-dimensional array of strings. The strings contain all the key settings in the specified section, plus their corresponding values.</param>
  /// <exception cref="T:System.ArgumentException">User is not logged in.</exception>
  /// <returns>A list of key settings and their respective values (originally created with `SaveSetting`) from an application's entry in the Windows registry. Using the `My` feature gives you greater productivity and performance in registry operations than `GetAllSettings`. For more information, see `Microsoft.VisualBasic.Devices.ServerComputer.Registry`.</returns>
  public static string[,] GetAllSettings(string AppName, string Section);

  /// <summary>Returns a reference to an object provided by a COM component.</summary>
  /// <param name="PathName">Optional. `String`. The full path and name of the file containing the object to retrieve. If `PathName` is omitted, `Class` is required.</param>
  /// <param name="Class">Required if `PathName` is not supplied. `String`. A string representing the class of the object. The `Class` argument has the following syntax and parts: `appname``.``objecttype` [1|1] Parameter [1|2] Description [2|1] `appname` [2|2] Required. `String`. The name of the application providing the object. [3|1] `objecttype` [3|2] Required. `String`. The type or class of object to create.</param>
  /// <exception cref="T:System.Exception">No object of the specified class type exists.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No object with the specified path and file name exists.</exception>
  /// <returns>A reference to an object provided by a COM component.</returns>
  public static object GetObject(string PathName = default, string Class = default);

  /// <summary>Returns a key setting value from an application's entry in the Windows registry. The `My` feature gives you greater productivity and performance in registry operations than `GetAllSettings`. For more information, see `Microsoft.VisualBasic.Devices.ServerComputer.Registry`.</summary>
  /// <param name="AppName">Required. `String` expression containing the name of the application or project whose key setting is requested.</param>
  /// <param name="Section">Required. `String` expression containing the name of the section in which the key setting is found.</param>
  /// <param name="Key">Required. `String` expression containing the name of the key setting to return.</param>
  /// <param name="Default">Optional. Expression containing the value to return if no value is set in the `Key` setting. If omitted, `Default` is assumed to be a zero-length string ("").</param>
  /// <exception cref="T:System.ArgumentException">One or more arguments are not `String` expressions, or user is not logged in.</exception>
  /// <returns>A key setting value from an application's entry in the Windows registry. The `My` feature gives you greater productivity and performance in registry operations than `GetAllSettings`.</returns>
  public static string GetSetting(string AppName, string Section, string Key, string Default = "");

  /// <summary>Returns one of two objects, depending on the evaluation of an expression.</summary>
  /// <param name="Expression">Required. `Boolean`. The expression you want to evaluate.</param>
  /// <param name="TruePart">Required. `Object`. Returned if `Expression` evaluates to `True`.</param>
  /// <param name="FalsePart">Required. `Object`. Returned if `Expression` evaluates to `False`.</param>
  /// <returns>Returns one of two objects, depending on the evaluation of an expression.</returns>
  public static object IIf(bool Expression, object TruePart, object FalsePart);

  /// <summary>Displays a prompt in a dialog box, waits for the user to input text or click a button, and then returns a string containing the contents of the text box.</summary>
  /// <param name="Prompt">Required `String` expression displayed as the message in the dialog box. The maximum length of `Prompt` is approximately 1024 characters, depending on the width of the characters used. If `Prompt` consists of more than one line, you can separate the lines using a carriage return character (`Chr(`13`)`), a line feed character (`Chr(`10`)`), or a carriage return/line feed combination (`Chr(`13`)` &amp; `Chr(`10`)`) between each line.</param>
  /// <param name="Title">Optional. `String` expression displayed in the title bar of the dialog box. If you omit `Title`, the application name is placed in the title bar.</param>
  /// <param name="DefaultResponse">Optional. `String` expression displayed in the text box as the default response if no other input is provided. If you omit `DefaultResponse`, the displayed text box is empty.</param>
  /// <param name="XPos">Optional. Numeric expression that specifies, in twips, the distance of the left edge of the dialog box from the left edge of the screen. If you omit `XPos`, the dialog box is centered horizontally.</param>
  /// <param name="YPos">Optional. Numeric expression that specifies, in twips, the distance of the upper edge of the dialog box from the top of the screen. If you omit `YPos`, the dialog box is positioned vertically approximately one-third of the way down the screen.</param>
  /// <returns>Displays a prompt in a dialog box, waits for the user to input text or click a button, and then returns a string containing the contents of the text box.</returns>
  public static string InputBox(string Prompt, string Title = "", string DefaultResponse = "", int XPos = -1, int YPos = -1);

  /// <summary>Displays a message in a dialog box, waits for the user to click a button, and then returns an integer indicating which button the user clicked.</summary>
  /// <param name="Prompt">Required. `String` expression displayed as the message in the dialog box. The maximum length of `Prompt` is approximately 1024 characters, depending on the width of the characters used. If `Prompt` consists of more than one line, you can separate the lines using a carriage return character (`Chr(`13`)`), a line feed character (`Chr(`10`)`), or a carriage return/linefeed character combination (`Chr(`13`)` &amp; `Chr(`10`)`) between each line.</param>
  /// <param name="Buttons">Optional. Numeric expression that is the sum of values specifying the number and type of buttons to display, the icon style to use, the identity of the default button, and the modality of the message box. If you omit `Buttons`, the default value is zero.</param>
  /// <param name="Title">Optional. `String` expression displayed in the title bar of the dialog box. If you omit `Title`, the application name is placed in the title bar.</param>
  /// <exception cref="T:System.ArgumentException">`Prompt` is not a `String` expression, or `Title` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">Process is not running in User Interactive mode.</exception>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">One or more parameters not a member of `MsgBoxResult` or `MsgBoxStyle` enumeration.</exception>
  /// <returns>One of the following values: ```Constant``Value`````OK```1`````Cancel```2`````Abort```3`````Retry```4`````Ignore```5`````Yes```6`````No```7```</returns>
  public static MsgBoxResult MsgBox(object Prompt, MsgBoxStyle Buttons = 0, object Title = default);

  /// <summary>Returns a string representing the calculated range that contains a number.</summary>
  /// <param name="Number">Required. `Long`. Whole number that you want to locate within one of the calculated ranges.</param>
  /// <param name="Start">Required. `Long`. Whole number that indicates the start of the set of calculated ranges. `Start` cannot be less than 0.</param>
  /// <param name="Stop">Required. `Long`. Whole number that indicates the end of the set of calculated ranges. `Stop` cannot be less than or equal to `Start`.</param>
  /// <param name="Interval">Required. `Long`. Whole number that indicates the size of each range calculated between `Start` and `Stop`. `Interval` cannot be less than 1.</param>
  /// <exception cref="T:System.ArgumentException">`Start` &lt; 0, `Stop` &lt;= `Start`, or `Interval` &lt; 1.</exception>
  /// <returns>A string representing the calculated range that contains a number.</returns>
  public static string Partition(long Number, long Start, long Stop, long Interval);

  /// <summary>Saves or creates an application entry in the Windows registry. The `My` feature gives you greater productivity and performance in registry operations than `SaveSetting`. For more information, see `Microsoft.VisualBasic.Devices.ServerComputer.Registry`.</summary>
  /// <param name="AppName">Required. `String` expression containing the name of the application or project to which the setting applies.</param>
  /// <param name="Section">Required. `String` expression containing the name of the section in which the key setting is being saved.</param>
  /// <param name="Key">Required. `String` expression containing the name of the key setting being saved.</param>
  /// <param name="Setting">Required. Expression containing the value to which `Key` is being set.</param>
  /// <exception cref="T:System.ArgumentException">Key registry could not be created, or user is not logged in.</exception>
  public static void SaveSetting(string AppName, string Section, string Key, string Setting);

  /// <summary>Runs an executable program and returns an integer containing the program's process ID if it is still running.</summary>
  /// <param name="PathName">Required. `String`. Name of the program to execute, together with any required arguments and command-line switches. `PathName` can also include the drive and the directory path or folder. If you do not know the path to the program, you can use the `erload:Microsoft.VisualBasic.FileIO.FileSystem.GetFiles` to locate it. For example, you can call `My.Computer.FileSystem.GetFiles("C:\", True, "testFile.txt")`, which returns the full path of every file named `testFile.txt` anywhere on drive C:\.</param>
  /// <param name="Style">Optional. `AppWinStyle`. A value chosen from the `Microsoft.VisualBasic.AppWinStyle` specifying the style of the window in which the program is to run. If `Style` is omitted, `Shell` uses `AppWinStyle.MinimizedFocus`, which starts the program minimized and with focus.</param>
  /// <param name="Wait">Optional. `Boolean`. A value indicating whether the `Shell` function should wait for completion of the program. If `Wait` is omitted, `Shell` uses `False`.</param>
  /// <param name="Timeout">Optional. `Integer`. The number of milliseconds to wait for completion if `Wait` is `True`. If `Timeout` is omitted, `Shell` uses -1, which means there is no timeout and `Shell` does not return until the program finishes. Therefore, if you omit `Timeout` or set it to -1, it is possible that `Shell` might never return control to your program.</param>
  /// <exception cref="T:System.ArgumentException">`Style` is not within range 0 through 9, inclusive.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`Shell` cannot find the `PathName` file.</exception>
  /// <exception cref="T:System.NullReferenceException">`PathName` is `Nothing`.</exception>
  /// <returns>An integer containing the program's process ID if it is still running. 0 if the program already finished executing.</returns>
  public static int Shell(string PathName, AppWinStyle Style = 2, bool Wait = false, int Timeout = -1);

  /// <summary>Evaluates a list of expressions and returns an `Object` value corresponding to the first expression in the list that is `True`.</summary>
  /// <param name="VarExpr">Required. `Object` parameter array. Must have an even number of elements. You can supply a list of `Object` variables or expressions separated by commas, or a single-dimensional array of `Object` elements.</param>
  /// <exception cref="T:System.ArgumentException">Number of arguments is odd.</exception>
  /// <returns>Evaluates a list of expressions and returns an `Object` value corresponding to the first expression in the list that is `True`.</returns>
  public static object Switch(params object[] VarExpr);
}
