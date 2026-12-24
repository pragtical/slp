---Apply verified edits with a rollback journal for buffers and saved files.

local core = require "core"
local common = require "core.common"
local config = require "core.config"
local encoding = require "encoding"
local Project = require "plugins.slp.index.project"
local References = require "plugins.slp.navigation.references"
local Storage = require "plugins.slp.index.storage"

local Rename = {}

---Report the source path and the operation that failed to the preview.
---Lua's assert would also prefix expected errors with this plugin's path.
---@param value unknown
---@param message? string
local function check(value, message)
  if not value then error(message or "I/O operation failed", 0) end
  return value
end

---Replace confirmed occurrences in an open document without invalidating later
---offsets.
---@param doc core.doc
---@param file table
---@param replacement string
local function edit_document(doc, file, replacement)
  -- Reverse order keeps all byte positions valid, even on the same line.
  for i = #file.lines, 1, -1 do
    local row = file.lines[i]
    for j = #row.positions, 1, -1 do
      local pos = row.positions[j]
      if pos.checked ~= false then
        doc:remove(row.line, pos.col1, row.line, pos.col2 + 1)
        doc:insert(row.line, pos.col1, replacement)
      end
    end
  end
end

---Apply only the selected spans, preserving BOM, mixed line endings and
---files without a final newline. Verify complete preview rows before writing.
---@param text string
---@param file table
---@param replacement string
local function edited(text, file, replacement)
  local parts, from, number, start = {}, 1, 1, 1
  if text:sub(1, 3) == "\239\187\191" then start = 4 end
  for _, row in ipairs(file.lines) do
    while number < row.line do
      local last = text:find("\n", start, true)
      if not last then return end
      start, number = last + 1, number + 1
    end
    local last = (text:find("\n", start, true) or #text + 1) - 1
    if text:sub(last, last) == "\r" then last = last - 1 end
    if row.text ~= text:sub(start, last) then return end
    for _, pos in ipairs(row.positions) do
      if pos.checked ~= false then
        parts[#parts + 1] = text:sub(from, start + pos.col1 - 2)
        parts[#parts + 1] = replacement
        from = start + pos.col2
      end
    end
  end
  parts[#parts + 1] = text:sub(from)
  return table.concat(parts)
end

---Write a chunk while preserving any earlier failure.
---@param f file*
---@param text string
---@param previous string
local function write(f, text, previous)
  check(f:seek("set", 0))
  check(f:write(text))
  check(f:flush())
  if #text < #previous then check(system.ftruncate(f, #text)) end
end

---Translate a source edit to the destination file's encoding.
---@param bytes string
---@param file table
---@param replacement string
local function convert_edit(bytes, file, replacement)
  local text, charset, bom = Project.decode(bytes, true)
  if not text then return end
  local updated = edited(text, file, replacement)
  if not updated or not charset then return updated end
  local options = { handle_to_bom = not not bom, strict = true }
  if encoding.convert(charset, "UTF-8", text, options) ~= bytes then return end
  return encoding.convert(charset, "UTF-8", updated, options)
end

local stale = "Source changed. Preview again."

---Close the handle even when a conversion, write or flush fails. A failed
---close can itself be the first indication that the write did not finish.
---@param path string
---@param mode string
---@param action function
local function with_file(path, mode, action)
  local f = check(io.open(path, mode))
  local ok, message = pcall(action, f)
  local closed, err = f:close()
  if not ok then error(message, 0) end
  check(closed, err)
end

---Recover the original byte representation for a saved source.
---@param backup file*
---@param item table
local function original_bytes(backup, item)
  check(backup:seek("set", item.offset))
  local bytes = check(backup:read(item.size))
  check(#bytes == item.size, "Incomplete backup")
  return bytes
end

---Stage or commit the verified edits for a file on disk.
---@param item table
---@param replacement string
---@param journal table
---@param commit boolean
local function disk(item, replacement, journal, commit)
  local file = item.file
  check(References.current(file.path, file.stamp), stale)
  with_file(file.path, "r+b", function(f)
    local bytes = check(f:read("*a"))
    check(#bytes == f:seek("end"), "Incomplete read")
    local backup = journal.backup
    if not commit then
      check(convert_edit(bytes, file, replacement), stale)
      item.offset, item.size = check(backup:seek()), #bytes
      check(backup:write(bytes))
      return
    end

    -- Timestamps alone can miss a same-size edit on a coarse filesystem.
    check(bytes == original_bytes(backup, item), stale)
    local updated = check(convert_edit(bytes, file, replacement), stale)
    journal[#journal + 1] = item
    item.writing = updated
    write(f, updated, bytes)
    item.writing = nil
  end)
end

---Check or apply the selected edits to a live buffer.
---@param item table
---@param replacement string
---@param journal table
---@param commit boolean
local function document(item, replacement, journal, commit)
  local file, doc = item.file, item.doc
  if file.doc then
    check(doc == file.doc and doc:get_change_id() == file.id, stale)
  else
    -- Following a result may have opened a previously closed source.
    check(
      not doc:is_dirty() and References.current(file.path, file.stamp),
      stale
    )
  end
  for _, row in ipairs(file.lines) do
    check(doc.lines[row.line] == row.text .. "\n", stale)
  end
  if not commit then return end

  -- Separate the rename from typing on either side. Undo restores the
  -- selections and change ID, but its generated redo must not survive a
  -- failed rename or displace the user's previous redo history.
  item.id, item.redo = doc:get_change_id(), doc.redo_stack
  local stack = doc.undo_stack
  item.boundary, item.force_group = stack.idx, stack.force_group
  -- At the undo limit the next edit evicts an older group and changes
  -- links between selections. Keep that history intact until success.
  if (stack.count or 0) >= math.max(1, config.max_undos) then
    local copy = common.merge(stack)
    for i, record in pairs(stack) do
      if type(record) == "table" and record.type == "selection" then
        copy[i] = common.merge(record)
      end
    end
    item.undo, doc.undo_stack = stack, copy
  end
  journal[#journal + 1] = item
  -- Use the same edit boundary as Doc:replace, even with timed merging
  -- disabled. Always leave the editor's enclosing edit state intact.
  local depth, start = doc.edit_depth, doc.edit_start
  doc.edit_depth = depth + 1
  doc.undo_stack.force_group = true
  local ok, err = pcall(edit_document, doc, file, replacement)
  doc.edit_depth, doc.edit_start = depth, start
  if not ok then error(err, 0) end
  doc.undo_stack.force_group = true
end

---Restore a changed buffer to its recorded pre-rename state.
---@param item table
local function restore_document(item)
  local doc = item.doc
  while doc:get_change_id() ~= item.id do
    local before = doc.undo_stack.idx
    check(before > item.boundary, "Undo history unavailable")
    doc:undo()
    check(doc.undo_stack.idx < before, "Undo failed")
  end
  doc.redo_stack = item.redo
  if item.undo then doc.undo_stack = item.undo end
  doc.undo_stack.force_group = item.force_group
end

---A failed write can leave a prefix of the new bytes followed by the
---original tail. Never replace an unrelated edit made by another writer.
---@param current string
---@param original string
---@param updated string
local function partial_write(current, original, updated)
  if #current < #original or #current > math.max(#original, #updated) then
    return false
  end
  if #current > #original then return current == updated:sub(1, #current) end
  local last = #current
  while last > 0 and current:byte(last) == original:byte(last) do
    last = last - 1
  end
  return current:sub(1, last) == updated:sub(1, last)
end

---Restore the saved bytes only if the current file still belongs to this
---operation.
---@param item table
---@param original string
---@param replacement string
local function restore_disk(item, original, replacement)
  local file = item.file
  local info = system.get_file_info(file.path)
  check(info and info.type == "file" and not info.symlink, stale)
  with_file(file.path, "r+b", function(f)
    local current = check(f:read("*a"))
    check(#current == info.size, stale)
    if current == original then return end
    if item.writing then
      check(partial_write(current, original, item.writing), stale)
    else
      check(current == convert_edit(original, file, replacement), stale)
    end
    write(f, original, current)
  end)
  -- The content is unchanged, but the write can give it a new timestamp.
  file.stamp = Project.stamp(check(system.get_file_info(file.path)))
end

---Keep recovery files outside the project and out of the editor's normal
---cleanup of temporary files directly under USERDIR.
---@param original string
local function save_original(original)
  local dir = Storage.directory()
  local info = system.get_file_info(dir)
  if not info then
    check(common.mkdirp(dir))
  else
    check(info.type == "dir" and not info.symlink, "Invalid storage directory")
  end
  local path = core.temp_filename(".original", dir)
  check(not system.get_file_info(path), "Recovery path already exists")
  with_file(path, "wb", function(f)
    check(f:write(original))
    check(f:flush())
  end)
  return path
end

---Choose the appropriate restoration path for one journal entry.
---@param item table
---@param backup file*
---@param replacement string
local function restore(item, backup, replacement)
  if item.doc then return restore_document(item) end
  local original = original_bytes(backup, item)
  local ok, err = pcall(restore_disk, item, original, replacement)
  if ok then return end

  -- A locked, missing or externally modified file may need manual recovery.
  local kept, result = pcall(save_original, original)
  local recovery = kept and "Original saved in " .. result
    or "Could not save original. " .. tostring(result)
  error(tostring(err) .. " · " .. recovery, 0)
end

---Undo committed changes in reverse order and report restoration failures.
---@param journal table
---@param replacement string
---@param message string
local function rollback(journal, replacement, message)
  local failures = {}
  for i = #journal, 1, -1 do
    local item = journal[i]
    local ok, err = pcall(restore, item, journal.backup, replacement)
    if not ok then
      failures[#failures + 1] = tostring(item.file.path)
        .. " · "
        .. tostring(err)
    end
  end
  if #failures > 0 then
    return "Rename rollback incomplete. "
      .. message
      .. "\n"
      .. table.concat(failures, "\n")
  end
  return "Rename rolled back. " .. message
end

---Validate the selected changes before applying them and roll back on failure.
---@param workspace slp.workspace
---@param result table
---@param list table
function Rename.apply(workspace, result, list)
  if workspace.roots ~= result.roots then
    return nil, "The project index changed. Preview again."
  end
  local buffers, files = {}, {}
  for i, entry in list:each_file() do
    local file = result.by_path[entry.path]
    local doc = References.document(file.path)
    if file.doc and doc ~= file.doc then
      return nil, stale .. " · " .. tostring(file.path)
    end
    local group = doc and buffers or files
    group[#group + 1] = { index = i, file = file, doc = doc }
  end
  if #buffers + #files == 0 then return nil, "Select at least one reference" end

  local replacement, journal = result.replacement, {}
  local active
  ---Apply a phase of the rename and track the active file for rollback.
  ---@param items table
  ---@param action function
  ---@param commit? boolean
  local function process(items, action, commit)
    for _, item in ipairs(items) do
      active = item.file.path
      check(References.document(active) == item.doc, stale)
      action(item, replacement, journal, commit)
    end
    active = nil
  end
  local ok, err = pcall(function()
    process(buffers, document)
    if #files > 0 then
      -- Finish all backups before touching any source. A single temporary
      -- stream bounds memory and open handles independently of file count.
      journal.backup = check(io.tmpfile())
      process(files, disk)
      check(journal.backup:flush())
      process(files, disk, true)
    end
    process(buffers, document, true)
  end)
  if not ok then
    err = tostring(err)
    if active and not err:find(tostring(active), 1, true) then
      err = err .. " · " .. tostring(active)
    end
    if #journal > 0 then err = rollback(journal, replacement, err) end
  end
  if journal.backup then journal.backup:close() end
  -- Reindex only the final disk state, including changed timestamps after
  -- rollback. Preview rows must retain their original positions for retry.
  for _, item in ipairs(journal) do
    if not item.doc then workspace:saved(item.file.path, item.file.host) end
  end
  if not ok then return nil, err end
  for _, item in ipairs(journal) do
    list:apply_replacement(item.index)
  end
  return #journal
end

return Rename
