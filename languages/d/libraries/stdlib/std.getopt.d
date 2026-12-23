import std.getopt;

/// Parse and remove command line options from a string array.
GetoptResult getopt(T...)(ref string[] args, T opts);

/// This function prints the passed `Option`s and text in an aligned manner on `stdout`.
void defaultGetoptPrinter(string text, Option[] opt);

/// This function writes the passed text and `Option` into an output range in the manner described in the documentation of function `defaultGetoptPrinter`, unless the style option is used.
void defaultGetoptFormatter(Output)(Output output, string text, Option[] opt, string style = "%*s %*s%*s%s\n");
