---Check persistence, transactions, reader visibility and index deletion.

local test = require "core.test"
local core = require "core"
local common = require "core.common"
local Database = require "plugins.slp.index.database"
local Reader = require "plugins.slp.index.reader"
local Index = require "plugins.slp.index.symbols"

---Create a minimal file record containing one named symbol.
---@param name string
local function record(name)
  return {
    stamp = "valid",
    symbols = {
      {
        name = name,
        kind = "function",
        line = 2,
        col = 4,
        declaration = 'func("' .. name .. '", "\\t")',
        signature = "(x)",
      },
    },
    references = {},
    locals = {},
    imports = { { spec = "./example", default = true, line = 1 } },
  }
end

test.describe("SQLite project index", function()
  test.before_each(function(ctx)
    ctx.path = core.temp_filename("-symbols")
    assert(system.mkdir(ctx.path))
  end)

  test.after_each(function(ctx)
    if ctx.reader then ctx.reader:close() end
    if ctx.store then ctx.store:close() end
    common.rm(ctx.path, true)
  end)

  ---Reopen the fixture writer for the requested language.
  ---@param ctx table
  ---@param language string
  ---@param revision? integer
  local function writer(ctx, language, revision)
    if ctx.store then ctx.store:close() end
    ctx.store = assert(Database.open(ctx.path, language, revision))
    return ctx.store
  end

  ---Publish the committed file through a fresh reader.
  ---@param ctx table
  ---@param key string
  local function index_file(ctx, key)
    local store = ctx.store
    store:commit()
    local row = store:manifest({ [key] = true })[key]
    local reader = assert(Reader.open(ctx.path, store.language))
    ctx.reader = reader
    local index = Index.new()
    index:attach(ctx.path, reader)
    local file = reader:file(ctx.path .. PATHSEP .. key, row.id, row.count)
    index:replace(file.path, file)
    return index, file
  end

  test.test(
    "isolates language records and revisions in one project database",
    function(ctx)
      local c = writer(ctx, "C", 1)
      c:add("shared.h", record("onlyC"))
      c:commit()
      local cpp = writer(ctx, "C++", 2)
      cpp:add("shared.h", record("onlyCpp"))
      local index = index_file(ctx, "shared.h")
      test.ok(index.names.onlyCpp)
      test.is_nil(index.names.onlyC)
      test.equal(#index:search("onlyC"), 1)
      test.equal(cpp:manifest()["shared.h"].revision, 2)
      local newer = writer(ctx, "C", 3)
      test.equal(newer:manifest()["shared.h"].revision, 1)
      test.equal(newer.conn:query_single("SELECT count(*) FROM files"), 2)
      test.equal(newer.conn:query_single("PRAGMA integrity_check"), "ok")
    end
  )

  test.test(
    "preserves typed declarations, call sites and imported base aliases",
    function(ctx)
      local store = writer(ctx, "TypeScript")
      local rec = record("Shape")
      local tag = rec.symbols[1]
      tag.kind, tag.scope, tag.type_name, tag.inherits =
        "class", "ui", "ui.Shape", "Parent<T>"
      tag.parameters =
        { { name = "x", typeref = "string", documentation = "café" } }
      tag.exported, tag.default_export, tag.export_as = true, true, "Widget"
      rec.symbols[2] = { name = "ui", kind = "namespace", line = 1, col = 1 }
      rec.imports[1].alias, rec.imports[1].name = "Parent", "Base"
      rec.locals[1] =
        { name = "y", typeref = "Shape", line = 5, col = 7, stop = 23 }
      rec.occurrences = { move = { "6:5", "8:12" } }
      rec.references[1] =
        { name = "move", receiver = "y", roles = "call", line = 6, col = 5 }
      local key = "l'été.ts"
      store:add(key, rec)
      local index, file = index_file(ctx, key)
      test.equal(file.default_export, "Shape")
      test.equal(file.export_aliases.Widget, "Shape")
      test.equal(file.imports[1].default, true)
      test.equal(file.locals[1].stop, 23)
      test.equal(file.namespaces[1].name, "ui")
      test.ok(index:has_namespaces())
      test.equal(index:annotated_type("ui.Shape"), "Shape")
      test.equal(next(index.members.ui).name, "Shape")
      test.equal(next(index.derived.Base).name, "Shape")
      test.equal(next(index.derived.Parent).name, "Shape")
      test.equal(next(index.bases.Shape).parameters[1].documentation, "café")
      test.equal(index:references("move")[1].receiver, "y")
      local positions
      ctx.reader:occurrences("move", function(candidate, text, stamp)
        test.equal(candidate, file)
        test.equal(stamp, "valid")
        positions = text
      end)
      test.equal(positions, "6:5,8:12")
      store:remove(key)
      store:commit()
      for _, name in ipairs {
        "symbols",
        "parameters",
        "inheritance",
        "imports",
        "refs",
        "occurrences",
        "locals",
      } do
        test.equal(store.conn:query_single("SELECT count(*) FROM " .. name), 0)
      end
      test.is_nil(store.conn:query_single("PRAGMA foreign_key_check"))
    end
  )

  test.test(
    "exposes only committed changes and rolls back interrupted replacements",
    function(ctx)
      local store = writer(ctx, "Lua")
      store:add("one.lua", record("first"))
      local index, file = index_file(ctx, "one.lua")
      store:add("one.lua", record("cancelled"))
      test.equal(
        file.reader.conn:query_single("SELECT name FROM symbols"),
        "first"
      )
      store = writer(ctx, "Lua")
      test.equal(store:manifest()["one.lua"].id, file.id)
      local id = store:add("one.lua", record("updated"))
      store:commit()
      test.not_equal(id, file.id)
      test.is_nil(index.names.updated)
      index:replace(file.path, file.reader:file(file.path, id, 1))
      test.ok(index.names.updated)
      test.is_nil(index.names.first)
      test.is_nil(index.names.cancelled)
    end
  )

  test.test(
    "keeps a large file lazy across lookup, prefix, search and buffer changes",
    function(ctx)
      local store = writer(ctx, "C")
      local data = record("large")
      for i = 1, 17000 do
        data.symbols[i] = {
          name = "f" .. i,
          scope = "group" .. i,
          signature = "(type" .. i .. " arg)",
          declaration = "type" .. i .. " f" .. i .. "()",
          kind = "function",
          line = i,
          col = 2,
        }
      end
      local doc = 'A "quote", a backslash \\, a newline\nand UTF-8 α'
      data.symbols[17000].documentation, data.symbols[17000].exported =
        doc, false
      data.references = {
        { name = "sample.h", kind = "call", line = 1, col = 2 },
        { name = "sample.h", kind = "header", line = 1, col = 11 },
        { name = "sample.h", kind = "header", line = 2, col = 11 },
      }
      store:add("large.c", data)
      local index, file = index_file(ctx, "large.c")
      test.equal(index.count, 17000)
      test.equal(next(index.names.f17000).documentation, doc)
      test.equal(next(index.names.f17000).exported, false)
      test.ok(index:complete("f1700", file.path).f17000)
      test.equal(index:search("f17000")[1].tag.line, 17000)
      test.is_nil(rawget(file, "tags"))
      local source =
        { abs_filename = file.path, lines = { "#include <sample.h>\n" } }
      local _, _, _, _, ref =
        require("plugins.slp.analysis.context").symbol(index, source, 1, 13)
      test.equal(ref.kind, "header")
      test.equal(ref.line, 1)
      test.equal(ref.col, 11)
      test.is_nil(file.reader:reference_at(file, 3, "sample.h"))
      test.is_nil(file.reader.cache["references" .. file.id])
      test.is_nil(next(index.live.names))
      for i = 1, 2600 do
        test.ok(index.names["f" .. i])
      end
      test.ok(file.reader.weight <= 2048)
      index:replace(
        file.path,
        { language = "C", buffer = true, tags = record("live").symbols }
      )
      test.is_nil(index.names.f17000)
      test.ok(index.names.live)
      test.is_nil(index:complete("f1700", file.path).f17000)
      index:replace(file.path, file)
      test.ok(index.names.f17000)
      test.is_nil(index.names.live)
    end
  )

  test.test(
    "filters large receiver and module completions before sampling",
    function(ctx)
      local store = writer(ctx, "TypeScript")
      local data = record("sample")
      for i = 1, 1000 do
        data.symbols[i] = {
          name = "m" .. i,
          kind = "method",
          scope = "Big",
          line = i,
          col = 3,
          exported = true,
        }
      end
      data.symbols[1001] = {
        name = "target",
        scope = "Big",
        kind = "method",
        line = 1001,
        col = 3,
        export_as = "otherName",
        exported = true,
      }
      store:add("large.ts", data)
      local index, file = index_file(ctx, "large.ts")
      local path = file.path
      local query =
        { module = { [path] = true }, preferred = {}, imports = {}, line = 1 }
      test.ok(index:complete("targ", path, "Big").target)
      test.ok(index:complete("other", path, "lib", query).otherName)
      test.equal(index:definitions("target", path, "Big")[1].line, 1001)
      test.equal(
        index:definitions("otherName", path, "lib", query)[1].line,
        1001
      )
      test.is_nil(rawget(file, "tags"))
    end
  )

  test.test(
    "resumes a search in another file after a complete page",
    function(ctx)
      local store = writer(ctx, "Lua")
      local data = record("first")
      for i = 1, 512 do
        data.symbols[i] = record("s" .. i).symbols[1]
      end
      store:add("one.lua", data)
      local second = store:add("two.lua", record("needle"))
      local index, file = index_file(ctx, "one.lua")
      local path = ctx.path .. PATHSEP .. "two.lua"
      index:replace(path, file.reader:file(path, second, 1))
      local checkpoints = 0
      local found = index:search("needle", nil, function()
        checkpoints = checkpoints + 1
        return true
      end)
      test.equal(checkpoints, 1)
      test.equal(#found, 1)
      test.equal(found[1].tag.path, path)
    end
  )

  test.test(
    "limits contextual candidates after filtering their kind",
    function(ctx)
      local store = writer(ctx, "CSS")
      local data = record("example")
      for i = 1, 520 do
        data.symbols[i] =
          { name = "item" .. i, kind = "class", line = i, col = 2 }
      end
      data.symbols[521] =
        { name = "itemTarget", kind = "id", line = 521, col = 2 }
      store:add("main.css", data)
      local index, file = index_file(ctx, "main.css")
      local query = {
        phrase = "id",
        imports = {},
        preferred = { [file.path] = 1 },
        line = 1,
      }
      local items = index:complete("item", file.path, nil, query)
      test.ok(items.itemTarget)
      test.is_nil(items.item1)
      test.is_nil(rawget(file, "tags"))
    end
  )

  test.test(
    "retains a visible child namespace after a full page of unrelated names",
    function(ctx)
      local store = writer(ctx, "PHP")
      local data = record("discard")
      for i = 1, 600 do
        data.symbols[i] = {
          name = "Shared",
          kind = "namespace",
          scope = "External",
          line = i,
          col = 1,
        }
      end
      data.symbols[601] = {
        name = "Shared",
        kind = "namespace",
        scope = "Local",
        line = 601,
        col = 1,
      }
      store:add("shared.php", data)
      local index, file = index_file(ctx, "shared.php")
      local query = {
        language = "PHP",
        namespace = "Local",
        line = 1,
        imports = {},
        preferred = {},
      }
      for _, automatic in ipairs { true, false } do
        query.automatic = automatic
        local items = index:complete("Sha", "client.php", nil, query)
        test.ok(items.Shared)
        test.equal(items.Shared.tag.scope, "Local")
      end
      test.is_nil(rawget(file, "tags"))
    end
  )

  test.test(
    "samples root types and distinct namespaces from visible files",
    function(ctx)
      local store = writer(ctx, "PHP")
      local data = record("discard")
      for i = 1, 750 do
        data.symbols[i] =
          { name = "Shared", kind = "namespace", line = i, col = 1 }
      end
      data.symbols[751] = {
        name = "Nested",
        kind = "namespace",
        scope = "Shared",
        line = 751,
        col = 1,
      }
      data.symbols[752] =
        { name = "Other", kind = "namespace", line = 752, col = 1 }
      data.symbols[753] =
        { name = "Service", kind = "class", line = 753, col = 1 }
      data.symbols[754] =
        { name = "Hidden", kind = "class", line = 754, col = 1 }
      local hidden = store:add("first.php", data)
      data.symbols[754] = nil
      store:add("second.php", data)
      local index, file = index_file(ctx, "second.php")
      local query = {
        automatic = true,
        namespace_path = "",
        language = "PHP",
        root_kinds = { class = true, variable = true },
        construction = { kinds = { "class" }, separators = { ["\\"] = true } },
        preferred = {},
        imports = {},
        line = 1,
      }
      local reader = file.reader
      local previous =
        reader:file(ctx.path .. "/first.php", hidden, #data.symbols)
      index:replace(previous.path, previous)
      index:replace(previous.path, nil)
      local root = index:complete("", nil, "", query)
      test.ok(root.Service and root.Other and root.Shared)
      test.equal(root.Shared.tag.path, file.path)
      test.is_nil(root.Nested)
      test.is_nil(root.Hidden)
      local namespaces = reader:bucket("namespaces", "Shared")
      test.is_nil(next(namespaces, next(namespaces)))
      local nested = {}
      reader:namespace_children(
        "Shared",
        "ne",
        function(_, name) nested[name] = true end
      )
      test.ok(nested.Nested)
      test.is_nil(nested.Shared)
      test.is_nil(rawget(file, "tags"))
    end
  )

  test.test(
    "excludes sigiled variables before sampling bare names",
    function(ctx)
      local store = writer(ctx, "PHP")
      local data = record("dateFromString")
      for i = 1, 600 do
        data.symbols[i + 1] = {
          name = "date" .. i,
          kind = "variable",
          line = i + 2,
          col = 2,
        }
      end
      store:add("dates.php", data)
      local index, file = index_file(ctx, "dates.php")
      local query = {
        language = "PHP",
        variable_only = false,
        automatic = true,
        imports = {},
        preferred = {},
        line = 1,
      }
      local items = index:complete("date", file.path, nil, query)
      test.ok(items.dateFromString)
      test.is_nil(items.date1)
      query.variable_only = nil
      test.ok(index:complete("date", file.path, nil, query).date1)
    end
  )

  test.test(
    "uses the prefix sample for common exact spellings while typing",
    function(ctx)
      local store = writer(ctx, "C")
      local data = record("repeatName")
      for i = 1, 600 do
        data.symbols[i] = {
          name = "repeatName",
          kind = "function",
          line = i,
          col = 1,
        }
      end
      store:add("common.c", data)
      local index, file = index_file(ctx, "common.c")
      local reader = file.reader
      local bucket = reader.bucket
      ---@param field string
      ---@param key string
      function reader:bucket(field, key)
        test.not_ok(field == "names" and key == "repeatName")
        return bucket(self, field, key)
      end
      local query = { automatic = true, imports = {}, preferred = {}, line = 1 }
      local items = index:complete("repeatName", file.path, nil, query)
      test.ok(items.repeatName)
      test.equal(items.repeatName.tag.path, file.path)
      reader.bucket = nil
      test.equal(#index:definitions("repeatName", file.path), 600)
    end
  )

  test.test(
    "hydrates parameter help only for the highlighted automatic result",
    function(ctx)
      local store = writer(ctx, "C")
      local data = record("example")
      for i = 1, 60 do
        local tag = record("helper" .. i).symbols[1]
        tag.parameters = { { name = "x", documentation = "parameter " .. i } }
        data.symbols[i] = tag
      end
      store:add("main.c", data)
      local index, file = index_file(ctx, "main.c")
      local query = { automatic = true, imports = {}, preferred = {}, line = 1 }
      local items = index:complete("hel", file.path, nil, query)
      local item = items.helper24
      test.is_nil(rawget(item.tag, "parameters"))
      local selected = {}
      item.onhover(1, selected)
      test.contains(selected.desc, "parameter 24")
      test.is_nil(rawget(items.helper25.tag, "parameters"))
      test.contains(
        index:complete("helper24", file.path, nil, query).helper24.desc,
        "parameter 24"
      )
    end
  )

  test.test("treats wildcards and quotes in a prefix literally", function(ctx)
    local store = writer(ctx, "Lua")
    local key = "example.lua"
    local data = record("a_!%'value")
    data.symbols[2] = record("ax!%'other").symbols[1]
    store:add(key, data)
    local _, file = index_file(ctx, key)
    local names = {}
    file.reader:complete(
      "a_!%'",
      { file.id },
      function(_, name) names[name] = true end
    )
    test.ok(names["a_!%'value"])
    test.is_nil(names["ax!%'other"])
  end)

  test.test(
    "separates same-name roots and checks ownership before reading or deleting",
    function(ctx)
      local a = ctx.path .. PATHSEP .. "a" .. PATHSEP .. "demo"
      local b = ctx.path .. PATHSEP .. "b" .. PATHSEP .. "demo"
      local db_a = Database.path(a, true, ctx.path)
      local db_b = Database.path(b, false, ctx.path)
      test.not_equal(db_a, db_b)
      test.equal(Database.path(a .. PATHSEP .. ".", false, ctx.path), db_a)
      test.match(common.basename(db_a), "^demo%-%x+%.db$")
      local writer = assert(Database.open(a, "Lua", 1, nil, ctx.path))
      test.equal(writer.conn:query_single("SELECT root FROM project"), a)
      writer:close()
      assert(os.rename(db_a, db_b))
      test.is_nil(Database.connect(b, false, nil, ctx.path))
      test.equal(Database.delete(ctx.path, b).failed, 1)
      test.equal(Database.delete(ctx.path).failed, 1)
      test.ok(system.get_file_info(db_b))
      assert(os.rename(db_b, db_a))
      test.equal(Database.delete(ctx.path, a).removed, 1)
      test.is_nil(system.get_file_info(db_a))
    end
  )

  test.test(
    "preserves a project database while another connection is using it",
    function(ctx)
      local file = Database.path(ctx.path, true, ctx.path)
      local writer = assert(Database.open(ctx.path, "Lua", 1, nil, ctx.path))
      writer:add("main.lua", record("active"))
      test.equal(Database.delete(ctx.path, ctx.path).failed, 1)
      test.ok(system.get_file_info(file))
      writer:commit()
      writer:close()
      test.equal(Database.delete(ctx.path, ctx.path).removed, 1)
    end
  )

  test.test("leaves an unrelated database intact", function(ctx)
    local db = require "db"
    local path = assert(Database.path(ctx.path, true))
    local conn = assert(db.open(path, "rwc"))
    assert(
      conn:exec(
        "CREATE TABLE unrelated (value); INSERT INTO unrelated VALUES (7)"
      )
    )
    conn:close()
    test.is_nil(Database.open(ctx.path, "Lua"))
    conn = assert(db.open(path, "ro"))
    test.equal(conn:query_single("SELECT value FROM unrelated"), 7)
    conn:close()
  end)
end)
