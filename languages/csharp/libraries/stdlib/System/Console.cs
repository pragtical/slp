using System;

/// <summary>Represents the standard input, output, and error streams for console applications. This class cannot be inherited.</summary>
public class Console {

  /// <summary>Gets or sets the background color of the console.</summary>
  /// <exception cref="T:System.ArgumentException">The color specified in a set operation is not a valid member of `System.ConsoleColor`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A value that specifies the background color of the console; that is, the color that appears behind each character. The default is black.</returns>
  public static ConsoleColor BackgroundColor { get; set; }

  /// <summary>Gets or sets the height of the buffer area.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than or equal to zero. -or- The value in a set operation is greater than or equal to `System.Int16.MaxValue`. -or- The value in a set operation is less than `System.Console.WindowTop` + `System.Console.WindowHeight`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The current height, in rows, of the buffer area.</returns>
  public static int BufferHeight { get; set; }

  /// <summary>Gets or sets the width of the buffer area.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than or equal to zero. -or- The value in a set operation is greater than or equal to `System.Int16.MaxValue`. -or- The value in a set operation is less than `System.Console.WindowLeft` + `System.Console.WindowWidth`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The current width, in columns, of the buffer area.</returns>
  public static int BufferWidth { get; set; }

  /// <summary>Gets a value indicating whether the CAPS LOCK keyboard toggle is turned on or turned off.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The get operation is invoked on an operating system other than Windows.</exception>
  /// <returns>`true` if CAPS LOCK is turned on; `false` if CAPS LOCK is turned off.</returns>
  public static bool CapsLock { get; }

  /// <summary>Gets or sets the column position of the cursor within the buffer area.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than zero. -or- The value in a set operation is greater than or equal to `System.Console.BufferWidth`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The current position, in columns, of the cursor.</returns>
  public static int CursorLeft { get; set; }

  /// <summary>Gets or sets the height of the cursor within a character cell.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified in a set operation is less than 1 or greater than 100.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The size of the cursor expressed as a percentage of the height of a character cell. The property value ranges from 1 to 100.</returns>
  public static int CursorSize { get; set; }

  /// <summary>Gets or sets the row position of the cursor within the buffer area.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than zero. -or- The value in a set operation is greater than or equal to `System.Console.BufferHeight`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The current position, in rows, of the cursor.</returns>
  public static int CursorTop { get; set; }

  /// <summary>Gets or sets a value indicating whether the cursor is visible.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The get operation is invoked on an operating system other than Windows.</exception>
  /// <returns>`true` if the cursor is visible; otherwise, `false`.</returns>
  public static bool CursorVisible { get; set; }

  /// <summary>Gets the standard error output stream.</summary>
  /// <returns>A `System.IO.TextWriter` that represents the standard error output stream.</returns>
  public static TextWriter Error { get; }

  /// <summary>Gets or sets the foreground color of the console.</summary>
  /// <exception cref="T:System.ArgumentException">The color specified in a set operation is not a valid member of `System.ConsoleColor`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A `System.ConsoleColor` that specifies the foreground color of the console; that is, the color of each character that is displayed. The default is gray.</returns>
  public static ConsoleColor ForegroundColor { get; set; }

  /// <summary>Gets the standard input stream.</summary>
  /// <returns>A `System.IO.TextReader` that represents the standard input stream.</returns>
  public static TextReader In { get; }

  /// <summary>Gets or sets the encoding the console uses to read input.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property value in a set operation is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred during the execution of this operation.</exception>
  /// <exception cref="T:System.Security.SecurityException">Your application does not have permission to perform this operation.</exception>
  /// <returns>The encoding used to read console input.</returns>
  public static Encoding InputEncoding { get; set; }

  /// <summary>Gets a value that indicates whether the error output stream has been redirected from the standard error stream.</summary>
  /// <returns>`true` if error output is redirected; otherwise, `false`.</returns>
  public static bool IsErrorRedirected { get; }

  /// <summary>Gets a value that indicates whether input has been redirected from the standard input stream.</summary>
  /// <returns>`true` if input is redirected; otherwise, `false`.</returns>
  public static bool IsInputRedirected { get; }

  /// <summary>Gets a value that indicates whether output has been redirected from the standard output stream.</summary>
  /// <returns>`true` if output is redirected; otherwise, `false`.</returns>
  public static bool IsOutputRedirected { get; }

  /// <summary>Gets a value indicating whether a key press is available in the input stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.InvalidOperationException">Standard input is redirected to a file instead of the keyboard.</exception>
  /// <returns>`true` if a key press is available; otherwise, `false`.</returns>
  public static bool KeyAvailable { get; }

  /// <summary>Gets the largest possible number of console window rows, based on the current font and screen resolution.</summary>
  /// <returns>The height of the largest possible console window measured in rows.</returns>
  public static int LargestWindowHeight { get; }

  /// <summary>Gets the largest possible number of console window columns, based on the current font and screen resolution.</summary>
  /// <returns>The width of the largest possible console window measured in columns.</returns>
  public static int LargestWindowWidth { get; }

  /// <summary>Gets a value indicating whether the NUM LOCK keyboard toggle is turned on or turned off.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The get operation is invoked on an operating system other than Windows.</exception>
  /// <returns>`true` if NUM LOCK is turned on; `false` if NUM LOCK is turned off.</returns>
  public static bool NumberLock { get; }

  /// <summary>Gets the standard output stream.</summary>
  /// <returns>A `System.IO.TextWriter` that represents the standard output stream.</returns>
  public static TextWriter Out { get; }

  /// <summary>Gets or sets the encoding the console uses to write output.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property value in a set operation is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred during the execution of this operation.</exception>
  /// <exception cref="T:System.Security.SecurityException">Your application does not have permission to perform this operation.</exception>
  /// <returns>The encoding used to write console output.</returns>
  public static Encoding OutputEncoding { get; set; }

  /// <summary>Gets or sets the title to display in the console title bar.</summary>
  /// <exception cref="T:System.InvalidOperationException">In a get operation, the retrieved title is longer than 24500 characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a set operation, the specified title is longer than 24500 characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the specified title is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The get operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The string to be displayed in the title bar of the console. The maximum length of the title string is 24500 characters.</returns>
  public static string Title { get; set; }

  /// <summary>Gets or sets a value indicating whether the combination of the `System.ConsoleModifiers.Control` modifier key and `System.ConsoleKey.C` console key (Ctrl+C) is treated as ordinary input or as an interruption that is handled by the operating system.</summary>
  /// <exception cref="T:System.IO.IOException">Unable to get or set the input mode of the console input buffer.</exception>
  /// <returns>`true` if Ctrl+C is treated as ordinary input; otherwise, `false`.</returns>
  public static bool TreatControlCAsInput { get; set; }

  /// <summary>Gets or sets the height of the console window area.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `System.Console.WindowWidth` property or the value of the `System.Console.WindowHeight` property is less than or equal to 0. -or- The value of the `System.Console.WindowHeight` property plus the value of the `System.Console.WindowTop` property is greater than or equal to `System.Int16.MaxValue`. -or- The value of the `System.Console.WindowWidth` property or the value of the `System.Console.WindowHeight` property is greater than the largest possible window width or height for the current screen resolution and console font.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading or writing information.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The height of the console window measured in rows.</returns>
  public static int WindowHeight { get; set; }

  /// <summary>Gets or sets the leftmost position of the console window area relative to the screen buffer.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a set operation, the value to be assigned is less than zero. -or- As a result of the assignment, `System.Console.WindowLeft` plus `System.Console.WindowWidth` would exceed `System.Console.BufferWidth`.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading or writing information.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The leftmost console window position measured in columns.</returns>
  public static int WindowLeft { get; set; }

  /// <summary>Gets or sets the top position of the console window area relative to the screen buffer.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a set operation, the value to be assigned is less than zero. -or- As a result of the assignment, `System.Console.WindowTop` plus `System.Console.WindowHeight` would exceed `System.Console.BufferHeight`.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading or writing information.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The uppermost console window position measured in rows.</returns>
  public static int WindowTop { get; set; }

  /// <summary>Gets or sets the width of the console window.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `System.Console.WindowWidth` property or the value of the `System.Console.WindowHeight` property is less than or equal to 0. -or- The value of the `System.Console.WindowHeight` property plus the value of the `System.Console.WindowTop` property is greater than or equal to `System.Int16.MaxValue`. -or- The value of the `System.Console.WindowWidth` property or the value of the `System.Console.WindowHeight` property is greater than the largest possible window width or height for the current screen resolution and console font.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading or writing information.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The set operation is invoked on an operating system other than Windows.</exception>
  /// <returns>The width of the console window measured in columns.</returns>
  public static int WindowWidth { get; set; }

  /// <summary>Occurs when the `System.ConsoleModifiers.Control` modifier key (Ctrl) and either the `System.ConsoleKey.C` console key (C) or the Break key are pressed simultaneously (Ctrl+C or Ctrl+Break).</summary>
  public static event ConsoleCancelEventHandler CancelKeyPress;

  /// <summary>Plays the sound of a beep through the console speaker.</summary>
  /// <exception cref="T:System.Security.HostProtectionException">This method was executed on a server, such as SQL Server, that does not permit access to a user interface.</exception>
  public static void Beep();

  /// <summary>Plays the sound of a beep of a specified frequency and duration through the console speaker.</summary>
  /// <param name="frequency">The frequency of the beep, ranging from 37 to 32767 hertz.</param>
  /// <param name="duration">The duration of the beep measured in milliseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`frequency` is less than 37 or more than 32767 hertz. -or- `duration` is less than or equal to zero.</exception>
  /// <exception cref="T:System.Security.HostProtectionException">This method was executed on a server, such as SQL Server, that does not permit access to the console.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void Beep(int frequency, int duration);

  /// <summary>Clears the console buffer and corresponding console window of display information.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Clear();

  /// <summary>Gets the position of the cursor.</summary>
  /// <returns>The column and row position of the cursor.</returns>
  public static ValueTuple<int,int> GetCursorPosition();

  /// <summary>Copies a specified source area of the screen buffer to a specified destination area.</summary>
  /// <param name="sourceLeft">The leftmost column of the source area.</param>
  /// <param name="sourceTop">The topmost row of the source area.</param>
  /// <param name="sourceWidth">The number of columns in the source area.</param>
  /// <param name="sourceHeight">The number of rows in the source area.</param>
  /// <param name="targetLeft">The leftmost column of the destination area.</param>
  /// <param name="targetTop">The topmost row of the destination area.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">One or more of the parameters is less than zero. -or- `sourceLeft` or `targetLeft` is greater than or equal to `System.Console.BufferWidth`. -or- `sourceTop` or `targetTop` is greater than or equal to `System.Console.BufferHeight`. -or- `sourceTop` + `sourceHeight` is greater than or equal to `System.Console.BufferHeight`. -or- `sourceLeft` + `sourceWidth` is greater than or equal to `System.Console.BufferWidth`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void MoveBufferArea(int sourceLeft, int sourceTop, int sourceWidth, int sourceHeight, int targetLeft, int targetTop);

  /// <summary>Copies a specified source area of the screen buffer to a specified destination area.</summary>
  /// <param name="sourceLeft">The leftmost column of the source area.</param>
  /// <param name="sourceTop">The topmost row of the source area.</param>
  /// <param name="sourceWidth">The number of columns in the source area.</param>
  /// <param name="sourceHeight">The number of rows in the source area.</param>
  /// <param name="targetLeft">The leftmost column of the destination area.</param>
  /// <param name="targetTop">The topmost row of the destination area.</param>
  /// <param name="sourceChar">The character used to fill the source area.</param>
  /// <param name="sourceForeColor">The foreground color used to fill the source area.</param>
  /// <param name="sourceBackColor">The background color used to fill the source area.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">One or more of the parameters is less than zero. -or- `sourceLeft` or `targetLeft` is greater than or equal to `System.Console.BufferWidth`. -or- `sourceTop` or `targetTop` is greater than or equal to `System.Console.BufferHeight`. -or- `sourceTop` + `sourceHeight` is greater than or equal to `System.Console.BufferHeight`. -or- `sourceLeft` + `sourceWidth` is greater than or equal to `System.Console.BufferWidth`.</exception>
  /// <exception cref="T:System.ArgumentException">One or both of the color parameters is not a member of the `System.ConsoleColor` enumeration.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void MoveBufferArea(int sourceLeft, int sourceTop, int sourceWidth, int sourceHeight, int targetLeft, int targetTop, char sourceChar, ConsoleColor sourceForeColor, ConsoleColor sourceBackColor);

  /// <summary>Acquires the standard error stream.</summary>
  /// <returns>The standard error stream.</returns>
  public static Stream OpenStandardError();

  /// <summary>Acquires the standard error stream, which is set to a specified buffer size.</summary>
  /// <param name="bufferSize">This parameter has no effect, but its value must be greater than or equal to zero.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero.</exception>
  /// <returns>The standard error stream.</returns>
  public static Stream OpenStandardError(int bufferSize);

  /// <summary>Call `Console.OpenStandardErrorHandle()` to obtain a `SafeFileHandle` value.</summary>
  public static SafeFileHandle OpenStandardErrorHandle();

  /// <summary>Acquires the standard input stream.</summary>
  /// <returns>The standard input stream.</returns>
  public static Stream OpenStandardInput();

  /// <summary>Acquires the standard input stream, which is set to a specified buffer size.</summary>
  /// <param name="bufferSize">This parameter has no effect, but its value must be greater than or equal to zero.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero.</exception>
  /// <returns>The standard input stream.</returns>
  public static Stream OpenStandardInput(int bufferSize);

  /// <summary>Call `Console.OpenStandardInputHandle()` to obtain a `SafeFileHandle` value.</summary>
  public static SafeFileHandle OpenStandardInputHandle();

  /// <summary>Acquires the standard output stream.</summary>
  /// <returns>The standard output stream.</returns>
  public static Stream OpenStandardOutput();

  /// <summary>Acquires the standard output stream, which is set to a specified buffer size.</summary>
  /// <param name="bufferSize">This parameter has no effect, but its value must be greater than or equal to zero.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero.</exception>
  /// <returns>The standard output stream.</returns>
  public static Stream OpenStandardOutput(int bufferSize);

  /// <summary>Call `Console.OpenStandardOutputHandle()` to obtain a `SafeFileHandle` value.</summary>
  public static SafeFileHandle OpenStandardOutputHandle();

  /// <summary>Reads the next character from the standard input stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The next character from the input stream, or negative one (-1) if there are currently no more characters to be read.</returns>
  public static int Read();

  /// <summary>Obtains the next character or function key pressed by the user. The pressed key is displayed in the console window.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Console.In` property is redirected from some stream other than the console.</exception>
  /// <returns>An object that describes the `System.ConsoleKey` constant and Unicode character, if any, that correspond to the pressed console key. The `System.ConsoleKeyInfo` object also describes, in a bitwise combination of `System.ConsoleModifiers` values, whether one or more Shift, Alt, or Ctrl modifier keys was pressed simultaneously with the console key.</returns>
  public static ConsoleKeyInfo ReadKey();

  /// <summary>Obtains the next character or function key pressed by the user. The pressed key is optionally displayed in the console window.</summary>
  /// <param name="intercept">Determines whether to display the pressed key in the console window. `true` to not display the pressed key; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Console.In` property is redirected from some stream other than the console.</exception>
  /// <returns>An object that describes the `System.ConsoleKey` constant and Unicode character, if any, that correspond to the pressed console key. The `System.ConsoleKeyInfo` object also describes, in a bitwise combination of `System.ConsoleModifiers` values, whether one or more Shift, Alt, or Ctrl modifier keys was pressed simultaneously with the console key.</returns>
  public static ConsoleKeyInfo ReadKey(bool intercept);

  /// <summary>Reads the next line of characters from the standard input stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line of characters is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The next line of characters from the input stream, or `null` if no more lines are available.</returns>
  public static string ReadLine();

  /// <summary>Sets the foreground and background console colors to their defaults.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void ResetColor();

  /// <summary>Sets the height and width of the screen buffer area to the specified values.</summary>
  /// <param name="width">The width of the buffer area measured in columns.</param>
  /// <param name="height">The height of the buffer area measured in rows.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`height` or `width` is less than or equal to zero. -or- `height` or `width` is greater than or equal to `System.Int16.MaxValue`. -or- `width` is less than `System.Console.WindowLeft` + `System.Console.WindowWidth`. -or- `height` is less than `System.Console.WindowTop` + `System.Console.WindowHeight`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void SetBufferSize(int width, int height);

  /// <summary>Sets the position of the cursor.</summary>
  /// <param name="left">The column position of the cursor. Columns are numbered from left to right starting at 0.</param>
  /// <param name="top">The row position of the cursor. Rows are numbered from top to bottom starting at 0.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`left` or `top` is less than zero. -or- `left` is greater than or equal to `System.Console.BufferWidth`. -or- `top` is greater than or equal to `System.Console.BufferHeight`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void SetCursorPosition(int left, int top);

  /// <summary>Sets the `System.Console.Error` property to the specified `System.IO.TextWriter` object.</summary>
  /// <param name="newError">A stream that is the new standard error output.</param>
  /// <exception cref="T:System.ArgumentNullException">`newError` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void SetError(TextWriter newError);

  /// <summary>Sets the `System.Console.In` property to the specified `System.IO.TextReader` object.</summary>
  /// <param name="newIn">A stream that is the new standard input.</param>
  /// <exception cref="T:System.ArgumentNullException">`newIn` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void SetIn(TextReader newIn);

  /// <summary>Sets the `System.Console.Out` property to target the `System.IO.TextWriter` object.</summary>
  /// <param name="newOut">A text writer to be used as the new standard output.</param>
  /// <exception cref="T:System.ArgumentNullException">`newOut` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void SetOut(TextWriter newOut);

  /// <summary>Sets the position of the console window relative to the screen buffer.</summary>
  /// <param name="left">The column position of the upper left corner of the console window.</param>
  /// <param name="top">The row position of the upper left corner of the console window.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`left` or `top` is less than zero. -or- `left` + `System.Console.WindowWidth` is greater than `System.Console.BufferWidth`. -or- `top` + `System.Console.WindowHeight` is greater than `System.Console.BufferHeight`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void SetWindowPosition(int left, int top);

  /// <summary>Sets the height and width of the console window to the specified values.</summary>
  /// <param name="width">The width of the console window measured in columns.</param>
  /// <param name="height">The height of the console window measured in rows.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`width` or `height` is less than or equal to zero. -or- `width` plus `System.Console.WindowLeft` or `height` plus `System.Console.WindowTop` is greater than or equal to `System.Int16.MaxValue`. -or- `width` or `height` is greater than the largest possible window width or height for the current screen resolution and console font.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to perform this action.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows.</exception>
  public static void SetWindowSize(int width, int height);

  /// <summary>Writes the text representation of the specified Boolean value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(bool value);

  /// <summary>Writes the specified Unicode character value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(char value);

  /// <summary>Writes the specified array of Unicode characters to the standard output stream.</summary>
  /// <param name="buffer">A Unicode character array.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(char[] buffer);

  /// <summary>Writes the specified subarray of Unicode characters to the standard output stream.</summary>
  /// <param name="buffer">An array of Unicode characters.</param>
  /// <param name="index">The starting position in `buffer`.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` plus `count` specify a position that is not within `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of the specified `System.Decimal` value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(decimal value);

  /// <summary>Writes the text representation of the specified double-precision floating-point value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(double value);

  /// <summary>Writes the text representation of the specified 32-bit signed integer value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(int value);

  /// <summary>Writes the text representation of the specified 64-bit signed integer value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(long value);

  /// <summary>Writes the text representation of the specified object to the standard output stream.</summary>
  /// <param name="value">The value to write, or `null`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(object value);

  /// <summary>Writes the text representation of the specified single-precision floating-point value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(float value);

  /// <summary>Writes the specified string value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(string value);

  /// <summary>Call `Console.Write(value)`.</summary>
  public static void Write(ReadOnlySpan<char> value);

  /// <summary>Writes the text representation of the specified object to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">An object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void Write(string format, object arg0);

  /// <summary>Writes the text representation of the specified objects to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to write using `format`.</param>
  /// <param name="arg1">The second object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void Write(string format, object arg0, object arg1);

  /// <summary>Writes the text representation of the specified objects to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to write using `format`.</param>
  /// <param name="arg1">The second object to write using `format`.</param>
  /// <param name="arg2">The third object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void Write(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes the text representation of the specified array of objects to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An array of objects to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` or `arg` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void Write(string format, params object[] arg);

  /// <summary>Writes the text representation of the specified span of objects to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">A span of objects to write using format.</param>
  public static void Write(string format, ReadOnlySpan<object> arg);

  /// <summary>Writes the text representation of the specified 32-bit unsigned integer value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(uint value);

  /// <summary>Writes the text representation of the specified 64-bit unsigned integer value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(ulong value);

  /// <summary>Writes the current line terminator to the standard output stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine();

  /// <summary>Writes the text representation of the specified Boolean value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(bool value);

  /// <summary>Writes the specified Unicode character, followed by the current line terminator, value to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(char value);

  /// <summary>Writes the specified array of Unicode characters, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="buffer">A Unicode character array.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(char[] buffer);

  /// <summary>Writes the specified subarray of Unicode characters, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="buffer">An array of Unicode characters.</param>
  /// <param name="index">The starting position in `buffer`.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` plus `count` specify a position that is not within `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of the specified `System.Decimal` value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(decimal value);

  /// <summary>Writes the text representation of the specified double-precision floating-point value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(double value);

  /// <summary>Writes the text representation of the specified 32-bit signed integer value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(int value);

  /// <summary>Writes the text representation of the specified 64-bit signed integer value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(long value);

  /// <summary>Writes the text representation of the specified object, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(object value);

  /// <summary>Writes the text representation of the specified single-precision floating-point value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(float value);

  /// <summary>Writes the specified string value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(string value);

  /// <summary>Call `Console.WriteLine(value)`.</summary>
  public static void WriteLine(ReadOnlySpan<char> value);

  /// <summary>Writes the text representation of the specified object, followed by the current line terminator, to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">An object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void WriteLine(string format, object arg0);

  /// <summary>Writes the text representation of the specified objects, followed by the current line terminator, to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to write using `format`.</param>
  /// <param name="arg1">The second object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void WriteLine(string format, object arg0, object arg1);

  /// <summary>Writes the text representation of the specified objects, followed by the current line terminator, to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to write using `format`.</param>
  /// <param name="arg1">The second object to write using `format`.</param>
  /// <param name="arg2">The third object to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void WriteLine(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes the text representation of the specified array of objects, followed by the current line terminator, to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An array of objects to write using `format`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`format` or `arg` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format specification in `format` is invalid.</exception>
  public static void WriteLine(string format, params object[] arg);

  /// <summary>Writes the text representation of the specified span of objects, followed by the current line terminator, to the standard output stream using the specified format information.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">A span of objects to write using format.</param>
  public static void WriteLine(string format, ReadOnlySpan<object> arg);

  /// <summary>Writes the text representation of the specified 32-bit unsigned integer value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(uint value);

  /// <summary>Writes the text representation of the specified 64-bit unsigned integer value, followed by the current line terminator, to the standard output stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void WriteLine(ulong value);
}
