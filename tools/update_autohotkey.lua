---Use signature and variable names from AutoHotkeyDocs v1. The usage notes
---below are local. Link to the relevant manual page for detailed semantics.

local tools = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(tools .. "generator.lua")
local out = gen.languages .. "/autohotkey_v1/libraries/stdlib/"
local groups, seen = {}, {}
local usage = dofile(tools .. "autohotkey_usage.lua")

---Emit the documented command or function declaration.
---@param group string
---@param key string
---@param text string
local function emit(group, key, text)
  if seen[key] then return end
  seen[key] = true
  groups[group] = groups[group] or {}
  groups[group][key] = text
end

---Convert manual markup to plain text for a description.
---@param html string
local function plain(html)
  return (
    html
      :gsub("ForceIgnorePromptOff", "Force|Ignore|Prompt|Off")
      :gsub('<span class="optional">(.-)</span>', "[%1]")
      :gsub("<.->", "")
      :gsub("&lt;", "<")
      :gsub("&gt;", ">")
      :gsub("&amp;", "&")
      :gsub("%s+", " ")
      :gsub(" *%[ *,", " [,")
      :match("^%s*(.-)%s*$")
  )
end

local results = {
  FileOpen = "File",
  InputHook = "InputHook",
  Func = "Func",
  Object = "Object",
  ComObjCreate = "ComObject",
  Array = "Array",
  Chr = "string",
  Asc = "integer",
  Format = "string",
  Trim = "string",
  LTrim = "string",
  RTrim = "string",
  Mod = "number",
  Min = "number",
  Max = "number",
  WinActive = "integer",
  GetKeyState = "integer",
  IsFunc = "integer",
  IsLabel = "integer",
}
local hints = {
  FileOpen = 'Specify `"r"` for reading or `"a"` to append. Check for zero before using the file, and call `Close()` when finished.',
  Send = "Send keystrokes to the active window. Use braces for special keys as in `Send, {Enter}`.",
  Run = "Launch a program or document. Use `RunWait` to wait for the process to exit.",
  MsgBox = "Display a message. With multiple buttons, follow this command with `IfMsgBox` to inspect the selection.",
  Sleep = "Pause the current thread for a delay in milliseconds. Timer granularity can extend the wait.",
  WinActivate = "Activate a matching window. Use `WinWaitActive` when the next command depends on keyboard focus.",
  Format = 'Substitute arguments into a format string, for example `Format("{:04}", 12)` produces `0012`.',
  Gui = "Create or modify a window. Add controls with `Gui, Add` before calling `Gui, Show`.",
  InputHook = "Capture typed input. Start the hook with `Start()` and inspect `EndReason` after `Wait()`.",
  DllCall = "Pass a native function name followed by type and value pairs. Use `Ptr` for pointer-sized arguments.",
}

---Recover a call signature from a reference page.
---@param page string
---@param line string
local function signature(page, line)
  local before, name, tail =
    line:match('^(.-)<span class="func">([#_%w]+)</span>(.*)')
  if not name then return end
  before, tail = plain(before), plain(tail)
  local owner = before:match("([%w_]+)%.$")
  if owner == "Obj" then owner = "Object" end
  local args = tail:match("^(%b())")
  local kind = args and (owner and "method" or "function")
    or owner and "property"
    or "keyword"
  local group = owner
    or (
      name:sub(1, 1) == "#" and "directives"
      or args and "functions"
      or "commands"
    )
  local syntax = before .. name .. tail
  if before ~= "" and not owner then syntax = before .. " " .. name .. tail end
  if not args and tail:match("^%[[%w_]") then
    syntax = before .. name .. " " .. tail
  elseif not args and tail:match("^%w") then
    syntax =
      syntax:gsub(name .. tail:sub(1, 1), name .. " " .. tail:sub(1, 1), 1)
  end
  local key = (owner or "") .. ":" .. name .. ":" .. kind
  if not owner and args then
    if seen[name] then return end
    key = key .. args
  end
  local id = owner and (owner .. "." .. name) or name
  local guidance = assert(hints[id] or usage[id], "Missing v1 usage for " .. id)
  local result = results[name] or page == "Math" and "number"
  local text = "--- "
    .. guidance
    .. "\n--- `"
    .. syntax
    .. "` · [v1 reference](https://www.autohotkey.com/docs/v1/lib/"
    .. page
    .. ".htm)\n"
    .. "---@"
    .. kind
    .. " "
    .. name
    .. (args or "")
    .. "\n---@syntax "
    .. syntax
    .. (owner and "\n---@scope " .. owner or "")
    .. (args and result and "\n---@return " .. result or "")
  emit(group, key, text)
end

gen.main(function(args)
  local docs = assert(args[1], "Expected AutoHotkeyDocs v1 checkout") .. "/docs"
  for name in gen.read(out .. "builtins.api"):gmatch("%-%-%-@function ([%w_]+)") do
    seen[name] = true
  end
  local paths = assert(system.list_dir(docs .. "/lib"))
  table.sort(paths)
  for _, path in ipairs(paths) do
    local page = path:match("^(.+)%.htm$")
    if page then
      local html = gen.read(docs .. "/lib/" .. path)
      for body in html:gmatch('<pre class="Syntax"[^>]*>(.-)</pre>') do
        for line in body:gmatch("[^\r\n]+") do
          signature(page, line)
        end
      end
    end
  end
  for cell in gen.read(docs .. "/Variables.htm"):gmatch("<td[^>]*>(.-)</td>") do
    if
      cell:match("^A_")
      or cell:match("^Clipboard")
      or cell:match("^ErrorLevel")
    then
      for name in cell:gsub("<br%s*/?>", " "):gmatch("[A-Z][%w_]*") do
        if
          name:match("^A_")
          or name == "Clipboard"
          or name == "ClipboardAll"
          or name == "ErrorLevel"
        then
          local words = name:gsub("^A_", ""):gsub("(%l)(%u)", "%1 %2")
          emit(
            "variables",
            name,
            "--- Read "
              .. words
              .. " directly in an expression. Use `%"
              .. name
              .. "%` in traditional command arguments.\n---@variable "
              .. name
          )
        end
      end
    end
  end
  for group, entries in pairs(groups) do
    local lines = {}
    for _, key in ipairs(gen.keys(entries)) do
      lines[#lines + 1] = entries[key]
    end
    gen.write(out .. group .. ".api", table.concat(lines, "\n\n") .. "\n")
  end
end)
