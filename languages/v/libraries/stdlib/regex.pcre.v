// The `regex.pcre` module is a high-performance **Virtual Machine (VM)** based regular expression engine for V.
module pcre

  // get returns the matched text for a specific group index.
  // Index 0 returns the full match, 1..n returns capture groups.
  pub fn (s Match) get(idx int) ?string

  // get_all returns a list of all captured strings, starting with the full match at index 0.
  pub fn (s Match) get_all() []string

  // find returns the first match of the regex in text.
  pub fn (s Regex) find(text string) ?Match

  // find_all returns all non-overlapping matches in text.
  pub fn (s Regex) find_all(text string) []Match

  // find_from returns the first match starting from start_index.
  // Optimized with fast prefix skipping and anchor checks.
  pub fn (s Regex) find_from(text string, start_index int) ?Match

  // fullmatch returns a Match only if the pattern matches the entire text.
  pub fn (s Regex) fullmatch(text string) ?Match

  // group_by_name retrieves text captured by a named group.
  pub fn (s Regex) group_by_name(m Match, name string) string

  // match_str is a compatibility alias for find_from.
  pub fn (s Regex) match_str(text string, start_index int, _ int) ?Match

  // new_machine allocates a new VM state machine.
  // This isolates the runtime memory (stack/captures) from the compiled regex, allowing thread-safe usage.
  pub fn (s Regex) new_machine() Machine

  // replace finds the first match and replaces it using repl. Supports $1, $2 backreferences.
  pub fn (s Regex) replace(text string, repl string) string

  // compile transforms a regex pattern string into a Regex object.
  pub fn compile(pattern string) !Regex

  // new_regex is a helper wrapper to compile a regex pattern.
  pub fn new_regex(pattern string, _ int) !Regex

  // Machine provides a workspace for VM execution.
  // To ensure thread safety, this is created per top-level API call.
  pub struct Machine {
  }

  // Match contains the results of a successful regex match.
  pub struct Match {
  pub:

    // Ending byte index in the source string
    end int

    // Sub-strings captured by groups
    groups []string

    // Starting byte index in the source string
    start int

    // The full text of the match
    text string
  }

  // Regex is the compiled regular expression object.
  pub struct Regex {
  pub:

    // True if pattern starts with '^' (optimization hint)
    anchored bool

    // Mapping of names to indices for (?P<name>...)
    group_map map[string]int

    // Whether a literal prefix exists
    has_prefix bool

    // User-defined stack limit hint
    max_stack_depth int

    // The original regex string
    pattern string

    // Pre-calculated literal prefix for fast-skip optimization
    prefix_lit string

    // Compiled bytecode
    prog []Inst

    // Number of capture groups defined in pattern
    total_groups int
  }
