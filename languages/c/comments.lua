---Define Doxygen tag examples and the declarations they can document.

-- Doxygen supports both command markers and optional parameter directions.
return {
  -- A result type can occupy a separate line before the function name.
  skip = { "^%s*[%a_][%w_%s*]*$" },
  markers = { "@", "\\" },
  lines = { "///", "//!" },
  blocks = { { "/**", "*/", "^%*?%s*" }, { "/*!", "*/", "^%*?%s*" } },
  tags = {
    brief = {
      "Summarize this declaration.",
      "/// @brief Read a line of input.",
    },
    details = {
      "Add a longer explanation.",
      "/// @details The caller owns the resulting buffer.",
    },
    param = {
      "Describe an argument and its optional input or output direction.",
      "/// @param[in] text Text to parse.\nvoid parse(const char *text);",
      target = "parameter",
      param_pattern = "^([%w_]+)%s*%-?%s*(.*)",
      prefixes = { "%s*%b[]%s+", "%s+" },
    },
    ["return"] = {
      "Explain the return value.",
      "/// @return Number of bytes consumed.",
      summary = "Returns",
    },
    returns = {
      "Explain the return value.",
      "/// @returns Zero on success.",
      summary = "Returns",
    },
    retval = {
      "Document a specific result.",
      "/// @retval -1 The buffer was too small.",
    },
    pre = {
      "State a condition required before the call.",
      "/// @pre count is positive.",
    },
    post = {
      "State what is guaranteed after the call.",
      "/// @post The buffer is empty.",
    },
    see = { "Refer to a related declaration.", "/// @see parse_file()" },
    note = {
      "Highlight an important detail.",
      "/// @note Offsets are in bytes.",
    },
    warning = {
      "Warn about a usage constraint.",
      "/// @warning Do not reuse the pointer after close.",
    },
    deprecated = {
      "Explain which API replaces this one.",
      "/// @deprecated Use read_line() instead.",
    },
    since = { "Record the first supporting version.", "/// @since 1.2" },
    file = { "Document the current file.", "/** @file reader.h */" },
    code = {
      "Start a source example and terminate it with @endcode.",
      "/// @code\n/// parse(input);\n/// @endcode",
    },
    endcode = {
      "End a source example.",
      "/// @code\n/// parse(input);\n/// @endcode",
    },
  },
}
