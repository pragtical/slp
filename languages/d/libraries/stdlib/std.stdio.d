import std.stdio;

/// Writes its arguments in text format to standard output (without a trailing newline).
void write(T...)(T args);

/// Equivalent to `write(args, '\n')`. Calling `writeln` without arguments is valid and just prints a newline to the standard output.
void writeln(T...)(T args);

/// Writes formatted data to standard output (without a trailing newline).
void writef(alias fmt, A...)(A args);

/// Writes formatted data to standard output (without a trailing newline).
void writef(Char, A...)(in Char[] fmt, A args);
/// Equivalent to $(D writef(fmt, args, '\n')).
void writefln(alias fmt, A...)(A args);
/// Equivalent to $(D writef(fmt, args, '\n')).
void writefln(Char, A...)(in Char[] fmt, A args);

/// Reads formatted data from `stdin` using `formattedRead, std,_format`.
uint readf(alias format, A...)(auto ref A args);

/// Reads formatted data from `stdin` using `formattedRead, std,_format`.
uint readf(A...)(scope const(char)[] format, auto ref A args);

/// Read line from `stdin`.
S readln(S = string)(dchar terminator = '\n');

/// Read line from `stdin` and write it to buf[], including terminating character.
size_t readln(C)(ref C[] buf, dchar terminator = '\n');

/// Read line from `stdin` and write it to buf[], including terminating character.
size_t readln(C, R)(ref C[] buf, R terminator);

/// Reads a line from `stdin` and parses it using `formattedRead, std,format,read`.
uint readfln(alias format, Data...)(auto ref Data data);

/// Reads a line from `stdin` and parses it using `formattedRead, std,format,read`.
uint readfln(Data...)(scope const(char)[] format, auto ref Data data);

/// Iterates through a file a chunk at a time by using `foreach`.
auto chunks(File f, size_t size);

/// Writes an array or range to a file.
void toFile(T)(T data, string fileName);
