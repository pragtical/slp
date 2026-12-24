---Search source packages for the classes named by Java imports.

local Search = require "plugins.slp.libraries.importsearch"

---Static coordinates only. Never evaluate build files or follow a repository
---URL supplied by the project.
---@param project slp.package_root
---@param add function
local function dependencies(project, add)
  ---Resolve a dependency from its group, artifact and version.
  ---@param group string
  ---@param name string
  ---@param version string
  local function coordinate(group, name, version)
    if
      group
      and group:match("^[%w_.-]+$")
      and name
      and name:match("^[%w_.-]+$")
      and version
      and version:match("^%d[%w_.-]*$")
    then
      add(group, name, version)
    end
  end
  local pom = project.read("pom.xml") or ""
  local start = 1
  while true do
    local first, last = pom:find("<dependency>", start, true)
    if not first then break end
    local stop = pom:find("</dependency>", last + 1, true)
    if not stop then break end
    local dep = pom:sub(last + 1, stop - 1)
    start = stop + 13
    coordinate(
      dep:match("<groupId>%s*([^<%s]+)"),
      dep:match("<artifactId>%s*([^<%s]+)"),
      dep:match("<version>%s*([^<%s]+)")
    )
  end
  for _, file in ipairs { "build.gradle", "build.gradle.kts" } do
    for line in (project.read(file) or ""):gmatch("[^\r\n]+") do
      if not line:match("^%s*//") then
        coordinate(line:match([=[["']([%w_.-]+):([%w_.-]+):([%w_.-]+)["']]=]))
      end
    end
  end
  for group, name, version in
    (project.read("deps.edn") or ""):gmatch(
      '([%w_.-]+)/([%w_.-]+)%s*{%s*:mvn/version%s*"([^"]+)"'
    )
  do
    coordinate(group, name, version)
  end
  local sbt = project.read("build.sbt") or ""
  local scala = sbt:match('scalaVersion%s*:=%s*"(%d+%.%d+)')
  for group, op, name, version in
    sbt:gmatch('"([%w_.-]+)"%s*(%%+)%s*"([%w_.-]+)"%s*%%%s*"([^"]+)"')
  do
    if op == "%%" and scala then
      name = name .. "_" .. (scala:match("^3%.") and "3" or scala)
    end
    if op == "%" or scala then coordinate(group, name, version) end
  end
end

---@param language string
return function(language)
  local accept = language == "clojure" and Search.members("clj", "cljc", "cljs")
    or Search.members(language == "kotlin" and "kt" or language)
  ---@param project slp.package_root
  return function(project)
    if language == "java" then
      local jdk = project.at(project.getenv("JAVA_HOME"))
      if jdk then
        ---Map a qualified module name to a source path.
        ---@param name string
        local function module_path(name)
          return name:match("^[^/]+%.[^/]+/(.*)$") or name
        end
        jdk.archive("lib/src.zip", accept, module_path)
        jdk.archive("src.zip", accept)
      end
    end
    local home = project.home
    local maven = project.at(
      project.getenv("MAVEN_REPO_LOCAL") or home and home .. "/.m2/repository"
    )
    local gradle = project.at(
      project.getenv("GRADLE_USER_HOME") or home and home .. "/.gradle"
    )
    if not maven and not gradle then return end
    local seen = {}
    dependencies(project, function(group, name, version)
      local suffix = "/" .. name .. "/" .. version
      if seen[group .. suffix] then return end
      seen[group .. suffix] = true
      ---Look for source archives in the dependency cache.
      ---@param cache slp.location
      ---@param path string
      local function sources(cache, path)
        local extracted = path .. "/" .. name .. "-" .. version .. "-sources"
        cache.add(extracted)
        cache.archive(extracted .. ".jar", accept)
        if language == "clojure" then
          cache.archive(path .. "/" .. name .. "-" .. version .. ".jar", accept)
        end
        cache.add(path .. "/src/main/" .. language)
        cache.add(path .. "/src")
        cache.add(path)
      end
      if maven then sources(maven, group:gsub("%.", "/") .. suffix) end
      if gradle then
        local path = "caches/modules-2/files-2.1/" .. group .. suffix
        for _, hash in ipairs(gradle.dirs(path)) do
          sources(gradle, path .. "/" .. hash)
        end
      end
    end)
  end
end
