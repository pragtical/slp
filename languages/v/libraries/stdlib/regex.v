// `regex` is a small but powerful regular expression library, written in pure V.
module regex

  // Errors
  // the regex string compiled, all ok
  pub const compile_ok

  // memory for char class full!!
  pub const err_cc_alloc_overflow

  // the char used is unknow to the system
  pub const err_char_unknown

  // Use `regex.err_consecutive_dots` for the declared value `-13`.
  pub const err_consecutive_dots

  // group not balanced
  pub const err_group_not_balanced

  // group invalid notation
  pub const err_group_qm_notation

  // max number of nested group reached
  pub const err_groups_max_nested

  // max number of groups reached
  pub const err_groups_overflow

  // Bug in the regex system!!
  pub const err_internal_error

  // invalid or on two consecutive char class
  pub const err_invalid_or_with_cc

  // negation groups can not have quantifier
  pub const err_neg_group_quantifier

  // syntax error in regex compiling
  pub const err_syntax_error

  // the compiler symbol is undefined
  pub const err_undefined

  // work only on bytes, ignore utf-8
  pub const f_bin

  // compare ASCII letters without case sensitivity
  pub const f_ci

  // exit on first token matched, used by search
  pub const f_efm

  // match true only if the match is at the end of the string
  pub const f_me

  // match true only if the match is at the start of the string
  pub const f_ms

  // end the match when find a new line symbol
  pub const f_nl

  // behaviour modifier flags
  pub const f_src

  // default small base code len for the regex programs
  pub const max_code_len

  // default max repetitions allowed for the quantifiers = 2^30
  pub const max_quantifier

  // new line chars for now only '\n'
  pub const new_line_list

  // Results
  pub const no_match_found

  // spaces chars (here only westerns!!) TODO: manage all the spaces from unicode
  pub const spaces

  // regex module version
  pub const v_regex_version

  // compile_opt compile RE pattern string
  pub fn (s RE) compile_opt(pattern string) !

  // find try to find the first match in the input string
  pub fn (s RE) find(in_txt string) (int, int)

  // find_all find all the non overlapping occurrences of the match pattern and return the start and end index of the match
  //
  // Usage:
  // ```v
  // blurb := 'foobar boo steelbar toolbox foot tooooot'
  // mut re := regex.regex_opt('f|t[eo]+')?
  // res := re.find_all(blurb) // [0, 3, 12, 15, 20, 23, 28, 31, 33, 39]
  // ```
  pub fn (s RE) find_all(in_txt string) []int

  // find_all_str find all the non overlapping occurrences of the match pattern, return a string list
  pub fn (s RE) find_all_str(in_txt string) []string

  // find try to find the first match in the input string strarting from start index
  pub fn (s RE) find_from(in_txt string, start int) (int, int)

  // get_code return the compiled code as regex string, note: may be different from the source!
  pub fn (s RE) get_code() string

  // get_group_by_id get a group boundaries by its id
  pub fn (s RE) get_group_bounds_by_id(group_id int) (int, int)

  // get_group_bounds_by_name get a group boundaries by its name
  pub fn (s RE) get_group_bounds_by_name(group_name string) (int, int)

  // get_group_by_id get a group string by its id
  pub fn (s RE) get_group_by_id(in_txt string, group_id int) string

  // get_group_by_name get a group boundaries by its name
  pub fn (s RE) get_group_by_name(in_txt string, group_name string) string

  // get_group_list return a list of Re_group for the found groups
  pub fn (s RE) get_group_list() []Re_group
  // Read the parse error string for `RE`.
  pub fn (s RE) get_parse_error_string(err int) string

  // get_query return a string with a reconstruction of the query starting from the regex program code
  pub fn (s RE) get_query() string

  // match_base matches the compiled token program against exactly text_len bytes of the buffer.
  // The buffer does not need a trailing NUL byte.
  pub fn (s RE) match_base(in_txt &u8, text_len int) (int, int)

  // match_string Match the pattern with the in_txt string
  pub fn (s RE) match_string(in_txt string) (int, int)

  // matches_string Checks if the pattern matches the in_txt string
  pub fn (s RE) matches_string(in_txt string) bool

  // replace return a string where the matches are replaced with the repl_str string,
  // this function supports groups in the replace string
  pub fn (s RE) replace(in_txt string, repl_str string) string

  // replace_by_fn return a string where the matches are replaced with the string from the repl_fn callback function
  pub fn (s RE) replace_by_fn(in_txt string, repl_fn FnReplace) string

  // replace_n return a string where the first count matches are replaced with the repl_str string,
  // if count is > 0 the replace began from the start of the string toward the end
  // if count is < 0 the replace began from the end of the string toward the start
  // if count is 0 do nothing
  pub fn (s RE) replace_n(in_txt string, repl_str string, count int) string

  // replace_simple return a string where the matches are replaced with the replace string
  pub fn (s RE) replace_simple(in_txt string, repl string) string

  // Reset RE object
  pub fn (s RE) reset()

  // split returns the sections of string around the regex
  //
  // Usage:
  // ```v
  // blurb := 'foobar boo steelbar toolbox foot tooooot'
  // mut re := regex.regex_opt('f|t[eo]+')?
  // res := re.split(blurb) // ['bar boo s', 'lbar ', 'lbox ', 't ', 't']
  // ```
  pub fn (s RE) split(in_txt string) []string

  // new create a RE of small size, usually sufficient for ordinary use
  pub fn new() RE

  // regex_base returns a regex object (`RE`) generated from `pattern` string and
  // detailed information in re_err, err_pos, if an error occurred.
  pub fn regex_base(pattern string) (RE, int, int)

  // regex_opt create new RE object from RE pattern string
  pub fn regex_opt(pattern string) !RE
  // Represents re in `regex`. Returned by `regex.new()` and `regex.regex_base()`.
  pub struct RE {
  pub:

    // char classes storage
    // char class list
    cc []CharClass

    // index
    cc_index int

    // Debug/log
    // enable in order to have the unroll of the code 0 = NO_DEBUG, 1 = LIGHT 2 = VERBOSE
    debug int

    // flags
    // flag for optional parameters
    flag int

    // groups
    // number of groups in this regex struct
    group_count int

    // = []int{}  // groups continuous save list
    group_csave []int

    // flag to enable continuous saving
    group_csave_flag bool
    // Group data of `RE`. Used by `match_base()` and `replace()`.
    group_data []int

    // groups names map
    group_map map[string]int

    // max allowed number of different groups
    group_max int

    // max nested group
    group_max_nested int
    // Group stack of `RE`. Used by `reset()` and `match_base()`.
    group_stack []int

    // groups index results
    groups []int

    // log function, can be customized by the user
    log_func FnLog
    // Prog of `RE`. Used by `reset()` and `get_code()`.
    prog []Token

    // regex program len
    prog_len int

    // query string
    query string
    // State list of `RE`. Used by `reset()` and `match_base()`.
    state_list []StateObj
  }
  // Represents re group in `regex`. Returned by `regex.RE.get_group_list()`.
  pub struct Re_group {
  pub:

    // Defaults to `-1` when omitted from the `Re_group` initializer.
    end int

    // Defaults to `-1` when omitted from the `Re_group` initializer.
    start int
  }

  // Log function prototype
  pub type FnLog

  // type of function used for custom replace
  // in_txt  source text
  // start   index of the start of the match in in_txt
  // end     index of the end   of the match in in_txt
  // the match is in in_txt[start..end]
  pub type FnReplace
  // Represents function validator in `regex`. Refer to the type as `FnValidator` in declarations that use this module.
  pub type FnValidator
