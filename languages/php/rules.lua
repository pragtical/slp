---Parse PHP regions in markup and distinguish variables, classes and
---namespaces.

local Search = require "plugins.slp.libraries.importsearch"
local braces = require "plugins.slp.scanners.braces"
local Access = require "plugins.slp.analysis.access"
local Documentation = require "plugins.slp.protocol.documentation"
local Imports = require "plugins.slp.analysis.imports"
local Languages = require "plugins.slp.protocol.languages"
local Loops = require "plugins.slp.scanners.loops"

local rules = braces.build("PHP", {
  { pattern = { "`", "`", "\\" }, type = "literal" },
  { pattern = "#[^%[].*", type = "comment" },
  { pattern = "%$()[%a_][%w_]*", type = { "punct", "variable" } },
}, {
  type = "class interface trait enum namespace",
  ["function"] = "function",
  binding = "const",
  modifier = "private public protected static readonly abstract final",
  control = "if else switch while do return for foreach catch",
})

---Only the targets after "as" are written. In a destructuring list the
---left side of => selects an input key, unlike the outer iteration key.
---@param s slp.scanner
---@param bind function
local function foreach_targets(s, _, bind)
  if s:peek().text ~= "(" then return end
  local separator = Loops.find(s, 2, "as")
  if not separator then return end
  local depth, target = 0, true
  local i = separator + 1
  while i <= 256 do
    local token = s:peek(i)
    local word = token.word or token.text
    if token == s.eof or word == ";" or word == "{" then return end
    if word == ")" or word == "]" then
      if depth == 0 then return i + 1 end
      depth, target = depth - 1, false
    elseif word == "," or word == "=>" then
      target = true
    elseif
      target and (word == "[" or word == "list" and s:peek(i + 1).text == "(")
    then
      if word == "list" then i = i + 1 end
      depth = depth + 1
    elseif word == "[" or word == "(" then
      -- An array offset or call in a target expression only reads its arguments.
      i = Loops.find(s, i + 1, word == "[" and "]" or ")")
      if not i then return end
      target = false
    elseif target and word == "$" then
      local name, after = s:peek(i + 1), s:peek(i + 2).text
      if
        name.role == "variable"
        and (
          after == ")"
          or after == "]"
          or after == ","
          or depth == 0 and after == "=>"
        )
      then
        bind(name)
      end
      target = false
    elseif word ~= "&" then
      target = false
    end
    i = i + 1
  end
end

rules.loops = { foreach = { targets = foreach_targets } }
rules.receiver_union = {
  separator = "|",
  skip = { null = true, ["false"] = true },
}

---Static locals and explicit global imports bind without an initializer.
---Tag later declarators without consuming calls inside initializers.
---@param s slp.scanner
---@param token slp.token
---@param previous? slp.token
---@param before? slp.token
function rules.local_declaration(s, token, previous, before)
  if token.declared then return true end
  if not before or previous.text ~= "$" then return end
  local keyword = before.text:lower()
  if keyword ~= "static" and keyword ~= "global" then return end
  local depth = 0
  for i = 1, 256 do
    local part = s:peek(i)
    local text = part.text
    if part == s.eof or text == ";" then break end
    if text == "(" or text == "[" or text == "{" then
      depth = depth + 1
    elseif text == ")" or text == "]" or text == "}" then
      if depth == 0 then break end
      depth = depth - 1
    elseif depth == 0 and text == "," then
      if s:peek(i + 1).text ~= "$" or s:peek(i + 2).role ~= "variable" then
        break
      end
      s:peek(i + 2).declared = true
    end
  end
  return true
end

-- UI labels often begin with a verb such as "Create" or "Delete".
-- Look for a statement prefix before switching completion to SQL.
local objects = {
  database = true,
  schema = true,
  table = true,
  view = true,
  index = true,
  sequence = true,
  trigger = true,
  procedure = true,
  ["function"] = true,
  type = true,
  extension = true,
}

---Recognize the start of a SQL statement at this position in the string.
---@param text string
---@param pos integer
---@param quote string
local function sql_statement(text, pos, quote)
  local word, start = text:match("^%s*%(*%s*(%a+)%s+()", pos)
  if not word then return end
  word = word:lower()
  if word == "create" or word == "alter" or word == "drop" then
    local kind = text:match("^(%a+)", start)
    if not kind then return end
    kind = kind:lower()
    return objects[kind]
      or kind == "unique"
      or kind == "temporary"
      or kind == "temp"
      or kind == "materialized"
      or kind == "or"
  elseif word == "insert" or word == "replace" or word == "delete" then
    local clause = text:match("^(%a+)", start)
    return clause and clause:lower() == (word == "delete" and "from" or "into")
  elseif word == "select" or word == "update" or word == "with" then
    local rest = text:sub(start, start + 255):lower()
    local stop = rest:find(quote, 1, true)
    if stop then rest = rest:sub(1, stop - 1) end
    if word == "update" then return rest:find("%sset%f[%W]") end
    if word == "with" then return rest:find("%sas%s*%(") end
    return rest == ""
      or rest:find("%f[%a]from%f[%W]")
      or rest:find("^[%d*$(]")
      or rest:find("^[%w_.]+%s*[(,]")
      or not stop
  end
end

---The PHP lexer runs before HTML, including inside attributes and scripts.
---A closing tag ends a line comment, but not a string or a block comment.
---@param text string
---@param pos integer
---@param mode? table|boolean
---@param embedded function
local function closing_tag(text, pos, mode, embedded)
  while pos <= #text do
    if mode == "/*" then
      local stop = text:find("*/", pos, true)
      if not stop then return nil, mode end
      pos, mode = stop + 2, true
    elseif type(mode) == "table" and mode.label then
      local stop = text:match("^%s*" .. mode.label .. "%f[^%w_]()", pos)
      if not stop then
        if mode.language then embedded(pos, #text + 1, mode.language) end
        return nil, mode
      end
      pos, mode = stop, true
    elseif type(mode) == "table" then
      local i, start = pos, pos
      while i <= #text do
        local c = text:sub(i, i)
        if c == mode.quote then
          embedded(start, i, mode.language, mode.visibility)
          break
        elseif c == "\\" then
          i = i + 2
        elseif
          mode.quote == '"'
          and c == "$"
          and text:sub(i + 1, i + 1):match("[%a_{]")
        then
          embedded(start, i, mode.language, mode.visibility)
          i = text:match("^%$[%w_]*()", i)
          start = i
        else
          i = i + 1
        end
      end
      if i > #text then
        embedded(start, #text + 1, mode.language, mode.visibility)
        return nil, mode
      end
      pos, mode = i + 1, true
    elseif mode ~= true then
      local next_char = text:find("[" .. mode .. "\\]", pos)
      if not next_char then return nil, mode end
      if text:sub(next_char, next_char) == mode then
        pos, mode = next_char + 1, true
      else
        pos = next_char + 2
      end
    else
      local i = text:find("[?/#<'\"`]", pos)
      if not i then break end
      local pair, char = text:sub(i, i + 1), text:sub(i, i)
      pos = i + 1
      if pair == "?>" then
        return i
      elseif pair == "//" or char == "#" and pair ~= "#[" then
        return text:find("?>", pos, true), true
      elseif pair == "/*" then
        mode, pos = pair, i + 2
      elseif char == '"' or char == "'" or char == "`" then
        if char == "`" then
          mode = { quote = char, language = "Shell script" }
        elseif sql_statement(text, pos, char) then
          mode =
            { quote = char, language = "PostgreSQL", visibility = "lookup" }
        else
          mode = char
        end
      elseif pair == "<<" then
        local label = text:match("^<<<[ \t]*['\"]?([%a_][%w_]*)['\"]?%s*$", i)
        if label then
          return nil, { label = label, language = Languages.resolve(label) }
        end
      end
    end
  end
  return nil, mode
end

rules.embeddings = {
  base = "HTML",
  labels = true,
  ---Check whether this file should use the embedding rules.
  ---@param path? string
  enabled = function(path)
    return not path
      or not path:lower():match("%.phps$")
        and not path:lower():match("%.phpstub$")
  end,
  ---Emit guest regions and carry unfinished delimiters to the next line.
  ---@param text string
  ---@param mode? table
  ---@param emit function
  scan = function(_, text, mode, emit)
    local pos = 1
    while pos <= #text do
      if not mode then
        local start = text:find("<?", pos, true)
        if not start then return end
        pos = text:match("^<%?[Pp][Hh][Pp]%f[%s]()", start)
          or text:match("^<%?=()", start)
        if pos then
          emit(start, pos, "PHP", true)
          mode = true
        else
          pos = start + 2
        end
      else
        ---Publish an embedded range with the requested visibility.
        ---@param first integer
        ---@param last integer
        ---@param language string
        ---@param visibility string|boolean
        local function embedded(first, last, language, visibility)
          if first > pos then emit(pos, first, "PHP", false, true) end
          emit(first, last, language, visibility)
          pos = last
        end
        local stop, continued = closing_tag(text, pos, mode, embedded)
        emit(pos, stop or #text + 1, "PHP")
        if not stop then return continued end
        emit(stop, stop + 2, "PHP", true)
        pos, mode = stop + 2, nil
      end
    end
    return mode
  end,
}

---Attribute groups on PHP stubs often carry version information. Mask
---them without moving the name or breaking the preceding PHPDoc block.
---@param lines string[]
---@param comments table
function rules.prepare_interface(lines, comments)
  for n, line in ipairs(lines) do
    if line:find("#[", 1, true) and not line:match("^%s*[/*]") then
      local masked = line:gsub(
        "#%b[]",
        function(group) return string.rep(" ", #group) end
      )
      if masked ~= line then
        lines[n] = masked
        if not masked:find("%S") then comments[n] = "" end
      end
    end
  end
end

---Pragtical's .php syntax starts in HTML. Bare declarations can go
---straight to the PHP Source syntax registered for .phps files.
---@param text string
function rules.code_fence(text)
  if not text:match("^%s*<%?") then return "phps" end
end

---Record a literal include or require operand.
---@param text string
---@param add function
local function include(text, add)
  local spec = text:match("^%s*[%w_]+%s*%(?%s*['\"]([^'\"]+)")
    or text:match("^%s*[%w_]+%s*%(?%s*__DIR__%s*%.%s*['\"]/([^'\"]+)")
  if spec then add(spec) end
end

rules.import_search = Search.new {
  literal = Search.members("php", "inc", "phtml"),
  packages = require "plugins.slp.languages.php.composer",
  env = {
    "COMPOSER_VENDOR_DIR",
    "COMPOSER_HOME/vendor",
    "HOME/.config/composer/vendor",
    "APPDATA/Composer/vendor",
  },
  unix = { "/usr/share/php", "/usr/local/share/php" },
  files = { "?" },
  relative = true,
  ---Translate the import spelling into source paths relative to each search
  ---root.
  ---@param spec string
  names = function(spec)
    if spec:match("%.[%w_]+$") then return spec end
    local paths = { spec .. ".php" }
    local vendor, package, path = spec:match("^([^/]+)/([^/]+)/(.+)$")
    if vendor then
      paths[#paths + 1] = vendor .. "/" .. package .. "/src/" .. path .. ".php"
      paths[#paths + 1] = vendor:lower()
        .. "/"
        .. package:lower()
        .. "/src/"
        .. path
        .. ".php"
    end
    return paths
  end,
  probe = {
    args = {
      "-n",
      "-r",
      "echo get_include_path(), PATH_SEPARATOR, PHP_DATADIR;",
    },
    ---Read search roots from the configured tool's output.
    ---@param output string
    ---@param platform string
    parse = function(output, platform)
      local paths = {}
      Search.paths(output, platform, function(path)
        if path ~= "." then paths[#paths + 1] = path end
      end)
      return paths
    end,
  },
}

rules.imports = {
  require = include,
  require_once = include,
  include = include,
  include_once = include,
}

---Treat the slash after __DIR__ as the join between the two operands.
---An ordinary leading slash denotes an absolute path instead.
---@param quote? string
---@param raw string
local function literal_path(_, _, quote, raw)
  return not raw:find("[:\\]") and (quote ~= '"' or not raw:find("%$"))
end

---Complete a file path joined to a directory expression.
---@param paths table
---@param partial string
---@param quote? string
---@param raw string
local function joined_path(paths, partial, quote, raw)
  if not literal_path(paths, partial, quote, raw) then return false end
  paths.prefix = paths.directory
  if partial:sub(1, 1) == "/" then
    paths.directory = paths.prefix:sub(2)
  else
    ---Restore the slash joining this component to the directory expression.
    ---@param name string
    paths.rewrite = function(name) return "/" .. name end
  end
end

---Escape a file name for the enclosing PHP string.
---@param entry string
---@param quote? string
local function file_name(entry, quote)
  if quote == '"' and entry:find("%$") then return end
  return entry
end

---Configure file completion for PHP include and require forms.
---@param configure function
local function include_paths(configure)
  return {
    fold = true,
    exclude = "[$%w_>:\\]$",
    trailing = "[);]+%s*$",
    configure = configure,
    format = file_name,
  }
end

local relative, joined = include_paths(literal_path), include_paths(joined_path)
for word in pairs(rules.imports) do
  local head = "%f[%w_]" .. word .. "%f[^%w_]%s*%(?%s*"
  relative[#relative + 1] = head
  joined[#joined + 1] = head .. "__dir__%s*%.%s*"
  joined[#joined + 1] = head .. "dirname%s*%(%s*__file__%s*%)%s*%.%s*"
end
rules.file_paths = { relative, joined }

rules.doc_comments = require "plugins.slp.languages.php.comments"
rules.comment_types = {
  leaders = { "^%s*/%*%*+%s*@", "^%s*%*%s*@", "^%s*@" },
  fields = {
    param = true,
    ["return"] = true,
    var = true,
    property = true,
    ["property-read"] = true,
    ["property-write"] = true,
    throws = true,
    extends = true,
    implements = true,
    mixin = true,
  },
}
rules.fold, rules.type_first = true, true
rules.member_keywords, rules.qualified_keywords = true, true
rules.literals =
  { integer = "int", float = "float", boolean = "bool", array = "array" }

---Extract PHP declarations with return type annotations.
---@param s slp.scanner
function rules.extract(s) braces.extract(s, { return_annotations = true }) end
rules.receivers =
  { this = "owner", self = "owner", static = "owner", parent = "base" }
rules.sigil_variables = { implicit = { this = true }, local_only = true }
rules.returns =
  { keyword = "return", stop = "^(.-)%s*[;}]", identifier = "^%$([%w_]+)$" }
rules.dynamic_returns = { static = true, ["$this"] = true }
rules.keyword_separator = ":"

---Read the keyword argument name used at a call site.
---@param text string
function rules.keyword_name(text)
  if not text:find("...", 1, true) then return text:match("%$([%w_]+)") end
end

---Recover the annotated type belonging to an identifier.
---@param text string
---@param id string
function rules.annotation(text, id)
  return text:match("([%w_\\]+)%s+%$" .. id .. "%f[^%w_]")
end

rules.instance_fields = "->"
rules.mixin, rules.group_import = "use", "use"
rules.construction = {
  patterns = { "%f[%w_]new%s+" },
  separators = { ["\\"] = true },
  kinds = { "class" },
  method = "__construct",
  exclude = {
    "%f[%w_]abstract%s+class%f[%W]",
    "%f[%w_]abstract%s+readonly%s+class%f[%W]",
  },
  ---Resolve the name relative to its declaring scope.
  ---@param name string
  ---@param tag slp.tag
  qualify = function(name, tag)
    local prefix = tag.scope and tag.scope:gsub("%.", "\\") .. "\\" or ""
    return "\\" .. prefix .. name
  end,
}

rules.constructors = { "^[Nn][Ee][Ww]%s+([%w_\\]+)" }
rules.bases = { extends = true, implements = true }

-- Namespace imports are rooted. Other relative names start in the current
-- namespace unless an import replaces their first component.
rules.attached_namespace = true

rules.import_context =
  Imports.root_context("[;{}]", { use = true, namespace = true }, true)

---Only a namespace can precede a further namespace separator. Imports
---and declarations start at the root even without a leading separator.
---@param text string
---@param col integer
---@param name string
function rules.reference_namespace(text, col, name)
  if text:sub(col + #name, col + #name) ~= "\\" then return end
  local before = text:sub(math.max(1, col - 512), col - 1)
  if before:sub(-1) == "$" then return end
  local start, prefix = before:match("()([%w_\\]*)$")
  local rooted = prefix:sub(1, 1) == "\\"
    or rules.import_context(before:sub(1, start - 1))
  return prefix .. name, rooted
end

---Resolve a qualified name relative to imports and the active namespace.
---@param raw string
---@param full string
---@param namespace? string
---@param binding? slp.binding
function rules.qualify(raw, full, namespace, binding)
  if binding or raw:sub(1, 1) == "\\" or raw:find(".", 1, true) then
    return full
  end
  local relative = full:gsub("^[Nn][Aa][Mm][Ee][Ss][Pp][Aa][Cc][Ee]%.", "")
  if relative:lower() == "namespace" then return namespace end
  return namespace and namespace .. "." .. relative or relative
end

rules.static_modifiers = { static = true }
rules.library_static = false
rules.display = {
  instance = "->",
  ---Render the qualified name for display while keeping the lookup key
  ---unchanged.
  ---@param tag slp.tag
  ---@param scope? string
  ---@param operator string
  format = function(tag, scope, operator)
    if
      operator == "::"
      and tag.kind == "property"
      and tag.name:sub(1, 1) ~= "$"
    then
      return scope .. operator .. "$" .. tag.name
    end
  end,
}

---Recognize an expression that can supply an object receiver.
---@param prefix string
function rules.receiver_expression(prefix)
  local body = prefix:match("(%b())%s*$")
  if body then
    return body:match("^%(%s*[Nn][Ee][Ww]%s+([%w_\\]+%b())%s*%)$")
  end
end

---Distinguish variable access from named class access.
---@param part table
---@param query slp.query
function rules.receiver_kind(part, query)
  if part.name == "this" and query.owner_static then return "type" end
  return (
    part.call
    or part.sigil
    or part.operator == "->"
    or part.operator == "?->"
  )
      and "instance"
    or "type"
end

---Check whether the member belongs to an instance.
---@param tag slp.tag
local function object_member(tag)
  return tag.kind == "method" or tag.kind == "property" or tag.kind == "field"
end

---A bare function or constant can fall back to the global namespace.
---Other namespaces require an import or an explicit path at the use site.
---@param tag slp.tag
---@param query slp.query
---@param binding? slp.binding
function rules.allow_bare(tag, query, binding)
  if object_member(tag) then
    -- Keep symbol information available on the declaration itself.
    return tag.path == query.path
      and tag.line == query.line
      and tag.col ~= nil
      and tag.col + #tag.name == query.col
  end
  if tag.kind ~= "function" and tag.kind ~= "constant" then return true end
  if binding then
    local full = tag.scope and tag.scope .. "." .. tag.name or tag.name
    return full == binding.qualified
  end
  return not tag.scope or tag.scope == query.namespace
end

local object = {
  receiver = "instance",
  members = "instance",
  allow = object_member,
  strict = true,
}

rules.accessors = {
  ["\\"] = {
    namespace = true,
    root_kinds = {
      class = true,
      interface = true,
      enum = true,
      trait = true,
      constant = true,
      ["function"] = true,
    },
    ---Filter members for the active receiver and operator.
    ---@param tag slp.tag
    allow = function(tag)
      return tag.kind ~= "variable" and not object_member(tag)
    end,
  },
  ["->"] = object,
  ["?->"] = object,
  ["::"] = {
    strict = true,
    ---Refine the lookup to match the receiver before this operator.
    ---@param part table
    ---@param query slp.query
    context = function(part, query)
      return (not part.sigil or part.name == "this")
        and rules.receivers[part.name]
        and query.owner
        and not query.owner_static
    end,
    ---Filter declarations for this form of access.
    ---@param tag slp.tag
    ---@param query slp.query
    members = function(tag, query)
      if query.access_context and tag.kind == "method" then return end
      return "type"
    end,
    ---Filter members for the active receiver and operator.
    ---@param tag slp.tag
    ---@param query slp.query
    allow = function(tag, query)
      if query.member_sigil then return tag.kind == "property" end
      if tag.kind == "method" then
        return query.access_context or tag.name ~= "__construct"
      end
      return tag.kind == "constant"
        or tag.kind == "property"
        or tag.kind == "enumerator"
    end,
    ---Preserve the variable prefix required for static property access.
    ---@param name string
    ---@param tag slp.tag
    ---@param query slp.query
    spelling = function(name, tag, query)
      if tag.kind == "property" and not query.member_sigil then
        return "$" .. name
      end
      return name
    end,
  },
}

---Associative arrays in native interface files can document a fixed set
---of keys. Project code continues to use the live, scope-aware scan below.
---@param s slp.scanner
function rules.finish_interface(s)
  for _, tag in ipairs(s.tags) do
    if tag.kind == "variable" and s.lines[tag.line]:match("=%s*%[%s*$") then
      local fields = {}
      for n = tag.line + 1, math.min(tag.line + 1024, #s.lines) do
        local line = s.lines[n]
        if line:find("^%s*%]") then break end
        local key = line:match([=[^%s*["']([%w_]+)["']%s*=>]=])
        if key then fields[key] = s.comments[n - 1] or "" end
      end
      if next(fields) then
        tag.extra = tag.extra or {}
        tag.extra.keys = fields
      end
    end
  end
end

---Only literal keys of this binding count. Keep nested arrays distinct and
---discard stale keys on reassignment. Dynamic key expressions stay unknown.
---@param query slp.query
---@param path string[]
---@param prefix string
---@param bare? boolean
local function keys(query, path, prefix, bare)
  local scanner = require "plugins.slp.scanners.scanner"
  local first = query.owner and query.owner.line or 1
  local tokens = scanner.window(rules, query.doc, first, query.line, query.col)
  local expression = "$" .. path[1]
  for i = 2, #path do
    expression = expression .. "['" .. path[i] .. "']"
  end
  local items = {}
  ---Read the token at an offset in the surrounding expression.
  ---@param i integer
  local function at(i) return tokens[i] and tokens[i].text or "" end
  ---Recover a literal key at this position.
  ---@param i integer
  local function key(i)
    if tokens[i] and tokens[i].role == "literal" then
      return at(i):match([[^["']([^"']+)["']$]])
    end
  end
  ---Add a known key with its documentation.
  ---@param name string
  ---@param description? string
  local function add(name, description)
    if
      name
      and name:sub(1, #prefix):lower() == prefix:lower()
      and (not bare or name:match("^[%w_]+$"))
    then
      items[name] = {
        tag = { kind = "property" },
        rank = 350,
        desc = Documentation.code(
          query.language,
          expression .. "['" .. name .. "']"
        ),
      }
      if description and description ~= "" then
        items[name].desc = items[name].desc
          .. "\n\n"
          .. Documentation.markdown(description)
      end
    end
  end
  if query.library and #path == 1 then
    for tag in pairs(query.library.names[path[1]] or {}) do
      for key, description in pairs(tag.keys or {}) do
        add(key, description)
      end
    end
  end
  ---Follow nested array entries within the depth limit.
  ---@param i integer
  ---@param depth integer
  local function array(i, depth)
    if at(i):lower() == "array" then i = i + 1 end
    if at(i) ~= "[" and at(i) ~= "(" then return end
    local level = 1
    for j = i + 1, #tokens do
      local text = at(j)
      if text == "[" or text == "(" then
        level = level + 1
      elseif text == "]" or text == ")" then
        level = level - 1
        if level == 0 then break end
      elseif level == 1 and at(j + 1) == "=>" then
        local name = key(j)
        if depth == #path then
          add(name)
        elseif name == path[depth + 1] then
          array(j + 2, depth + 1)
        end
      end
    end
  end
  for i, token in ipairs(tokens) do
    if token.role == "variable" and token.text == path[1] then
      local j, depth = i + 1, 1
      while
        at(j) == "["
        and at(j + 2) == "]"
        and depth < #path
        and key(j + 1) == path[depth + 1]
      do
        j, depth = j + 3, depth + 1
      end
      if at(j) == "=" and at(j + 1) ~= "=" then
        items = {}
        array(j + 1, depth)
      elseif
        depth == #path
        and at(j) == "["
        and at(j + 2) == "]"
        and at(j + 3) == "="
      then
        add(key(j + 1))
      end
    end
  end
  return items
end

local variables = { variable = true, parameter = true, ["local"] = true }
local superglobals = {
  GLOBALS = true,
  _SERVER = true,
  _GET = true,
  _POST = true,
  _FILES = true,
  _COOKIE = true,
  _SESSION = true,
  _REQUEST = true,
  _ENV = true,
}

---Check variable visibility at the current lookup site.
---@param tag slp.tag
---@param query slp.query
local function visible(tag, query)
  if tag.library and query.owner then return superglobals[tag.name] end
  if tag.name ~= "this" then return true end
  local owner = query.owner
  return owner and owner.kind == "method" and not Access.static(owner, rules)
end

---Create a variable-only completion request for the interpolated name.
---@param name? string
local function variable(name)
  return {
    names = variables,
    partial = name,
    local_only = true,
    library = "variable",
    receiver = "this",
    accept = visible,
  }
end

rules.sigil_bindings = { ["$"] = variable() }

---Read a simple or braced interpolation expression.
---@param text string
---@param advanced boolean
local function interpolate(text, advanced)
  if text:match("^[%w_\128-\255]*$") then return variable(text) end
  local index = text:match("%[%s*%$([%w_]*)$")
  if index then return variable(index) end
  local access, name = text:match("^(.-)%??%->([%w_]*)$")
  if access and (advanced or access:match("^[%w_]+$")) then
    return {
      members = { property = true, field = true, method = advanced },
      partial = name,
    }
  end
  local root, tail = text:match("^([%w_]+)(%[.*)$")
  if not root then return end
  local path = { root }
  if advanced then
    while #path < 16 do
      local key, rest = tail:match([=[^%[%s*["']([^'"]+)["']%s*%](.*)$]=])
      if not key then break end
      path[#path + 1], tail = key, rest
    end
  end
  local prefix = advanced and tail:match([=[^%[%s*["']([^'"]*)$]=])
    or tail:match("^%[([%w_]*)$")
  if prefix then
    return {
      partial = prefix,
      ---Offer keys belonging to the current expression.
      ---@param query slp.query
      keys = function(_, query) return keys(query, path, prefix, not advanced) end,
    }
  end
end

local quoted = {
  quotes = { '"', "`" },
  escape = "\\",
  {
    "{$",
    "}",
    ---Allow complex variable expressions inside braces.
    ---@param text string
    context = function(text) return interpolate(text, true) end,
  },
  {
    "${",
    "}",
    ---@param text string
    context = function(text) return interpolate(text, false) end,
  },
  {
    "$",
    ---@param text string
    context = function(text) return interpolate(text, false) end,
  },
}

rules.interpolation = { quoted }

---Restrict string completion to PHP interpolation and supported key positions.
---@param doc core.doc
---@param line integer
---@param col integer
---@param role string
---@param before? string
---@param literal? string
function rules.string_context(doc, line, col, role, before, literal)
  if role == "literal" and before and literal then
    local root = before:match("%$([%w_]+)%s*%[%s*$")
    local prefix = literal:match([=[^["']([%w_]*)$]=])
    if root and prefix then
      return {
        partial = prefix,
        ---Offer keys belonging to the current expression.
        ---@param query slp.query
        keys = function(_, query) return keys(query, { root }, prefix, false) end,
      }
    end
  end
  local quote, body = require("plugins.slp.scanners.strings").labelled(
    doc,
    line,
    col,
    [=[<<<%s*(["']?)([%a_][%w_]*)%1%s*$]=],
    function(id) return "^%s*" .. id .. "%f[^%w_]" end
  )
  if quote == "'" or quote == false then return false end
  if quote then return quoted, body end
end

return rules
