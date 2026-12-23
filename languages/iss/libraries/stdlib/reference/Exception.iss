/// Escapes from the current execution path without reporting an error. Abort raises a special "silent exception" which operates like any other exception, but does not display an error message to the end user.
procedure Abort();

/// Raises an exception with the specified message.
procedure RaiseException(const Msg: String);

/// Reraises the current exception from an except section. Does nothing if there is no current exception.
procedure RaiseLastException();

/// Returns the message associated with the current exception. This function should only be called from within an except section, or a function called from an except section.
function GetExceptionMessage(): String;

/// Shows the message associated with the current exception in a message box. This function should only be called from within an except section, or a function called from an except section.
procedure ShowExceptionMessage();
