---NASM expands its macros to insns.xda and its condition codes to
---insnsn.c. Cross-check the two outputs instead of counting source lines.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"

---Split the operand or flag list into individual spellings.
---@param words string
local function list(words)
  local result = {}
  for key in words:gmatch("%S+") do
    result[key] = true
  end
  return result
end

local conditions = {
  a = "above",
  ae = "above or equal",
  b = "below",
  be = "below or equal",
  c = "carry",
  nc = "no carry",
  e = "equal",
  ne = "not equal",
  g = "greater",
  ge = "greater or equal",
  l = "less",
  le = "less or equal",
  na = "not above",
  nae = "not above or equal",
  nb = "not below",
  nbe = "not below or equal",
  ng = "not greater",
  nge = "not greater or equal",
  nl = "not less",
  nle = "not less or equal",
  no = "no overflow",
  np = "odd parity",
  ns = "nonnegative",
  nz = "nonzero",
  o = "overflow",
  p = "even parity",
  pe = "even parity",
  po = "odd parity",
  s = "negative",
  z = "zero",
  f = "false",
  t = "true",
  [""] = "unconditional",
}
local actions = {
  Jcc = "Jump to the target",
  CMOVcc = "Copy the source into the destination",
  CFCMOVcc = "Conditionally move with fault suppression",
  SETcc = "Store 1 if true or 0 otherwise",
  SETccZU = "Store the Boolean result and clear the upper bits",
  CCMPscc = "Compare operands or select the default flag values",
  CTESTscc = "Test bits or select the default flag values",
  CMPccXADD = "Compare, then conditionally add to memory as one atomic operation",
}

---Expand a template into the instruction forms enabled by the inventory.
---@param template string
---@param inventory table
---@param docs table
local function expand(template, inventory, docs)
  if not actions[template] then return { template:lower() } end
  local forms = {}
  for suffix, condition in pairs(conditions) do
    local name = template:gsub("s?cc", suffix):lower()
    if inventory[name] then
      forms[#forms + 1] = name
      docs[name] = actions[template] .. ". Condition: " .. condition
    end
  end
  assert(#forms > 0, template)
  return forms
end

-- Only expose architecture and usage flags, never internal encoding flags.
local internal = list([[
  FUTURE NEVER ANYSIZE BESTDIS BND DFV EVEX FL HLE JCC_HINT JMP_RELAX LATEVEX LOCK LOCK1 MIB
  ND NF NF_R NOAPX NOHLE NOP NOREX NWSIZE OPT OSIZE PROT SB SD SDWORD SIB SO SQ
  SW SX SY SZ ZU
]])

---Translate encoding flags into processor and extension requirements.
---@param flags string
local function requirements(flags)
  local tags = {}
  for flag in flags:gmatch("[^,]+") do
    if
      not internal[flag]
      and not flag:match("^AR%d")
      and not flag:match("^SM%d")
    then
      tags[#tags + 1] = flag
    end
  end
  table.sort(tags)
  return table.concat(tags, " + ")
end

local kind = {
  xmmreg = "xmm",
  ymmreg = "ymm",
  zmmreg = "zmm",
  mmxreg = "mm",
  mmxrm = "mm/m64",
  mmxrm64 = "mm/m64",
  kreg = "k",
  tmmreg = "tmm",
  bndreg = "bnd",
  fpureg = "st(i)",
  fpu0 = "st0",
  imm_known8 = "imm8",
  sbyteword16 = "imm8",
  sbytedword32 = "imm8",
  sbytedword64 = "imm8",
  sdword64 = "imm32",
  udword64 = "imm32",
  reg32na = "r32",
  rm_sel = "r/m16",
  mem_offs = "moffs",
  unity = "1",
  spec4 = "{dfv}",
  reg_creg = "cr",
  reg_dreg = "dr",
  reg_treg = "tr",
  reg_sreg = "sreg",
}
local basic = {
  r8 = "al cl dl",
  r16 = "ax cx dx",
  r32 = "eax ecx edx",
  r64 = "rax rcx rdx",
  k = "k1 k2 k3",
  tmm = "tmm0 tmm1 tmm2",
  bnd = "bnd0 bnd1",
  mm = "mm0 mm1 mm2",
  xmm = "xmm0 xmm1 xmm2 xmm3",
  ymm = "ymm0 ymm1 ymm2 ymm3",
  zmm = "zmm0 zmm1 zmm2 zmm3",
  ["st(i)"] = "st1",
  cr = "cr0",
  dr = "dr0",
  tr = "tr3",
  sreg = "ds",
  moffs = "[0x1000]",
}
local sizes = {
  ["8"] = "byte",
  ["16"] = "word",
  ["32"] = "dword",
  ["64"] = "qword",
  ["80"] = "tword",
  ["128"] = "oword",
  ["256"] = "yword",
  ["512"] = "zword",
}

---Choose an example operand for the given encoding and machine mode.
---@param spec string
---@param index integer
---@param mode string|integer
local function operand(spec, index, mode)
  local base = spec:match("^[^|*?]+")
  local typ = kind[base]
    or base
      :gsub("^reg_", "")
      :gsub("^reg", "r")
      :gsub("^rm", "r/m")
      :gsub("^mem", "m")
      :gsub("^(%a[m]m)rm", "%1/m")
      :gsub("^kreg%d+$", "k")
      :gsub("^krm", "k/m")
  local reg = typ:gsub("^r/m", "r"):match("^([^/]+)") or typ
  local ex = basic[reg]
  if ex then
    local values = {}
    for v in ex:gmatch("%S+") do
      values[#values + 1] = v
    end
    ex = values[index] or values[1]
  elseif reg:match("^imm") then
    ex = "1"
  elseif reg:match("^m%d*$") then
    local size = sizes[reg:sub(2)]
    ex = (size and size .. " " or "") .. (mode == 64 and "[rax]" or "[eax]")
  elseif reg:match("^[xyz]mem") then
    ex = "[rax+" .. reg:sub(1, 1) .. "mm3*4]"
  else
    ex = reg
  end
  if spec:find("|mask", 1, true) then typ = typ .. "{k}" end
  if spec:find("|z", 1, true) then typ = typ .. "{z}" end
  local width = spec:match("|b(%d+)")
  if width then typ = typ .. "/m" .. width .. "bcst" end
  if spec:find("|sae", 1, true) then typ = typ .. "{sae}" end
  if spec:find("|er", 1, true) then typ = typ .. "{er}" end
  return typ, ex
end

---Render the assembly syntax for one instruction form.
---@param name string
---@param operands string
---@param flags string
local function syntax(name, operands, flags)
  local types, values = {}, {}
  local mode = flags:find("NOLONG") and 32 or 64
  if name == "incbin" then
    return '"filename" [, offset [, length]]', '"sprite.bin"'
  end
  if name:match("^[ls][ig]dt$") then return "m", "[rax]" end
  if operands == "ignore" then return "data", "1" end
  if operands == "void" then return "", "" end
  for op in operands:gmatch("[^,:]+") do
    local ty, sample = operand(op, #types + 1, mode)
    types[#types + 1], values[#values + 1] = ty, sample
  end
  local sep = operands:find(":") and ":" or ", "
  local args = table.concat(types, sep):gsub("^{dfv}, ", "{dfv=flags} ")
  local example = table.concat(values, sep):gsub("^{dfv}, ", "{dfv=} ")
  if name:find("^j") or name:find("^loop") then
    if args:match("^imm%d*$") then
      example = "target"
      if operands:find("|short", 1, true) then
        args = "short label"
      elseif operands:find("|near", 1, true) then
        args = "near label"
      elseif operands:find("|far", 1, true) then
        args = "far label"
      else
        args = "label"
      end
    end
  end
  return args, example
end

---Group a mnemonic by instruction family and encoding flags.
---@param name string
---@param flags string
local function family(name, flags)
  if flags:find("PSEUDO") then return "directives" end
  if flags:find("AMX") then return "tiles" end
  if flags:find("FPU") or name:find("^f") then return "x87" end
  if flags:find("APX") and not flags:find("NOAPX") then return "apx" end
  if name:find("^hint_nop") then return "hints" end
  if name:find("^j") or name:find("^cmov") or name:find("^set") then
    return "conditions"
  end
  if name:find("^vcmp") or name:find("^vpcmp") then return "comparisons" end
  if name:find("^k") then return "masks" end
  if flags:find("AVX10") then return "avx10" end
  if flags:find("AVX512") then return "avx512" end
  if flags:find("AVX") or flags:find("FMA") then return "avx" end
  if flags:find("SSE") or flags:find("MMX") or flags:find("3DNOW") then
    return "simd"
  end
  if flags:find("PRIV") or flags:find("VMX") then return "system" end
  return "general"
end

---Combine instruction templates, inventory and documentation by mnemonic.
---@param gen table
---@param root string
---@param inventory table
---@param docs table
local function collect(gen, root, inventory, docs)
  local records = {}
  for line in gen.read(root .. "/x86/insns.xda"):gmatch("[^\r\n]+") do
    if not line:match("^%s*;") and line:find("%S") then
      local template, ops, flags =
        line:match("^%s*(%S+)%s+(%S+)%s+.-%s+(%S+)%s*$")
      assert(flags, line)
      for _, name in ipairs(expand(template, inventory, docs)) do
        assert(inventory[name], name)
        local args, sample = syntax(name, ops, flags)
        local provider = requirements(flags)
        local form = (args ~= "" and args or "no operands")
          .. (provider ~= "" and " · " .. provider or "")
        local rank = (
          (name == "push" or name == "pop") and ops == "reg64" and -2 or 0
        )
          + (ops == "void" and -2 or 0)
          + (name == "equ" and ops ~= "imm" and 10 or 0)
          + (name == "arpl" and ops:find("32") and 10 or 0)
          + (flags:find("FUTURE") and 100 or 0)
          + (flags:find("NOLONG") and 20 or 0)
          + (name == "lea" and ops:find("mem") and -10 or 0)
          + (ops:find("mem") and 7 or 0)
          + (ops:find("imm") and 3 or 0)
          + (ops:find("32") and 0 or 1)
        local item = records[name] or { forms = {} }
        if not item.rank or rank < item.rank then
          item.rank, item.group, item.provider =
            rank,
            family(name, flags),
            "NASM" .. (provider ~= "" and " · " .. provider or "")
          item.args, item.example =
            args, name .. (sample == "" and "" or " " .. sample)
          item.first = form
        end
        item.forms[form] = true
        records[name] = item
      end
    end
  end
  return records
end
local comparison = {
  eq = "equal",
  neq = "not equal",
  ne = "not equal",
  gt = "greater",
  ge = "greater or equal",
  lt = "less",
  le = "less or equal",
  ngt = "not greater",
  nge = "not greater or equal",
  nlt = "not less",
  nle = "not less or equal",
  ord = "ordered",
  unord = "unordered",
  ["true"] = "always true",
  ["false"] = "always false",
}
local widths = {
  ps = "packed singles",
  pd = "packed doubles",
  ss = "scalar singles",
  sd = "scalar doubles",
  ph = "packed half precision",
  sh = "scalar half precision",
  bf16 = "packed bfloat16",
  b = "bytes",
  w = "words",
  d = "doublewords",
  q = "quadwords",
}

---Find a description for a mnemonic, including size-specific forms.
---@param name string
---@param docs table
local function description(name, docs)
  local size = name:match("^k%a%a%a([bwdq])$")
  local bits = ({ b = 8, w = 16, d = 32, q = 64 })[size]
  if name:match("^kadd[bwdq]?$") then
    return "Add the two mask values"
      .. (
        bits and " and keep the low " .. bits .. " bits"
        or " without reporting overflow"
      )
  elseif name:match("^kmov[bwdq]?$") then
    return "Transfer "
      .. (bits and bits .. " bits" or "a mask value")
      .. " between a mask register and the other operand"
  end
  local element = name:match("^v?pextr([bwdq])$")
  if element then
    return "Extract one of the packed "
      .. widths[element]
      .. " using the lane index in the immediate"
  end
  element = name:match("^v?pinsr([dq])$")
  if element then
    return "Replace one of the packed "
      .. widths[element]
      .. " at the lane selected by the immediate"
  end
  if docs[name] then return docs[name] end
  local amount = name:match("^res([bwdqtoyz])$")
    or name:match("^d([bwdqtoyz])$")
  if amount then
    local bits = ({
      b = 8,
      w = 16,
      d = 32,
      q = 64,
      t = 80,
      o = 128,
      y = 256,
      z = 512,
    })[amount]
    return (
      name:sub(1, 1) == "d" and "Emit initialized "
      or "Reserve space for uninitialized "
    )
      .. bits
      .. "-bit elements"
  end
  local base = name:match("^(.*)64$")
  if base and docs[base] then
    return docs[base] .. " using the 64-bit format"
  end
  if name:match("^fcmov") then
    local suffix = name:sub(6)
    return "Copy an x87 register to ST0 if "
      .. (conditions[suffix] or (suffix == "u" and "unordered" or "ordered"))
  end
  if name:match("^aes.*kl$") then
    return (name:find("enc") and "Encrypt " or "Decrypt ")
      .. (name:find("wide") and "eight blocks" or "one block")
      .. " with a "
      .. name:match("%d+")
      .. "-bit AES Key Locker handle"
  end
  if name:match("^v?pclmul[lh]q[lh]qdq$") then
    return "Carry-less multiply of the "
      .. (name:sub(-4, -4) == "h" and "high" or "low")
      .. " and "
      .. (name:sub(-6, -6) == "h" and "high" or "low")
      .. " 64-bit halves"
  end
  if name:match("^t2rpntlvwz") then
    return "Load tile rows with word interleaving, selecting part "
      .. name:match("wz(%d)")
  end
  if name:match("^xcrypt") then
    return "Process data with the VIA cipher engine in "
      .. name:sub(7):upper()
      .. " mode"
  end
  if name:match("^vu?comx") then
    return "Compare "
      .. widths[name:sub(-2)]
      .. " and update flags with extended exception control"
  end
  if name:match("^vminmax") then
    return "Select minima or maxima of "
      .. widths[name:sub(8)]
      .. " according to the immediate control bits"
  end
  local input, output = name:match("^vcvt[t2]?(%w-)2(%w+)s$")
  if input and widths[input] then
    local dest = ({
      ib = "signed bytes",
      iub = "unsigned bytes",
      dq = "signed doublewords",
      udq = "unsigned doublewords",
      qq = "signed quadwords",
      uqq = "unsigned quadwords",
      si = "a signed integer",
      usi = "an unsigned integer",
    })[output]
    if dest then
      return "Convert "
        .. widths[input]
        .. " to "
        .. dest
        .. " with saturation"
        .. (name:match("^vcvtt") and " and truncation" or "")
    end
  end
  local fp8, saturate = name:match("^vcvt.*ph2([bh]f8)(s?)$")
  if fp8 then
    return "Convert packed half-precision values to "
      .. fp8:upper()
      .. (name:find("bias") and " with a rounding bias" or "")
      .. (saturate == "s" and " and saturation" or "")
  end
  if name:match("^hint_nop") then
    return "Reserved hint encoding. Acts as a no-op on processors supporting multibyte NOP"
  end
  local predicate, mod, ty = name:match("^v?cmp(%a-)(_?%a?%a?)([ps][ds])$")
  if predicate then
    if mod:sub(1, 1) ~= "_" then
      predicate, mod = predicate .. mod, ""
    end
    if comparison[predicate] then
      local suffix = mod == "" and ""
        or (mod:sub(2, 2) == "u" and ", unordered" or ", ordered")
          .. (mod:sub(3) == "s" and ", signaling" or ", quiet")
      return "Compare "
        .. widths[ty]
        .. " for "
        .. comparison[predicate]
        .. suffix
    end
  end
  local test, sign, width = name:match("^vpcmp(%a-)(u?)([bwdq])$")
  if comparison[test] then
    return "Compare "
      .. (sign == "u" and "unsigned " or "signed ")
      .. widths[width]
      .. " for "
      .. comparison[test]
  end
  local stem, size = name:match("^(.-)([bwdq])$")
  if stem and docs[stem] then
    return docs[stem] .. " (" .. widths[size] .. ")"
  end
  local main, order, fmt = name:match("^(vf%a+)(%d%d%d)(%a+)$")
  if main and widths[fmt] then
    local result = docs[main .. "132" .. fmt] or docs[main .. "132ps"]
    if result then
      return result:gsub("132", order):gsub(
        "Packed Single%-Precision Floating%-Point Values",
        widths[fmt]
      )
    end
  end
  local regular = name:gsub("bf16$", "ps")
  if docs[regular] then
    return docs[regular]:gsub("[Ss]ingle%-[Pp]recision", "bfloat16")
  end
  local mask = name
    :gsub("^k?shl", "kshiftl")
    :gsub("^k?shr", "kshiftr")
    :gsub("^shift", "kshift")
    :gsub("^ortest", "kortest")
  if mask:match("^k") and (docs[mask] or docs[mask .. "w"]) then
    return docs[mask] or docs[mask .. "w"]:gsub("16%-[Bb]it", "mask")
  end
end

---Read the maintained instruction summaries.
---@param gen table
---@param path string
local function summaries(gen, path)
  local docs = {}
  for _, file in ipairs { "x86", "x86_64" } do
    local xml = gen.read(path .. "/opcodes/" .. file .. ".xml")
    for name, text in
      xml:gmatch('<Instruction name="([^"]+)" summary="([^"]+)"')
    do
      docs[name:lower()] =
        text:gsub("&amp;", "&"):gsub("&lt;", "<"):gsub("&gt;", ">")
    end
  end
  local overrides = {}
  for name, text in
    gen.read(dir .. "assembly_x86.txt"):gmatch("([%w_]+) ([^\r\n]+)")
  do
    assert(not overrides[name], "Duplicate x86 summary for " .. name)
    overrides[name] = true
    docs[name] = text
  end
  return docs
end

---Add a supplemental instruction with its provider and usage example.
---@param records table
---@param name string
---@param group string
---@param args string
---@param example string
---@param provider string
local function extra(records, name, group, args, example, provider)
  records[name] = {
    group = group,
    args = args,
    example = example,
    provider = provider,
    forms = {},
  }
end

---@param gen table
---@param nasm string
---@param opcodes string
---@param iced string
return function(gen, nasm, opcodes, iced)
  local inventory = {}
  for name in gen.read(nasm .. "/x86/insnsn.c"):gmatch('"([%w_]+)"') do
    inventory[name] = true
  end
  local docs = summaries(gen, opcodes)
  local records = collect(gen, nasm, inventory, docs)
  extra(records, "rdpru", "amd", "", "rdpru", "AMD · RDPRU")
  extra(records, "mcommit", "amd", "", "mcommit", "AMD · MCOMMIT")
  extra(
    records,
    "pmulhrw",
    "amd",
    "mm, mm/m64",
    "pmulhrw mm0, mm1",
    "AMD · 3DNow!"
  )
  for _, suffix in ipairs { "ps", "pd" } do
    local name = "vpermil2" .. suffix
    extra(
      records,
      name,
      "amd",
      "xmm, xmm, xmm/m128, xmm, imm8",
      name .. " xmm0, xmm1, xmm2, xmm3, 0",
      "AMD · XOP"
    )
  end
  for _, name in ipairs {
    "lock",
    "rep",
    "repe",
    "repne",
    "repnz",
    "repz",
    "wait",
  } do
    local sample = name == "lock" and "add [rax], ecx"
      or name == "rep" and "movsb"
      or "cmpsb"
    extra(
      records,
      name,
      "prefixes",
      name == "wait" and "" or "instruction",
      name == "wait" and name or name .. " " .. sample,
      "x86"
    )
  end
  -- GNU as accepts explicit string operands in Intel syntax. NASM uses
  -- size-suffixed mnemonics with implicit source and destination registers.
  for name, args in pairs {
    cmps = "byte ptr [rsi], byte ptr [rdi]",
    ins = "byte ptr [rdi], dx",
    lods = "byte ptr [rsi]",
    movs = "byte ptr [rdi], byte ptr [rsi]",
    outs = "dx, byte ptr [rsi]",
    scas = "byte ptr [rdi]",
    stos = "byte ptr [rdi]",
  } do
    extra(
      records,
      name,
      "strings",
      args,
      name .. " " .. args,
      "GNU as · Intel syntax"
    )
  end
  local supplement =
    dofile(dir .. "assembly_iced.lua")(gen, iced, records, inventory)
  local overrides = {}
  for line in gen.read(dir .. "assembly_examples.txt"):gmatch("[^\r\n]+") do
    local name = line:match("^(%w[%w_]*)")
    assert(records[name], name)
    overrides[name] = line:match("^[%w_]+=(.*)") or line
  end
  for name, item in pairs(records) do
    local doc = description(name, docs)
    assert(doc, "Missing x86 description for " .. name)
    item.doc = doc:gsub("%.$", "") .. "."
    item.example = overrides[name] or item.example
    local forms = {}
    for _, form in ipairs(gen.keys(item.forms)) do
      if form ~= item.first then forms[#forms + 1] = "`" .. form .. "`" end
    end
    if #forms > 0 then
      item.doc = item.doc
        .. "\n\nOther operand forms\n\n- "
        .. table.concat(forms, "\n- ")
    end
  end
  local license = "Instruction forms and flags adapted from NASM. Copyright 1996-2026 The NASM Authors.\nhttps://github.com/netwide-assembler/nasm\n\n"
    .. gen.read(nasm .. "/LICENSE")
    .. "\nSummaries adapted from the Opcodes Database.\nhttps://github.com/Maratyszcza/Opcodes\n\n"
    .. gen.read(opcodes .. "/LICENSE")
  return records, inventory, license .. supplement
end
