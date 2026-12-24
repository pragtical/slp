---Check installed-source discovery, caching and isolation from project edits.

local core = require "core"
local common = require "core.common"
local test = require "core.test"
local Languages = require "plugins.slp.protocol.languages"
local External = require "plugins.slp.libraries.external"
local Imports = require "plugins.slp.analysis.imports"
local Index = require "plugins.slp.index.symbols"

---Collect a package's default roots for a simulated platform and environment.
---@param language string
---@param platform string
---@param env table
local function defaults(language, platform, env)
  local paths = {}
  local rule = Languages.rules(language).import_search
  rule.roots(
    function(path) paths[path] = true end,
    platform,
    function(name) return env[name] end
  )
  return paths
end

test.describe("Installed import search", function()
  test.test(
    "preserves personal import aliases during incremental scans",
    function()
      local catalog = {
        headers = { ["local.inc"] = true },
        index = {
          files = {
            mine = {
              user = true,
              annotated = true,
              interface = "mine/sdk.inc",
              import_name = "sdk.inc",
              import_aliases = { "local.inc" },
            },
            standard = {
              annotated = true,
              interface = "stdlib/sdk.inc",
              import_name = "sdk.inc",
            },
          },
        },
      }
      local options = assert(External.options({}, "C", catalog, true))
      test.equal(options.provided["sdk.inc"], "user")
      test.equal(options.provided["local.inc"], "user")
    end
  )

  test.test(
    "matches literal include filenames across language families",
    function()
      for _, id in ipairs {
        "glsl",
        "hlsl",
        "fortran",
        "assembly_x86",
        "assembly_riscv",
        "sh",
        "make",
        "iss",
        "angelscript",
      } do
        local language = assert(Languages.resolve(id))
        local index = Index.new()
        local path = "sdk/shared.inc"
        index:replace(path, {
          path = path,
          language = language,
          imports = {},
          tags = {},
        })
        test.is_nil(
          next(Imports.resolve(index, "client", "shared", language)),
          id
        )
        test.ok(
          Imports.resolve(index, "client", "shared.inc", language)[path],
          id
        )
      end
    end
  )

  test.test(
    "uses the host path separator and dialect's include variable",
    function()
      local windows = defaults("C++", "Windows", {
        INCLUDE = [["C:\SDK Kits";D:\Tools]],
        CPLUS_INCLUDE_PATH = [[C:\Cross]],
        C_INCLUDE_PATH = [[C:\Other]],
      })
      test.ok(windows[ [[C:\SDK Kits]] ] and windows[ [[D:\Tools]] ])
      test.ok(windows[ [[C:\Cross]] ])
      test.is_nil(windows[ [[C:\Other]] ])
      test.is_nil(windows["/usr/include"])
      local linux = defaults(
        "C",
        "Linux",
        { CPATH = "/common:/extra", C_INCLUDE_PATH = "/custom" }
      )
      test.ok(linux["/common"] and linux["/extra"] and linux["/custom"])
      test.ok(linux["/usr/include"])
      local mac = defaults("Objective-C", "Mac OS X", {
        SDKROOT = "/SDK",
        OBJC_INCLUDE_PATH = "/extra",
      })
      test.ok(mac["/SDK/usr/include"] and mac["/extra"])
    end
  )

  test.test(
    "reads only the compiler search list and ignores framework annotations",
    function()
      for language, dialect in pairs {
        C = "c",
        ["C++"] = "c++",
        ["Objective-C"] = "objective-c",
      } do
        local probe = Languages.rules(language).import_search.probe
        test.equal(
          table.concat(probe.args, " "),
          "-E -x " .. dialect .. " - -v"
        )
        local paths = assert(probe.parse(table.concat({
          " /ignored",
          "#include <...> search starts here:",
          " /Tools/SDK Includes",
          " /system/frameworks (framework directory)",
          " /second",
          "End of search list.",
          " /ignored",
        }, "\r\n")))
        test.equal(table.concat(paths, ","), "/Tools/SDK Includes,/second")
        local missing = probe.parse("no search paths")
        test.is_nil(missing)
      end
    end
  )

  test.test(
    "supports a different public name from the installed filename",
    function()
      local index, path = Index.new(), "pkg/libwidget.inc"
      index:replace(path, {
        path = path,
        language = "C",
        library = "Installed library",
        interface = "libwidget.inc",
        import_name = "api.widget",
        import_aliases = { "compat.widget" },
        external = true,
        tags = {},
        imports = {},
      })
      test.ok(Imports.resolve(index, "main.c", "api.widget", "C")[path])
      test.ok(Imports.resolve(index, "main.c", "compat.widget", "C")[path])
      index:replace(path, nil)
      test.is_nil(Imports.resolve(index, "main.c", "api.widget", "C")[path])
      test.is_nil(Imports.resolve(index, "main.c", "compat.widget", "C")[path])
    end
  )

  test.test("needs no rule for direct spellings and can be disabled", function()
    test.ok(not External.enabled({}, "JSON"))
    test.ok(
      External.enabled({ import_paths = { JSON = { "/configured" } } }, "JSON")
    )
    test.ok(not External.enabled({ external_imports = false }, "C++"))
    test.ok(not External.enabled({ import_paths = { JSON = {} } }, "JSON"))
  end)

  test.test(
    "keeps literal headers distinct from unrelated file stems",
    function()
      local index = Index.new()
      local file = {
        path = "sdk/wx/vector.h",
        language = "C++",
        external = true,
        library = "Installed library",
        interface = "wx/vector.h",
        import_name = "wx/vector.h",
        imports = {},
        tags = {},
      }
      index:replace(file.path, file)
      test.is_nil(next(Imports.resolve(index, "main.cpp", "vector", "C++")))
      test.is_nil(next(Imports.resolve(index, "main.cpp", "vector.h", "C++")))
      test.ok(
        Imports.resolve(index, "main.cpp", "wx/vector.h", "C++")[file.path]
      )
      for _, name in ipairs { "vector", "debug/vector" } do
        local path = "sdk/" .. name
        index:replace(path, {
          path = path,
          language = "C++",
          external = true,
          library = "Installed library",
          interface = name,
          import_name = "vector",
          imports = {},
          tags = {},
        })
      end
      local paths = Imports.resolve(index, "main.cpp", "vector", "C++")
      test.ok(paths["sdk/vector"])
      test.is_nil(paths["sdk/debug/vector"])
      index:replace("sdk/vector", nil)
      index:replace("sdk/debug/vector", nil)
      for _, language in ipairs { "C", "C++", "Objective-C" } do
        local path = "project/vector.h"
        index:replace(
          path,
          { path = path, language = language, tags = {}, imports = {} }
        )
        test.is_nil(
          next(Imports.resolve(index, "project/main", "vector", language))
        )
        test.ok(
          Imports.resolve(index, "project/main", "vector.h", language)[path]
        )
      end
    end
  )

  test.before_each(function(ctx)
    ctx.root = core.temp_filename("-import-search")
    ctx.dir = ctx.root .. PATHSEP .. "include"
    assert(common.mkdirp(ctx.dir))
    ctx.target = ctx.dir .. PATHSEP .. "slp-test.scad"
    assert(io.open(ctx.target, "wb")):close()
  end)

  test.after_each(function(ctx) common.rm(ctx.root, true) end)

  test.test("limits source spellings to the configured directory", function(ctx)
    local resolver = External.new({
      language = "OpenSCAD",
      roots = {},
      search = { paths = { ctx.dir } },
    }, function() return true end)
    for _, bad in ipairs {
      "../include/slp-test.scad",
      ctx.target,
      "/slp-test.scad",
      "C:\\slp-test.scad",
      "\\\\server\\slp-test.scad",
      "./slp-test.scad",
      "a//b",
      "a\0b",
    } do
      test.ok(not resolver:resolve(bad))
    end
    test.equal(resolver.checks, 0)
    test.equal(resolver:resolve("slp-test.scad").path, ctx.target)
    resolver:provide("vendor/slp-test.scad")
    test.ok(not resolver:resolve("slp-test.scad"))
  end)

  test.test(
    "rejects project tools and keeps direct paths ahead of child directories",
    function(ctx)
      local resolver = External.new({
        language = "C",
        roots = { ctx.root },
        search = { paths = { ctx.root, ctx.dir }, tool = ctx.target },
      }, function() return true end)
      test.equal(resolver:resolve("slp-test.scad").root, ctx.dir)
      test.ok(resolver.warning:find("inside the project", 1, true))
      test.is_nil(resolver.children)
    end
  )
end)
