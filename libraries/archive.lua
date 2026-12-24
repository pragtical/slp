---Read individual members of a local ZIP source archive. No extraction to
---disk. This reader accepts single-volume ZIP32 with stored or raw DEFLATE
---members (PKWARE APPNOTE 4.3 and RFC 1951).

local bit = require "bit"

local Archive = {}
local max_size = 2 * 1024 * 1024

---Decode a little-endian 16-bit field at the given byte offset.
---@param data string
---@param i integer
local function short(data, i)
  local a, b = data:byte(i, i + 1)
  return a + b * 256
end

---Decode a little-endian 32-bit field from two adjacent words.
---@param data string
---@param i integer
local function long(data, i) return short(data, i) + short(data, i + 2) * 65536 end

---Malformed or concurrently replaced archives simply supply no source.
---@param path string
---@param fn function
---@param ... unknown
local function access(path, fn, ...)
  local file = io.open(path, "rb")
  if not file then return end
  local ok, value = pcall(fn, file, ...)
  file:close()
  if ok then return value end
end

---Walk the central directory and retain only entries accepted by the caller.
---@param file file*
---@param size integer
---@param checkpoint function
---@param accept function
local function directory(file, size, checkpoint, accept)
  local length = math.min(65557, size)
  file:seek("set", size - length)
  local tail = file:read(length)
  local last = tail:match("^.*()PK\5\6")
  if not last or last + 21 + short(tail, last + 20) ~= length then return end
  if long(tail, last + 4) ~= 0 then return end
  local count = short(tail, last + 10)
  local bytes, start = long(tail, last + 12), long(tail, last + 16)
  if count == 65535 or bytes > 8388608 or start + bytes > size then return end
  file:seek("set", start)
  local data = file:read(bytes)
  local entries, pos = {}, 1
  for i = 1, count do
    if i % 128 == 0 and not checkpoint() then return end
    if data:sub(pos, pos + 3) ~= "PK\1\2" then return end
    local name_length = short(data, pos + 28)
    local name = data:sub(pos + 46, pos + 45 + name_length)
    local method = short(data, pos + 10)
    local packed, raw = long(data, pos + 20), long(data, pos + 24)
    if
      short(data, pos + 8) % 2 == 0
      and (method == 0 or method == 8)
      and raw <= max_size
      and packed <= max_size
      and accept(name)
    then
      entries[name] = {
        name = name,
        offset = long(data, pos + 42),
        size = raw,
        packed = packed,
        method = method,
        crc = long(data, pos + 16),
      }
    end
    pos = pos + 46 + name_length + short(data, pos + 30) + short(data, pos + 32)
  end
  if pos == bytes + 1 then return entries end
end

---List eligible source members while observing the worker's cancellation
---checks.
---@param source table
---@param checkpoint? function
---@param accept function
function Archive.list(source, checkpoint, accept)
  return access(source.path, directory, source.info.size, checkpoint, accept)
end

---Build canonical Huffman codes in symbol order. The tree is represented
---by the code with one leading bit to preserve significant zeroes.
---@param lengths integer[]
local function tree(lengths)
  local count, first, codes = {}, {}, {}
  for _, len in ipairs(lengths) do
    if len > 0 then count[len] = (count[len] or 0) + 1 end
  end
  local next_code = 1
  for i = 1, 15 do
    next_code = next_code * 2
    first[i] = next_code
    next_code = next_code + (count[i] or 0)
    assert(next_code <= 2 ^ (i + 1))
  end
  for i, len in ipairs(lengths) do
    if len > 0 then
      codes[first[len]] = i - 1
      first[len] = first[len] + 1
    end
  end
  return codes
end

local fixed, distances
local order =
  { 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15 }

---Read the literal and distance code trees for a compressed block.
---@param bits function
---@param decode function
---@param kind integer
local function trees(bits, decode, kind)
  if kind == 1 then
    if not fixed then
      local lengths, offsets = {}, {}
      for i = 0, 287 do
        lengths[i + 1] = i < 144 and 8 or i < 256 and 9 or i < 280 and 7 or 8
      end
      for i = 1, 32 do
        offsets[i] = 5
      end
      fixed, distances = tree(lengths), tree(offsets)
    end
    return fixed, distances
  end
  assert(kind == 2)
  local literals, offsets, codes = bits(5) + 257, bits(5) + 1, bits(4) + 4
  local meta, lengths = {}, {}
  for i = 1, 19 do
    meta[order[i] + 1] = i <= codes and bits(3) or 0
  end
  local alphabet = tree(meta)
  while #lengths < literals + offsets do
    local value, count = decode(alphabet), 1
    if value == 16 then
      value, count = assert(lengths[#lengths]), bits(2) + 3
    elseif value == 17 then
      value, count = 0, bits(3) + 3
    elseif value == 18 then
      value, count = 0, bits(7) + 11
    end
    for _ = 1, count do
      lengths[#lengths + 1] = value
    end
  end
  assert(#lengths == literals + offsets and lengths[257] > 0)
  local back = {}
  for i = 1, offsets do
    back[i], lengths[literals + i] = lengths[literals + i], nil
  end
  return tree(lengths), tree(back)
end

---Inflate a member within its declared output size.
---@param data string
---@param size integer
---@param checkpoint function
local function inflate(data, size, checkpoint)
  local pos, buffer, available = 1, 0, 0
  ---Consume the requested number of bits from the compressed stream.
  ---@param count integer
  local function bits(count)
    while available < count do
      buffer = buffer + data:byte(pos) * 2 ^ available
      pos, available = pos + 1, available + 8
    end
    local value = buffer % 2 ^ count
    buffer, available = (buffer - value) / 2 ^ count, available - count
    return value
  end
  ---Read a symbol using the supplied decoding tree.
  ---@param alphabet table
  local function decode(alphabet)
    local code = 1
    for _ = 1, 15 do
      code = code * 2 + bits(1)
      if alphabet[code] then return alphabet[code] end
    end
    error("Invalid source archive code")
  end
  ---Expand a length or distance code with its extra bits.
  ---@param code integer
  ---@param group integer
  local function expand(code, group)
    if code < group * 2 then return code end
    local extra = math.floor(code / group) - 1
    return (group + code % group) * 2 ^ extra + bits(extra)
  end
  local window, output, n = {}, {}, 0
  ---Write one byte within the declared output limit.
  ---@param byte string
  local function put(byte)
    assert(n < size)
    window[n % 32768 + 1] = byte
    n = n + 1
    if n % 32768 == 0 then
      assert(checkpoint())
      output[#output + 1] = table.concat(window)
    end
  end
  local final, blocks = false, 0
  repeat
    blocks = blocks + 1
    assert(blocks <= 4096)
    final = bits(1) == 1
    local kind = bits(2)
    if kind == 0 then
      available, buffer = 0, 0
      local count = bits(16)
      assert(count + bits(16) == 65535)
      for _ = 1, count do
        put(string.char(bits(8)))
      end
    else
      local alphabet, back = trees(bits, decode, kind)
      while true do
        local code = decode(alphabet)
        if code == 256 then break end
        if code < 256 then
          put(string.char(code))
        else
          assert(code <= 285)
          local length = code == 285 and 258 or expand(code - 257, 4) + 3
          local offset = expand(decode(back), 2) + 1
          assert(offset <= 32768 and offset <= n)
          for _ = 1, length do
            put(window[(n - offset) % 32768 + 1])
          end
        end
      end
    end
  until final
  assert(n == size)
  output[#output + 1] = table.concat(window, "", 1, n % 32768)
  return table.concat(output)
end

local crc_table = {}
for i = 0, 255 do
  local value = i
  for _ = 1, 8 do
    local mask = bit.band(value, 1) == 1 and 0xedb88320 or 0
    value = bit.bxor(bit.rshift(value, 1), mask)
  end
  crc_table[i] = value
end

---Compute the ZIP checksum for the decoded member.
---@param data string
local function checksum(data)
  local crc = -1
  for i = 1, #data do
    local index = bit.band(bit.bxor(crc, data:byte(i)), 255)
    crc = bit.bxor(bit.rshift(crc, 8), crc_table[index])
  end
  return bit.bnot(crc) % 4294967296
end

---Read the local member data and verify its size and checksum.
---@param file file*
---@param entry table
---@param checkpoint? function
local function extract(file, entry, checkpoint)
  file:seek("set", entry.offset)
  local header = file:read(30)
  if header:sub(1, 4) ~= "PK\3\4" or short(header, 9) ~= entry.method then
    return
  end
  if file:read(short(header, 27)) ~= entry.name then return end
  file:seek("cur", short(header, 29))
  local data = file:read(entry.packed)
  if #data ~= entry.packed then return end
  if entry.method == 8 then data = inflate(data, entry.size, checkpoint) end
  if #data == entry.size and checksum(data) == entry.crc then return data end
end

---Open the containing archive and read the selected source entry.
---@param entry table
---@param checkpoint? function
function Archive.read(entry, checkpoint)
  return access(
    entry.path,
    extract,
    entry,
    checkpoint or function() return true end
  )
end

return Archive
