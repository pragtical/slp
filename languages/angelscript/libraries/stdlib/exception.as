/// Explicitly throw an exception. The string should identify the type of exception, for
/// logging or treating.
void throw(const string &in exception);

/// Get the exception string for the last exception thrown.
string getExceptionInfo();
