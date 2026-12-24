---Generate the Uxntal instruction catalog from its opcode documentation.

-- https://wiki.xxiivv.com/site/uxntal_opcodes.html
-- Each opcode row describes the operands from deepest to shallowest.
-- v follows the short bit, b is a byte, a is an address and j is a jump.
local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local operations = {
  { "INC", "v", "Increment the top value, wrapping at the selected width." },
  { "POP", "v", "Remove the top value. In keep mode the stack is unchanged." },
  { "NIP", "vv", "Drop the second value, leaving the top value." },
  { "SWP", "vv", "Exchange the two top values." },
  { "ROT", "vvv", "Rotate the three top values from `a b c` to `b c a`." },
  { "DUP", "v", "Duplicate the top value." },
  { "OVR", "vv", "Copy the second value to the top." },
  {
    "EQU",
    "vv",
    "Push a byte equal to one when both values are equal, otherwise zero.",
  },
  {
    "NEQ",
    "vv",
    "Push a byte equal to one when the values differ, otherwise zero.",
  },
  {
    "GTH",
    "vv",
    "Compare unsigned values, testing whether the lower item is greater than the top item.",
  },
  {
    "LTH",
    "vv",
    "Compare unsigned values, testing whether the lower item is less than the top item.",
  },
  { "JMP", "j", "Transfer control to the supplied target." },
  { "JCN", "bj", "Jump if the condition byte below the target is nonzero." },
  {
    "JSR",
    "j",
    "Save the next address on the opposite stack and jump to a subroutine.",
  },
  { "STH", "v", "Transfer the top value to the other stack." },
  { "LDZ", "b", "Read a value from zero page using a one-byte address." },
  { "STZ", "vb", "Store a value in zero page at the one-byte address on top." },
  {
    "LDR",
    "b",
    "Read relative to the next instruction using a signed byte displacement.",
  },
  {
    "STR",
    "vb",
    "Store relative to the next instruction using a signed byte displacement.",
  },
  { "LDA", "a", "Read memory at a 16-bit absolute address." },
  {
    "STA",
    "va",
    "Store the value below the 16-bit absolute address to memory.",
  },
  {
    "DEI",
    "b",
    "Read a device port. The port address always occupies one byte.",
  },
  { "DEO", "vb", "Write the value below the port address to the device." },
  { "ADD", "vv", "Add two values and keep the low bits of the sum." },
  { "SUB", "vv", "Subtract the top value from the preceding one." },
  { "MUL", "vv", "Multiply two values and keep the low bits of the product." },
  {
    "DIV",
    "vv",
    "Divide the lower unsigned value by the upper value. Use a nonzero divisor.",
  },
  { "AND", "vv", "Keep bits set in both operands." },
  { "ORA", "vv", "Keep bits set in either operand." },
  { "EOR", "vv", "Keep bits set in exactly one operand." },
  {
    "SFT",
    "vb",
    "Shift right by the low nibble of the control byte, then left by its high nibble.",
  },
}
local immediate = {
  { "BRK", "End this evaluation and return to the host.", "#01 POP BRK" },
  {
    "JCI",
    "Jump by the inline 16-bit relative displacement when the condition byte is nonzero. Assemble with `?label`.",
    "#01 ?done ( JCI ) #02 POP @done BRK",
  },
  {
    "JMI",
    "Jump by the inline 16-bit displacement relative to the end of the instruction. Assemble with `!label`.",
    "!done ( JMI ) #02 POP @done BRK",
  },
  {
    "JSI",
    "Save the return address and call using the inline relative displacement. Assemble using a bare label.",
    "work ( JSI ) BRK @work JMP2r",
  },
  { "LIT", "Push the next byte onto the working stack.", "LIT 2a" },
  {
    "LIT2",
    "Push the next two bytes onto the working stack, high byte first.",
    "LIT2 0123",
  },
  { "LITr", "Push the next byte onto the return stack.", "LITr 2a" },
  {
    "LIT2r",
    "Push the next two bytes onto the return stack, high byte first.",
    "LIT2r 0123",
  },
}

gen.main(function()
  assert(#operations == 31)
  for index, mode in ipairs({ "", "2", "r", "2r", "k", "2k", "kr", "2kr" }) do
    local data = {}
    ---Add the documented spelling and its usage example.
    ---@param name string
    ---@param desc string
    ---@param example? string
    local function add(name, desc, example)
      local code = 32 * (index - 1) + #data
      data[#data + 1] = ("--- %s\n--- Opcode `%02x`.\n---@instruction %s\n---@syntax %s\n---@provider Uxn\n---@example %s"):format(
        desc,
        code,
        name,
        name,
        example
      )
    end
    add(table.unpack(immediate[index]))
    local wide, ret, keep = mode:find("2"), mode:find("r"), mode:find("k")
    for _, row in ipairs(operations) do
      local base, operands, desc = table.unpack(row)
      local name = base .. mode
      if operands:find("j") then
        desc = desc
          .. (
            wide and " Use a 16-bit absolute address."
            or " Use a signed byte displacement."
          )
      else
        desc = desc
          .. (wide and " Operate on a 16-bit value." or " Operate on a byte.")
      end
      if ret then desc = desc .. " Use the return stack." end
      if keep then desc = desc .. " Preserve the input operands." end
      local example = {}
      for arg = 1, #operands do
        local role = operands:sub(arg, arg)
        local short = role == "a" or role ~= "b" and wide
        local value = role == "j" and (wide and 0x0100 + #operands * 2 + 2 or 0)
          or role == "a" and 0x200
          or 4 - arg
        local hex = string.format(short and "%04x" or "%02x", value)
        example[#example + 1] = ret and (short and "LIT2r " or "LITr ") .. hex
          or "#" .. hex
      end
      example[#example + 1] = name
      add(name, desc, table.concat(example, " "))
    end
    local path = gen.languages .. "/tal/libraries/stdlib/"
    gen.write(
      path .. (mode == "" and "builtins" or "mode-" .. mode) .. ".api",
      table.concat(data, "\n\n") .. "\n"
    )
  end
end)
