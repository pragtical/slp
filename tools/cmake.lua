---CMake documents both its command overloads and its data vocabulary in
---reStructuredText. Retain the upstream placeholder notation in signatures.

---Normalize whitespace, links and inline roles from reStructuredText.
---@param text string
local function normalize(text)
  return (
    text
      :gsub("%s+", " ")
      :gsub("^ ", "")
      :gsub(" $", "")
      :gsub(":%w[%w_]*:`([^`]+)`", "`%1`")
      :gsub("``", "`")
      :gsub("`_", "`")
      :gsub("^%* ", "")
  )
end

---Find the first usable prose paragraph in a command's documentation.
---@param text string
local function summary(text)
  for chunk in (text .. "\n\n"):gmatch("(.-)\n%s*\n") do
    local paragraph = normalize(chunk)
    if
      #paragraph >= 16
      and paragraph:match("^[%w`*]")
      and not paragraph:match("%.%. ")
      and not paragraph:match(" [%-=^]+$")
      and not paragraph:match("^%w+%(")
    then
      if #paragraph > 750 then
        paragraph = paragraph:match("^(.-%. )") or paragraph
      end
      return paragraph
    end
  end
end

---Extract distinct command invocation forms from the reference text.
---@param text string
---@param name string
local function overloads(text, name)
  local result, seen = {}, {}
  for raw in text:gmatch("\n +" .. name .. "%s*(%b())") do
    local args = normalize(raw):gsub("`([^`]+)`", "%1")
    if
      not seen[args]
      and (
        #result == 0
        or args:match("<[%w_:%-]+>") and not args:find("$<", 1, true)
      )
    then
      result[#result + 1] = args
      seen[args] = true
    end
  end
  return result
end

local visibility = "PRIVATE PUBLIC INTERFACE"
local choices = {
  target_link_libraries = visibility .. " debug optimized general",
  target_sources = visibility .. " FILE_SET TYPE BASE_DIRS FILES",
  target_compile_features = visibility,
  target_compile_definitions = visibility,
  target_compile_options = "BEFORE " .. visibility,
  target_link_directories = "BEFORE " .. visibility,
  target_link_options = "BEFORE " .. visibility,
  target_include_directories = "SYSTEM AFTER BEFORE " .. visibility,
  add_library = "STATIC SHARED MODULE OBJECT INTERFACE IMPORTED ALIAS EXCLUDE_FROM_ALL",
  add_executable = "WIN32 MACOSX_BUNDLE EXCLUDE_FROM_ALL IMPORTED ALIAS",
  find_package = "REQUIRED QUIET COMPONENTS OPTIONAL_COMPONENTS CONFIG MODULE EXACT NO_MODULE GLOBAL",
  cmake_policy = "SET GET VERSION PUSH POP",
  message = "FATAL_ERROR SEND_ERROR WARNING AUTHOR_WARNING DEPRECATION NOTICE STATUS VERBOSE DEBUG TRACE CHECK_START CHECK_PASS CHECK_FAIL",
  option = "ON OFF",
  project = "LANGUAGES VERSION DESCRIPTION HOMEPAGE_URL",
  install = "TARGETS IMPORTED_RUNTIME_ARTIFACTS FILES PROGRAMS DIRECTORY SCRIPT CODE EXPORT RUNTIME_DEPENDENCY_SET",
}
local sections = {
  command = "function",
  variable = "variable",
  envvar = "variable",
  policy = "constant",
  module = "module",
  prop_cache = "property",
  prop_dir = "property",
  prop_fs = "property",
  prop_gbl = "property",
  prop_inst = "property",
  prop_sf = "property",
  prop_test = "property",
  prop_tgt = "property",
  prop_rule = "property",
}

---@param gen table
return function(gen)
  local root = assert(
    gen.run("cmake", "--system-information"):match('CMAKE_ROOT "([^"]+)"')
  )
  local out = gen.languages .. "/cmake/libraries/stdlib/"
  local license = os.getenv("CMAKE_LICENSE") or root .. "/Copyright.txt"
  if not system.get_file_info(license) then
    license = "/usr/share/licenses/cmake/LICENSE.rst"
  end
  gen.write(out .. "LICENSE", gen.read(license))
  for section, kind in pairs(sections) do
    local path = root .. "/Help/" .. section .. "/"
    local data = {}
    local files = assert(system.list_dir(path))
    table.sort(files)
    for _, file in ipairs(files) do
      local stem = file:match("^(.+)%.rst$")
      if stem then
        local text = gen.read(path .. file):gsub("\r", "")
        if section == "module" then
          local module =
            text:match("%.%. cmake%-module:: %.%./%.%./(Modules/%S+)")
          if module then
            local source = gen.read(root .. "/" .. module)
            text = source:match("%[=*%[%.rst:%s*(.-)%]=*%]") or text
          end
        end
        local replacements = {}
        for label, value in text:gmatch("%.%. |([%w_]+)| replace:: ([^\n]+)") do
          replacements[label] = value
        end
        text = text
          :gsub("%.%. include:: (include/[%w_%.%-]+%.rst)", function(file)
            if system.get_file_info(path .. file) then
              return "\n" .. gen.read(path .. file) .. "\n"
            end
          end)
          :gsub("|([%w_]+)|", replacements)
        local name = text:match("^([^\n]+)\n%-+%s*\n") or stem
        if name:find("%s") or kind == "function" or kind == "module" then
          name = stem
        end
        local url = "https://cmake.org/cmake/help/latest/"
          .. section
          .. "/"
          .. stem
          .. ".html"
        local docs = {
          find_file = "Search for a file and cache its full path. Test the result before use because a failed lookup ends in `-NOTFOUND`.",
          find_path = "Locate the directory containing a named file. Test the result before adding it to include paths.",
          find_library = "Search for a library and cache its full path for use in `target_link_libraries`.",
          find_program = "Locate an executable and cache its path. Validate the result before calling `execute_process`.",
          UseJavaClassFilelist = "Internal UseJava helper that constructs the list of class files for a JAR. Use `include(UseJava)` from project code.",
          UseJavaSymlinks = "Internal UseJava helper for JAR symlinks. Use `include(UseJava)` to access the public commands.",
        }
        local doc = docs[name] or summary(text)
        assert(doc, section .. "/" .. name)
        local forms = kind == "function" and overloads(text, name) or {}
        if #forms == 0 then forms[1] = kind == "function" and "(...)" or "" end
        for _, args in ipairs(forms) do
          local record = "--- "
            .. doc
            .. "\n--- [CMake reference]("
            .. url
            .. ")\n---@"
            .. kind
            .. " "
            .. name
            .. args
          for choice in (choices[name] or ""):gmatch("%S+") do
            record = record .. "\n---@value " .. choice
          end
          data[#data + 1] = record
        end
      end
    end
    gen.write(
      out .. (section == "command" and "commands" or section) .. ".api",
      table.concat(data, "\n\n") .. "\n"
    )
  end
end
