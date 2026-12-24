---Describe Javadoc tags, argument targets and usage examples.

-- Javadoc, KDoc and Scaladoc share the name-first parameter syntax.
-- Each package gets its own tag table for dialect-specific additions.
---@param tags table
return function(tags)
  tags = tags or {}
  tags.param = {
    "Explain the purpose of a parameter. Its type comes from the declaration.",
    "/** @param text Text to split into lines. */",
    target = "parameter",
    param_pattern = "^([%w_]+)%]?%s*%-?%s*(.*)",
    prefixes = { "%s+%[?" },
  }
  tags["return"] = {
    "Describe the result and any special values.",
    "/** @return The number of lines read. */",
    summary = "Returns",
  }
  tags.throws = tags.throws
    or {
      "Explain when an exception is thrown.",
      "/** @throws IllegalArgumentException If the name is empty. */",
    }
  tags.see = { "Refer to a related declaration.", "/** @see Parser */" }
  tags.since =
    { "Identify the first version providing the API.", "/** @since 1.2 */" }
  tags.author = { "Credit an author.", "/** @author Example Team */" }
  return {
    markers = { "@" },
    blocks = { { "/**", "*/", "^%*?%s*" } },
    skip = { "^%s*@[%w_.]+%s*%b()%s*$", "^%s*@[%w_.]+%s*$" },
    tags = tags,
  }
end
