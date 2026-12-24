---Scan x86 labels and include operands and recognize inline assembly.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local Records = require "plugins.slp.scanners.records"

local parse_import = Imports.literal(
  "^%s*[%%%.]?[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s+[\"']([^\"']+)[\"']",
  "^%s*[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s+([%w_./%-]+)"
)

local rules = require("plugins.slp.scanners.language").build {
  file_paths = {
    { "^%s*[%%%.]?include%s+", fold = true, bare = "[%w_+./%-]*" },
  },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = {
    ["%"] = parse_import,
    ["."] = parse_import,
    ["include"] = parse_import,
  },
  records = {
    { "label", "^()([%w_%.%$]+):" },
    { "label", "^()([%w_%.%$]+)%s+d[bwdq]%s" },
    { "macro", "^%%macro%s+()([%w_]+)" },
    { "macro", "^%.macro%s+()([%w_]+)" },
  },
  fold = true,
  conditionals = {
    marker = "%",
    alternate = "#",
    continuation = "\\",
    pragma = "skip",
    error = "skip",
    warning = "skip",
    fatal = "skip",
  },
  name = "x86 Assembly",
  style = "assembly",
  comment = ";",
}

-- Short mnemonics can be complete after two letters. Replace a whole
-- mnemonic at the start of a line or immediately after a label.
rules.completion_site =
  Records.word_site("[%w_%.]", { "^%s*$", "^%s*[%w_%.$]+:%s*$" }, 2)

---Inline assembly is often missing a target triple. Prefer an explicit
---architecture or a target-specific path over the default instruction set.
---@param arch string
---@param text string
---@param first integer
---@param last integer
---@param line integer
---@param path? string
function rules.inline(arch, text, first, last, line, path)
  local target = arch or path and path:lower() or ""
  if target:match("riscv") or target:match("risc%-v") then
    return "RISC-V Assembly"
  end
  if
    target:match("aarch64")
    or target:match("arm%d*%f[^%a]")
    or target:match("wasm")
  then
    return
  end
  if arch and arch ~= "amd64" and arch ~= "i386" and arch ~= "x86" then
    return
  end
  return "x86 Assembly"
end

return rules
