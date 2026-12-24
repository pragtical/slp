---Supplement the NASM inventory with vendor and historical instructions
---from iced. Read the tables as data, never load the upstream Lua module.

local skip = {
  invalid = true, -- decoder error
  zero_bytes = true, -- zero-length encoder directive
  reservednop = true, -- decoder category, NASM calls it hint_nop
  undoc = true, -- placeholder for an unidentified Cyrix encoding
}

local providers = {
  KNC = "Intel Xeon Phi (Knights Corner)",
  FPU287 = "Intel 80287",
  FPU287XL_ONLY = "Intel 80287XL",
  FPU387SL_ONLY = "Intel 80387SL",
  CYRIX_FPU = "Cyrix x87",
  CL1INVMB = "Intel SCC",
  TDX = "Intel TDX",
  SEV_SNP = "AMD SEV-SNP",
  UDBG = "Undocumented",
}

local samples = {
  r32 = "eax",
  r64 = "rax",
  imm8 = "0",
  ["st(i)"] = "st1",
  m = "[rax]",
  m8 = "[rax]",
  mt = "[rax]",
  mvt = "[rax+zmm2*4]",
  rel8 = "target",
  rel32 = "target",
}

---Choose concrete example operands for an instruction form.
---@param name string
---@param operands string
local function example(name, operands)
  -- MVEX operand wrappers describe conversions, not source punctuation.
  local text =
    operands:lower():gsub("[usdi][if]%d+%((.-)%)", "%1"):gsub("/m%w+", "")
  local args = {}
  for arg in text:gmatch("[^,]+") do
    local base, mask = arg:match("^%s*(%S+)%s*(.*)$")
    local value = samples[base] or base
    if base == "r32" and #args > 0 then value = "ecx" end
    if base == "r64" and #args > 0 then value = "rcx" end
    args[#args + 1] = value .. mask
  end
  return name .. (#args > 0 and " " .. table.concat(args, ", ") or "")
end

---@param gen table
---@param root string
---@param records table
---@param inventory table
return function(gen, root, records, inventory)
  local names = gen.read(root .. "/src/rust/iced-x86-lua/lua/Mnemonic.lua")
  local missing = {}
  for key in names:gmatch("([%w_]+)%s*=%s*%d+") do
    local name = key:lower()
    if not skip[name] then
      inventory[name] = true
      if not records[name] then missing[name] = true end
    end
  end
  assert(next(missing), "Empty iced supplement")
  local forms =
    gen.read(root .. "/src/csharp/Intel/Generator/Tables/InstructionDefs.txt")
  for line in forms:gmatch("[^\r\n]+") do
    local op, args, feature =
      line:match("^INSTRUCTION: [^|]+ | ([%w_]+) *(.-) | (%S+)")
    local name = op and op:lower()
    if missing[name] then
      local item = records[name]
      local provider = providers[feature] or feature
      if not item then
        item = {
          group = feature == "KNC" and "phi" or "extensions",
          provider = "iced · " .. provider,
          args = args:lower(),
          example = example(name, args),
          forms = {},
        }
        records[name] = item
      elseif item.args ~= args:lower() then
        item.forms[args:lower() .. " · " .. provider] = true
      end
    end
  end
  for name in pairs(missing) do
    assert(records[name], "Missing iced form for " .. name)
  end
  return "\nAdditional instruction forms adapted from iced.\nhttps://github.com/icedland/iced\n\n"
    .. gen.read(root .. "/LICENSE.txt")
end
