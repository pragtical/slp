---Read the scalar fields from the RISC-V Unified Database instruction schema.
---Do not evaluate the operation snippets or expand YAML tags.

---Extract one required scalar by key, stripping surrounding double quotes.
---@param source string
---@param key string
local function field(source, key)
  return (
    assert(source:match("\n" .. key .. ": ([^\r\n]+)"), key):gsub(
      '^"(.*)"$',
      "%1"
    )
  )
end

-- Upstream marks a number of instructions as having no synopsis. Keep the
-- supplemental descriptions keyed by operation, sharing vector operand forms.
local supplement = {
  vaadd = "Average signed elements using the vector rounding mode",
  vaaddu = "Average unsigned elements using the vector rounding mode",
  vasub = "Subtract signed elements and halve the difference with rounding",
  vasubu = "Subtract unsigned elements and halve the difference with rounding",
  vand = "Compute the bitwise AND of corresponding elements",
  vcompress = "Pack selected elements of vs2 into consecutive low elements of vd",
  vcpop = "Count active set bits in a mask and write the count to an integer register",
  vdiv = "Divide signed elements, truncating toward zero",
  vdivu = "Divide unsigned elements and return integer quotients",
  vfclass = "Classify floating-point elements into IEEE 754 categories",
  vfirst = "Return the first active set bit index, or -1 if no bit is set",
  vfmacc = "Accumulate a fused floating-point product in vd",
  vfmadd = "Multiply vd by the first source and add vs2 with a single rounding",
  vfmax = "Choose the larger floating-point value in each lane",
  vfmin = "Choose the smaller floating-point value in each lane",
  vfmerge = "Select a scalar or vector floating-point element according to v0",
  vfmsac = "Subtract the old destination from a fused floating-point product",
  vfmsub = "Multiply vd by the first source and subtract vs2",
  vfnmacc = "Negate the fused sum of the product and the old destination",
  vfnmadd = "Negate the fused sum of the destination product and vs2",
  vfnmsac = "Subtract the floating-point product from vd with a single rounding",
  vfnmsub = "Subtract the destination product from vs2 with a single rounding",
  vfrdiv = "Divide the scalar floating-point value by each vector element",
  vfrec7 = "Estimate each reciprocal with seven bits of precision",
  vfredmax = "Reduce active floating-point elements to their maximum",
  vfredmin = "Reduce active floating-point elements to their minimum",
  vfredosum = "Accumulate active floating-point elements in element order",
  vfredusum = "Sum active floating-point elements without requiring element order",
  vfrsqrt7 = "Estimate each reciprocal square root with seven bits of precision",
  vfrsub = "Subtract each vector element from the floating-point scalar",
  vfsgnj = "Copy the sign of the second operand onto each magnitude",
  vfsgnjn = "Copy the inverted sign of the second operand onto each magnitude",
  vfsgnjx = "Use the exclusive OR of the two floating-point signs",
  vfslide1down = "Slide down one element and insert a scalar at the upper end",
  vfslide1up = "Slide up one element and insert a scalar at element zero",
  vfsqrt = "Compute the square root of each active floating-point element",
  vfwadd = "Add a narrow floating-point source to a double-width vector",
  vfwmacc = "Accumulate floating-point products in double-width elements",
  vfwmsac = "Subtract the wide accumulator from the floating-point product",
  vfwmul = "Multiply floating-point elements into a double-width result",
  vfwnmacc = "Negate the sum of the floating-point product and the wide accumulator",
  vfwnmsac = "Subtract floating-point products from the wide accumulator",
  vfwredosum = "Sum floating-point elements in order with a double-width accumulator",
  vfwredusum = "Sum floating-point elements in a wide accumulator in unspecified order",
  vfwsub = "Subtract a narrow floating-point source from a double-width vector",
  vid = "Write each active element's zero-based index",
  viota = "Count set mask bits preceding each active element",
  vmacc = "Add the low product bits to each destination element",
  vmadd = "Multiply each destination element by the first source and add vs2",
  vmand = "Intersect two mask registers",
  vmandn = "Keep mask bits set in vs2 and clear in vs1",
  vmax = "Select the greater signed integer in each lane",
  vmaxu = "Select the greater unsigned integer in each lane",
  vmerge = "Select per element between vs2 and the other source using mask v0",
  vmfeq = "Set a mask bit for equal floating-point elements",
  vmfge = "Set a mask bit for elements greater than or equal to the floating-point scalar",
  vmfgt = "Set a mask bit for elements greater than the floating-point scalar",
  vmfle = "Compare floating-point elements for less than or equal and write a mask",
  vmflt = "Compare floating-point elements for less than and write a mask",
  vmfne = "Set a mask bit for unequal floating-point elements",
  vmin = "Select the lesser signed integer in each lane",
  vminu = "Select the lesser unsigned integer in each lane",
  vmnand = "Invert the intersection of two masks",
  vmnor = "Invert the union of two masks",
  vmor = "Combine set bits from two masks",
  vmorn = "Set bits that are set in vs2 or clear in vs1",
  vmsbf = "Set mask bits before the first active set bit",
  vmsif = "Set mask bits through the first active set bit, inclusive",
  vmsof = "Keep only the first active set bit",
  vmul = "Multiply integer elements and keep the low half",
  vmulh = "Return the high half of a signed product",
  vmulhsu = "Return the high half of a signed by unsigned product",
  vmulhu = "Return the high half of an unsigned product",
  vmv = "Copy an integer register into vector element zero",
  vmxnor = "Set mask bits where the source masks agree",
  vmxor = "Set mask bits where the source masks differ",
  vnmsac = "Subtract the integer product from each destination element",
  vnmsub = "Subtract the product of vd and the first source from vs2",
  vredand = "Reduce the active elements with bitwise AND",
  vredmax = "Find the maximum signed element",
  vredmaxu = "Find the maximum unsigned element",
  vredmin = "Find the minimum signed element",
  vredminu = "Find the minimum unsigned element",
  vredor = "Reduce the active elements with bitwise OR",
  vredsum = "Sum the active integers into element zero",
  vredxor = "Reduce the active elements with bitwise exclusive OR",
  vrgatherei16 = "Gather source elements using 16-bit vector indices",
  vssrl = "Shift unsigned elements right with fixed-point rounding",
  vwadd = "Sign-extend and add into double-width elements",
  vwaddu = "Zero-extend and add into double-width elements",
  vwredsum = "Sum sign-extended integers into a double-width accumulator",
  vwredsumu = "Sum zero-extended integers into a double-width accumulator",
  vwsub = "Subtract sign-extended integers into double-width elements",
  vwsubu = "Subtract zero-extended integers into double-width elements",
  pack = "Combine the low halves of two source registers",
  packh = "Combine the low bytes and zero-extend the result",
  packw = "Combine the low halfwords and sign-extend the word",
  fleq = "Quiet floating-point less-than-or-equal comparison",
  fltq = "Quiet floating-point less-than comparison",
  fli = "Load a floating-point constant from the instruction's immediate table",
  fmaxm = "Select the greater value, propagating a canonical NaN for a NaN input",
  fminm = "Select the lesser value, propagating a canonical NaN for a NaN input",
  fround = "Round to an integral floating-point value without setting inexact",
  froundnx = "Round to an integral floating-point value and signal inexact when needed",
  ["fcvt.bf16.s"] = "Convert single precision to bfloat16",
  ["fcvt.s.bf16"] = "Widen bfloat16 to single precision",
  lpad = "Mark an allowed indirect control transfer target with a landing pad label",
  ssamoswap = "Atomically exchange a register with shadow stack memory",
  aes32esi = "Apply the AES encryption substitution step to a selected byte",
  aes32esmi = "Apply the AES middle-round transformation to a selected byte",
  sm3p0 = "Apply the SM3 P0 permutation to a word",
  sm3p1 = "Apply the SM3 P1 permutation to a word",
  sm4ed = "Apply one SM4 round transformation byte",
  sm4ks = "Apply the SM4 key schedule transformation to a selected byte",
}

local summaries = {
  ["fmv.x.w"] = "Copy the low 32 bits of the floating-point source into an integer register, sign-extending on RV64. The bit pattern is preserved.",
  ["vaesz.vs"] = "Apply the initial AES round by XORing each state group with the round-zero key.",
  sd = "Store a doubleword at the base register plus the signed offset. RV32 with Zilsd takes the data from a register pair.",
}

---Find the description for an instruction or derive it from the source record.
---@param name string
---@param source string
local function synopsis(name, source)
  if summaries[name] then return summaries[name] end
  local op, size, suffix = name:match("^amo(%a+)%.([bhwd])(.*)$")
  local action = ({
    max = "the larger signed value",
    min = "the smaller signed value",
    maxu = "the larger unsigned value",
    minu = "the smaller unsigned value",
    swap = "the source register value",
  })[op]
  if action then
    local order = ({
      [".aq"] = " with acquire ordering",
      [".rl"] = " with release ordering",
      [".aqrl"] = " with acquire and release ordering",
    })[suffix] or ""
    local width = ({ b = "byte", h = "halfword", w = "word", d = "doubleword" })[size]
    return "Atomically read the "
      .. width
      .. " at the address in xs1 and store "
      .. action
      .. order
      .. ". The destination receives the original memory value."
  end
  local title = field(source, "long_name")
  if title == "No synopsis available" then
    local stem = name:match("^[^.]+")
    title = supplement[name] or supplement[stem]
    if stem:match("^vmv%dr$") then
      title = "Copy a group of " .. stem:sub(4, 4) .. " whole vector registers"
    elseif stem:match("^vluxseg2ei") then
      title = "Load two-field segments using unordered "
        .. stem:match("ei(%d+)")
        .. "-bit indices"
    elseif stem:match("^sha%d+") then
      title = "Apply the SHA-"
        .. stem:match("%d+")
        .. " "
        .. stem:match("%d+(%a+%d%a*)$")
        .. " transformation"
    end
    return assert(title, "Missing description: " .. name) .. "."
  end
  local body = source:match("\ndescription:[ \t]*[|>%-]*[ \t]*\n(.-)\n[%w_]")
    or source:match("\ndescription: ([^\n]+)")
  body = body
    and body:match("^%s*(.-)%s*$"):gsub("\n\n.*$", ""):gsub("%s+", " ")
  if
    body
    and not body:match("[:;]$")
    and not body:find("No description")
    and not body:find("[#{}|]")
    and not body:find("<%a")
    and not body:find("::")
  then
    if #body > 290 then body = body:match("^(.-%.) ") end
    if body and #body > 16 and #body <= 290 and body ~= title then
      if not body:find("[.!?]$") then body = body .. "." end
      return body
    end
  end
  return title:gsub("%.$", "") .. "."
end

local operands = {
  xd = "a0",
  xs1 = "a1",
  xs2 = "a2",
  fd = "fa0",
  fs1 = "fa1",
  fs2 = "fa2",
  fs3 = "fa3",
  vd = "v8",
  vs1 = "v16",
  vs2 = "v24",
  vs3 = "v8",
  vm = "v0.t",
  ci = "0",
  v0 = "v0",
  x1 = "ra",
  x5 = "t0",
  sp = "sp",
  imm = "1",
  shamt = "2",
  uimm = "4",
  csr = "fcsr",
  vtypei = "e32, m1, ta, ma",
  pred = "rw",
  succ = "rw",
  rm = "rne",
  bs = "0",
  rnum = "1",
  index = "1",
  r1s = "s0",
  r2s = "s1",
  reg_list = "ra, s0",
  stack_adj = "16",
  offset = "8",
  cimm = "1",
  label = "target",
  symbol = "value",
  constant = "1.0",
}

---Substitute representative registers and immediates into an operand list.
---@param name string
---@param args string
local function example(name, args)
  ---Substitute a concrete operand for the assembler example.
  ---@param word string
  local function replace(word)
    if name == "fcvtmod.w.d" and word == "rm" then return "rtz" end
    if word == "imm" and args:find("imm%(") then return "0" end
    if word == "imm" and name:find("^c%.addi[14]") then return "16" end
    if word == "imm" and name:find("^prefetch") then return "0" end
    if word == "index" and name == "cm.jalt" then return "32" end
    if name == "sspush" or name == "sspopchk" then return "ra" end
    return assert(operands[word], name .. " operand " .. word)
  end
  return name .. (args == "" and "" or " " .. args:gsub("[%w_]+", replace))
end

---Add one instruction, rejecting duplicate spellings.
---@param records table
---@param group string
---@param name string
---@param args string
---@param doc string
---@param provider string
local function add(records, group, name, args, doc, provider)
  assert(not records[name], name)
  local usage = example(name, args)
  local syntax =
    args:gsub(", vm$", "[, v0.t]"):gsub("vtypei", "sew, lmul, tail, mask")
  records[name] = {
    args = syntax,
    doc = doc,
    example = usage,
    group = group,
    provider = provider or "RISC-V · " .. group,
  }
end

---Expand the inventory with documented assembler aliases.
---@param records table
local function aliases(records)
  ---Add a pseudoinstruction unless the opcode inventory already defines it.
  ---@param name string
  ---@param args string
  ---@param help string
  local function alias(name, args, help)
    if not records[name] then
      add(
        records,
        "pseudo",
        name,
        args,
        help .. ".",
        "RISC-V · assembler pseudo-instruction"
      )
    end
  end
  alias(
    "nop",
    "",
    "Leave architectural state unchanged apart from advancing the PC"
  )
  alias(
    "li",
    "xd, imm",
    "Materialize an integer constant using one or more instructions"
  )
  alias("mv", "xd, xs1", "Copy a general-purpose register")
  alias("neg", "xd, xs1", "Subtract the source from zero")
  alias(
    "negw",
    "xd, xs1",
    "Negate the low word and sign-extend the result on RV64"
  )
  alias("not", "xd, xs1", "Invert every source bit")
  alias("ret", "", "Return to the address held in `ra`")
  alias(
    "jr",
    "xs1",
    "Jump to the address in a register without recording a return address"
  )
  alias("j", "label", "Jump to a PC-relative label without linking")
  alias(
    "jump",
    "label, xs1",
    "Jump to a distant label using the specified scratch register"
  )
  alias(
    "sgt",
    "xd, xs1, xs2",
    "Set xd to 1 when the first signed integer exceeds the second, otherwise 0"
  )
  alias(
    "sgtu",
    "xd, xs1, xs2",
    "Set xd to 1 when the first unsigned integer exceeds the second, otherwise 0"
  )
  alias("call", "label", "Call a procedure, saving the return address in `ra`")
  alias(
    "tail",
    "label",
    "Jump to a procedure without replacing the caller's return address"
  )
  alias(
    "la",
    "xd, symbol",
    "Load the address of a symbol using the current position-independence mode"
  )
  alias(
    "lla",
    "xd, symbol",
    "Load a local symbol address relative to the program counter"
  )
  alias(
    "lga",
    "xd, symbol",
    "Load a global address through the global offset table"
  )
  alias("unimp", "", "Emit an intentionally illegal instruction")
  alias("c.unimp", "", "Emit the compressed all-zero illegal instruction")
  alias("scall", "", "Historical spelling of `ecall`")
  alias("sbreak", "", "Historical spelling of `ebreak`")
  alias("pause", "", "Hint that the current execution thread is waiting")
  for op, relation in pairs({
    eq = "equal to",
    ne = "not equal to",
    lt = "less than",
    gt = "greater than",
    le = "less than or equal to",
    ge = "greater than or equal to",
  }) do
    alias(
      "b" .. op .. "z",
      "xs1, label",
      "Branch if the source is " .. relation .. " zero"
    )
    if op == "eq" or op == "ne" or op == "lt" or op == "gt" then
      alias(
        "s" .. op .. "z",
        "xd, xs1",
        "Write 1 if the source is " .. relation .. " zero, otherwise write 0"
      )
    end
    if op == "gt" or op == "le" then
      alias(
        "b" .. op,
        "xs1, xs2, label",
        "Branch if the first signed integer is " .. relation .. " the second"
      )
      alias(
        "b" .. op .. "u",
        "xs1, xs2, label",
        "Branch if the first unsigned integer is " .. relation .. " the second"
      )
    end
  end
  for suffix, width in pairs({ b = "byte", h = "halfword", w = "word" }) do
    alias("sext." .. suffix, "xd, xs1", "Sign-extend the low " .. width)
    alias("zext." .. suffix, "xd, xs1", "Zero-extend the low " .. width)
  end
  alias(
    "c.sext.w",
    "xd",
    "Sign-extend the low 32 bits on RV64. If the assembler lacks this alias, use `c.addiw xd, 0`"
  )
  for suffix, width in pairs({
    h = "half",
    s = "single",
    d = "double",
    q = "quadruple",
  }) do
    alias(
      "fgt." .. suffix,
      "xd, fs1, fs2",
      "Test whether the first "
        .. width
        .. "-precision value exceeds the second"
    )
    alias(
      "fge." .. suffix,
      "xd, fs1, fs2",
      "Test whether the first "
        .. width
        .. "-precision value is at least the second"
    )
    alias(
      "fmv." .. suffix,
      "fd, fs1",
      "Copy a " .. width .. "-precision value without conversion"
    )
    alias(
      "fabs." .. suffix,
      "fd, fs1",
      "Clear the sign bit of a " .. width .. "-precision value"
    )
    alias(
      "fneg." .. suffix,
      "fd, fs1",
      "Invert the sign bit of a " .. width .. "-precision value"
    )
  end
  alias(
    "fmv.s.x",
    "fd, xs1",
    "Copy the low 32 bits into a floating-point register"
  )
  alias(
    "fmv.x.s",
    "xd, fs1",
    "Copy floating-point bits to a sign-extended integer register"
  )
  alias(
    "csrr",
    "xd, csr",
    "Read a control and status register without writing to it"
  )
  for suffix, action in pairs({
    w = "Write a new value to",
    s = "Set selected bits in",
    c = "Clear selected bits in",
  }) do
    alias("csr" .. suffix, "csr, xs1", action .. " the CSR using a register")
    alias(
      "csr" .. suffix .. "i",
      "csr, imm",
      action .. " the CSR using an unsigned five-bit immediate"
    )
  end
  for suffix, desc in pairs({
    csr = "floating-point control and status register",
    rm = "rounding mode",
    flags = "accrued exception flags",
  }) do
    alias("fr" .. suffix, "xd", "Read the " .. desc)
    alias(
      "fs" .. suffix,
      "xd, xs1",
      "Replace the " .. desc .. " and return the previous value"
    )
    if suffix ~= "csr" then
      alias(
        "fs" .. suffix .. "i",
        "xd, imm",
        "Replace the "
          .. desc
          .. " with an immediate and return the previous value"
      )
    end
  end
  for suffix, desc in pairs({
    cycle = "cycle counter",
    time = "time counter",
    instret = "retired instruction count",
  }) do
    alias("rd" .. suffix, "xd", "Read the " .. desc)
    alias(
      "rd" .. suffix .. "h",
      "xd",
      "Read the high word of the " .. desc .. " on RV32"
    )
  end
  alias(
    "vfneg.v",
    "vd, vs2",
    "Invert each floating-point sign bit without rounding"
  )
  alias(
    "vfabs.v",
    "vd, vs2",
    "Clear the sign bit of each floating-point element"
  )
  alias(
    "vmclr.m",
    "vd",
    "Clear all active mask bits by XORing the mask with itself"
  )
  alias("vmset.m", "vd", "Set all active mask bits using mask XNOR")
  alias("vmmv.m", "vd, vs2", "Copy the active bits of the source mask")
  alias("vmnot.m", "vd, vs2", "Invert each active bit in the source mask")
  alias(
    "vmfge.vv",
    "vd, vs2, vs1, vm",
    "Compare floating-point lanes for greater than or equal and write a mask"
  )
  alias(
    "vmfgt.vv",
    "vd, vs2, vs1, vm",
    "Compare floating-point lanes for greater than and write a mask"
  )
  alias(
    "vneg.v",
    "vd, vs2",
    "Negate each integer lane by subtracting it from zero"
  )
  alias(
    "vnot.v",
    "vd, vs2, vm",
    "Flip the bits of each active lane using an exclusive OR with -1"
  )
  alias(
    "vncvt.x.x.w",
    "vd, vs2, vm",
    "Narrow integer elements by keeping their low half"
  )
  alias(
    "vwcvt.x.x.v",
    "vd, vs2, vm",
    "Widen integer elements by sign extension"
  )
  alias(
    "vwcvtu.x.x.v",
    "vd, vs2, vm",
    "Widen integer elements by zero extension"
  )
  for suffix, interpretation in pairs({ [""] = "signed", u = "unsigned" }) do
    ---Document a vector comparison and its mask result.
    ---@param op string
    ---@param form string
    ---@param rhs string
    ---@param relation string
    local function compare(op, form, rhs, relation)
      local doc = "Write a mask where the "
        .. interpretation
        .. " elements of vs2 are "
        .. relation
        .. " "
        .. rhs
      if form == "vx" then
        doc = doc
          .. ". A masked comparison writing v0 needs a temporary mask register"
      end
      alias(
        "vms" .. op .. suffix .. "." .. form,
        "vd, vs2, " .. rhs .. ", vm",
        doc
      )
    end
    compare("ge", "vi", "imm", "greater than or equal to")
    compare("ge", "vv", "vs1", "greater than or equal to")
    compare("ge", "vx", "xs1", "greater than or equal to")
    compare("gt", "vv", "vs1", "greater than")
    compare("lt", "vi", "imm", "less than")
  end
  for old, new in pairs({
    ["vfredsum.vs"] = "vfredusum.vs",
    ["vfwredsum.vs"] = "vfwredusum.vs",
    ["vpopc.m"] = "vcpop.m",
    ["vmandnot.mm"] = "vmandn.mm",
    ["vmornot.mm"] = "vmorn.mm",
    ["vle1.v"] = "vlm.v",
    ["vse1.v"] = "vsm.v",
    ["vl1r.v"] = "vl1re8.v",
    ["vl2r.v"] = "vl2re8.v",
    ["vl4r.v"] = "vl4re8.v",
    ["vl8r.v"] = "vl8re8.v",
  }) do
    local record = assert(records[new], new)
    records[old] = {
      args = record.args,
      doc = "Alias of `" .. new .. "`. " .. record.doc,
      example = old .. record.example:sub(#new + 1),
      group = "pseudo",
      provider = "RISC-V · V",
    }
  end
end

---The inventory includes proposals. Label them explicitly, and only
---attach an XLEN restriction if it applies to every alternative.
---@param gen table
---@param root string
---@param group string
local function extension(gen, root, group)
  local data = gen.read(root .. "/spec/std/isa/ext/" .. group .. ".yaml")
  local label = "RISC-V · " .. group
  local state = assert(data:match("\n +state: (%w+)"), group)
  if state ~= "ratified" then
    local version = data:match('\n +%- version: "([%d%.]+)"')
    label = label .. (version and " " .. version or "") .. " (" .. state .. ")"
  end
  return label
end

---Read the extension requirement from an instruction's availability rule.
---@param source string
---@param provider string
local function requirement(source, provider)
  local rule = source:match("\ndefinedBy:%s*(.-)\n[%w_]")
  if rule and rule:match("^allOf:") and not rule:find("anyOf:") then
    local width = rule:match("xlen: (%d+)")
    if width then return provider .. " · RV" .. width end
  end
  return provider
end

---@param gen table
---@param root string
return function(gen, root)
  local base = root .. "/spec/std/isa/inst/"
  local records, inventory, credits = {}, {}, {}
  for _, group in ipairs(assert(system.list_dir(base))) do
    if system.get_file_info(base .. group).type == "dir" then
      local provider = extension(gen, root, group)
      for _, file in ipairs(assert(system.list_dir(base .. group))) do
        local key = file:match("^(.*)%.yaml$")
        if key then
          inventory[key] = true
          local source = gen.read(base .. group .. "/" .. file):gsub("\r", "")
          assert(
            source:find("SPDX-License-Identifier: BSD-3-Clause-Clear", 1, true),
            file
          )
          for notice in source:gmatch("# (Copyright [^\n]+)") do
            credits[notice] = true
          end
          local name, args = field(source, "name"), field(source, "assembly")
          assert(name == key, file)
          if name == "c.nop" then args = "" end
          if name:match("^fli%.") then args = "fd, constant" end
          if
            name == "jal"
            or name == "c.j"
            or name == "c.jal"
            or name == "c.beqz"
            or name == "c.bnez"
            or name:match("^b%a%a?u?$") and args == "xs1, xs2, imm"
          then
            args = args:gsub("imm$", "label")
          end
          add(
            records,
            group,
            name,
            args,
            synopsis(name, source),
            requirement(source, provider)
          )
        end
      end
    end
  end
  aliases(records)
  local license = "Instruction names, operand templates and descriptions adapted from the RISC-V Unified Database.\nhttps://github.com/riscv/riscv-unified-db\n\n"
    .. table.concat(gen.keys(credits), "\n")
    .. "\n\n"
    .. gen.read(root .. "/LICENSE-BSD-3-Clause-Clear.txt")
  return records, inventory, license
end
