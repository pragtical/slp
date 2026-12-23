/// Write the supplied text to standard output without adding a line break. End the text
/// with `\n` when printing a complete line.
void print(const string &in line);

/// Gets a line from the standard input.
string getInput();

/// Gets the command line arguments as an array.
array<string>@ getCommandLineArgs();

/// Run a system command and return its exit status. Failures can return `-1` or raise an
/// exception. Use only trusted commands.
int exec(const string &in cmd);

/// Run a trusted command and capture its standard output in `output`. Check the exit status
/// before processing the captured text.
int exec(const string &in cmd, string &out output);
