// Use `import datatypes.fsm.tools` for tools support. The module provides `extract_transitions`, `get_transitions`, `main` and `read_file`.
module tools

  // extract_transitions extracts the transitions from a line and returns it as a formatted string.
  pub fn extract_transitions(line string) ?string

  // get_transitions gets the transitions from a line and returns it as a formatted string using `extract_transitions`.
  pub fn get_transitions(line string) ?string

  // main reads a file and generates a graph from the transitions in the file.
  pub fn main()

  // read_file reads a file and returns the lines as a list of strings. It takes the file path as an argument.
  pub fn read_file(file string) ![]string
