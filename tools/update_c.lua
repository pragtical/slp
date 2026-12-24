---Rebuild the families of related C declarations in the main header stubs.
---Inventory and type conventions follow WG14 N3220, clauses 7.3, 7.17,
---7.18 and 7.27. Keep the generated reference supplements separate.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local root = gen.languages .. "/c/libraries/stdlib/"
local lines = {}

---Append a documented declaration to the current header.
---@param declaration string
---@param summary string
local function emit(declaration, summary)
  local line = "///"
  for word in summary:gmatch("%S+") do
    if #line + #word >= 80 then
      lines[#lines + 1] = line
      line = "///"
    end
    line = line .. " " .. word
  end
  lines[#lines + 1] = line
  lines[#lines + 1] = declaration
  lines[#lines + 1] = ""
end

---Emit the standard version macro for a header.
---@param header string
local function version(header)
  emit(
    "#define __STDC_VERSION_" .. header:upper() .. "_H__",
    "**C23** Test the revision after including `<"
      .. header
      .. ".h>`. C23 sets this macro to `202311L`."
  )
end

---Write the current header and prepare for the next one.
---@param name string
local function write(name)
  gen.write(root .. name .. ".h", table.concat(lines, "\n"))
  lines = {}
end

local complex = {
  acos = "Return the principal inverse cosine in radians.",
  asin = "Return the principal inverse sine in radians.",
  atan = "Return the principal inverse tangent in radians.",
  acosh = "Return the principal inverse hyperbolic cosine.",
  asinh = "Return the inverse hyperbolic sine on the principal branch.",
  atanh = "Return the principal inverse hyperbolic tangent, with poles at −1 and 1.",
  cos = "Return the cosine of an angle in radians.",
  sin = "Return the sine of an angle in radians.",
  tan = "Return the tangent of an angle in radians.",
  cosh = "Return the hyperbolic cosine.",
  sinh = "Return the hyperbolic sine.",
  tanh = "Return the hyperbolic tangent.",
  exp = "Raise Euler's number to the supplied power.",
  log = "Return the principal natural logarithm. Zero is a pole.",
  pow = "Raise the base to the given exponent on the principal branch.",
  sqrt = "Return the principal square root with nonnegative real part.",
  abs = "Return the magnitude, the distance from zero in the complex plane.",
  arg = "Return the phase in radians between −π and π.",
  imag = "Extract the imaginary component as a real number.",
  real = "Extract the real component without changing its precision.",
  conj = "Return the conjugate by reversing the sign of the imaginary component.",
  proj = "Project onto the Riemann sphere. Infinite inputs map to positive real infinity with signed imaginary zero.",
}

---Emit complex number types, macros and operations.
local function complex_header()
  version("complex")
  for _, item in ipairs {
    {
      "complex",
      "Spell `_Complex` in a type declaration such as `double complex z = 1 + I;`.",
    },
    {
      "_Complex_I",
      "Imaginary unit of type `float complex`. Prefer `I` for portable expressions.",
    },
    {
      "imaginary",
      "Optional alias for `_Imaginary`. Use `complex` on implementations without imaginary types.",
    },
    {
      "_Imaginary_I",
      "Imaginary unit of type `float imaginary`, available only with imaginary type support.",
    },
    {
      "I",
      "Imaginary unit. Form a value with `3.0 + 4.0 * I` or use `CMPLX` to preserve signed zeros.",
    },
  } do
    emit("#define " .. item[1], "**C99** " .. item[2])
  end
  for _, t in ipairs {
    { "", "double" },
    { "f", "float" },
    { "l", "long double" },
  } do
    local suffix, real = t[1], t[2]
    local z = real .. " complex"
    local ctor = "CMPLX" .. suffix:upper()
    emit(
      "#define " .. ctor .. "(x, y) ((" .. z .. ")0)",
      "**C11** Form a `"
        .. z
        .. "` from real `x` and imaginary `y`. Use `"
        .. ctor
        .. "(1, -0.0)` to preserve the sign of zero."
    )
    for _, key in ipairs(gen.keys(complex)) do
      local name = key == "conj" and key or "c" .. key
      name = name .. suffix
      local scalar = key == "abs"
        or key == "arg"
        or key == "real"
        or key == "imag"
      local args = key == "pow" and z .. " x, " .. z .. " y" or z .. " z"
      local example = name .. (key == "pow" and "(1 + I, 2)" or "(1 + I)")
      emit(
        (scalar and real or z) .. " " .. name .. "(" .. args .. ");",
        "**C99** " .. complex[key] .. " For example, `" .. example .. "`."
      )
    end
  end
  write("complex")
end

---Write the bit manipulation interfaces and type-specific variants.
local function bits()
  version("stdbit")
  for _, order in ipairs { "LITTLE", "BIG" } do
    local byte = order == "LITTLE" and "least" or "most"
    emit(
      "#define __STDC_ENDIAN_" .. order .. "__",
      "**C23** Compare this constant with `__STDC_ENDIAN_NATIVE__` to detect "
        .. byte
        .. "-significant byte first storage."
    )
  end
  emit(
    "#define __STDC_ENDIAN_NATIVE__",
    "**C23** Describes native byte order. Mixed-endian targets can differ from both `__STDC_ENDIAN_LITTLE__` and `__STDC_ENDIAN_BIG__`."
  )
  local ops = {
    {
      "leading_zeros",
      "Count consecutive zero bits from the most significant end. Zero gives the full width.",
    },
    {
      "leading_ones",
      "Count consecutive one bits from the most significant end. All ones gives the full width.",
    },
    {
      "trailing_zeros",
      "Count consecutive zero bits from the least significant end. Zero gives the full width.",
    },
    {
      "trailing_ones",
      "Count consecutive one bits from the least significant end. All ones gives the full width.",
    },
    {
      "first_leading_zero",
      "Find the first zero counting from 1 at the most significant bit. Return 0 if absent.",
    },
    {
      "first_leading_one",
      "Find the first one counting from 1 at the most significant bit. Return 0 for zero.",
    },
    {
      "first_trailing_zero",
      "Find the first zero counting from 1 at the least significant bit. Return 0 if absent.",
    },
    {
      "first_trailing_one",
      "Find the first one counting from 1 at the least significant bit. Return 0 for zero.",
    },
    {
      "count_zeros",
      "Count the zero value bits. The width of the argument affects the result.",
    },
    {
      "count_ones",
      "Count the set bits. Use this to measure how many flags are active.",
    },
    {
      "has_single_bit",
      "Test whether the value is a power of two. Zero returns false.",
      "bool",
    },
    {
      "bit_width",
      "Count the bits needed to represent the value without leading zeros. Zero needs no bits.",
    },
    { "bit_floor", "Round down to a power of two. Zero yields zero.", "same" },
    {
      "bit_ceil",
      "Round up to a power of two. Zero yields one. An unrepresentable result yields zero.",
      "same",
    },
  }
  for _, op in ipairs(ops) do
    for _, t in ipairs {
      { "", "generic_value_type" },
      { "_uc", "unsigned char" },
      { "_us", "unsigned short" },
      { "_ui", "unsigned int" },
      { "_ul", "unsigned long" },
      { "_ull", "unsigned long long" },
    } do
      local name = "stdc_" .. op[1] .. t[1]
      local result = op[3] == "same" and t[2]
        or op[3]
        or (t[1] == "" and "generic_return_type" or "unsigned int")
      local generic = t[1] == ""
          and " Pass an unsigned integer other than bool."
        or ""
      emit(
        result .. " " .. name .. "(" .. t[2] .. " value);",
        "**C23** " .. op[2] .. generic .. " Try `" .. name .. "(12u)`."
      )
    end
  end
  write("stdbit")
end

---Document the atomic types, constants and operations.
local function atomics()
  version("stdatomic")
  local types = {
    bool = "bool",
    char = "char",
    schar = "signed char",
    uchar = "unsigned char",
    short = "short",
    ushort = "unsigned short",
    int = "int",
    uint = "unsigned int",
    long = "long",
    ulong = "unsigned long",
    llong = "long long",
    ullong = "unsigned long long",
  }
  for name in
    ("char8_t char16_t char32_t wchar_t intptr_t uintptr_t size_t ptrdiff_t intmax_t uintmax_t"):gmatch(
      "%S+"
    )
  do
    types[name] = name
  end
  for _, kind in ipairs { "int_least", "uint_least", "int_fast", "uint_fast" } do
    for _, width in ipairs { 8, 16, 32, 64 } do
      local name = kind .. width .. "_t"
      types[name] = name
    end
  end
  for _, name in ipairs(gen.keys(types)) do
    local since = name == "char8_t" and "**C23**" or "**C11**"
    local atomic = "atomic_" .. name
    emit(
      "typedef _Atomic(" .. types[name] .. ") " .. atomic .. ";",
      since
        .. " Atomic counterpart of `"
        .. types[name]
        .. "` when the underlying type exists. Initialize before sharing, for example `"
        .. atomic
        .. " value = 0;`. Read it with `atomic_load(&value)`."
    )
  end
  for name in
    ("BOOL CHAR CHAR8_T CHAR16_T CHAR32_T WCHAR_T SHORT INT LONG LLONG POINTER"):gmatch(
      "%S+"
    )
  do
    local macro = "ATOMIC_" .. name .. "_LOCK_FREE"
    local since = name == "CHAR8_T" and "**C23**" or "**C11**"
    emit(
      "#define " .. macro,
      since
        .. " Test `"
        .. macro
        .. " == 2` for an always lock-free implementation. "
        .. "Zero means never lock-free. With 1, check the actual object using `atomic_is_lock_free`."
    )
  end
  emit(
    "typedef struct atomic_flag atomic_flag;",
    "**C11** Lock-free flag. Start with `atomic_flag flag = ATOMIC_FLAG_INIT;` and use the flag operations to change it."
  )
  emit(
    "#define ATOMIC_FLAG_INIT",
    "**C11** Initialize an `atomic_flag` to the clear state. Use `atomic_flag_clear` to reset an existing flag."
  )
  emit(
    "#define ATOMIC_VAR_INIT(value)",
    "**C11–C17** Initialize an atomic object at its declaration. Deprecated in C17 and removed in C23. Use `atomic_int count = 0;` instead."
  )
  emit(
    "typedef enum memory_order {",
    "**C11** Choose synchronization for an explicit atomic operation. The ordinary forms use `memory_order_seq_cst`."
  )
  for _, order in ipairs {
    {
      "relaxed",
      "Keep the update atomic without synchronizing unrelated memory. Useful for an independent counter.",
    },
    {
      "consume",
      "Order dependent operations after a consuming load. Prefer acquire if more than the dependency must be ordered.",
    },
    {
      "acquire",
      "Use for a load that observes a matching release before accessing the published data.",
    },
    {
      "release",
      "Use for a store that publishes preceding writes to an acquiring reader.",
    },
    {
      "acq_rel",
      "Combine acquire and release on a read-modify-write operation such as an exchange.",
    },
    {
      "seq_cst",
      "Participate in the single order of sequentially consistent operations. This is the default ordering.",
    },
  } do
    emit("  memory_order_" .. order[1] .. ",", order[2])
  end
  lines[#lines + 1] = "} memory_order;"
  lines[#lines + 1] = ""
  emit(
    "void atomic_init(volatile A *object, C value);",
    "**C11** Initialize an atomic `A` from its ordinary value type `C`. Call before other threads access the object. Initialization itself is not atomic."
  )
  emit(
    "#define kill_dependency(y)",
    "**C11** Return `y` without propagating a dependency from a consume load. Use only when the dependent ordering is unnecessary."
  )
  emit(
    "void atomic_thread_fence(memory_order order);",
    "**C11** Order memory operations across threads in conjunction with atomic accesses. A relaxed fence has no effect."
  )
  emit(
    "void atomic_signal_fence(memory_order order);",
    "**C11** Order accesses between a thread and a signal handler executing on that thread. This does not synchronize separate threads."
  )
  emit(
    "bool atomic_is_lock_free(const volatile A *object);",
    "**C11** Test whether operations on this atomic object are lock-free. For example, check `atomic_is_lock_free(&count)` before choosing a fast path."
  )
  local ops = {
    {
      "store",
      "void",
      "volatile A *object, C desired",
      "Replace the value. Use relaxed, release or sequentially consistent ordering.",
      "&count, 0",
    },
    {
      "load",
      "C",
      "const volatile A *object",
      "Return the current value. Release and acquire-release are invalid for loads.",
      "&count",
    },
    {
      "exchange",
      "C",
      "volatile A *object, C desired",
      "Store the new value and return the previous value as a single operation.",
      "&count, 0",
    },
    {
      "flag_test_and_set",
      "bool",
      "volatile atomic_flag *object",
      "Set the flag and return whether it was already set.",
      "&flag",
    },
    {
      "flag_clear",
      "void",
      "volatile atomic_flag *object",
      "Reset the flag. Use relaxed, release or sequentially consistent ordering.",
      "&flag",
    },
  }
  for _, op in ipairs {
    { "add", "add the operand" },
    { "sub", "subtract the operand" },
    { "and", "clear bits absent from the mask" },
    { "or", "set the bits in the mask" },
    { "xor", "toggle the bits in the mask" },
  } do
    table.insert(ops, {
      "fetch_" .. op[1],
      "C",
      "volatile A *object, M operand",
      "Atomically "
        .. op[2]
        .. " and return the **old** value. Use a non-Boolean atomic integer.",
      "&count, 1",
    })
  end
  for _, which in ipairs { "strong", "weak" } do
    local note = which == "weak" and "May fail spuriously. Retry in a loop."
      or "Use for a single attempt without spurious failure."
    table.insert(ops, {
      "compare_exchange_" .. which,
      "bool",
      "volatile A *object, C *expected, C desired",
      "Store `desired` on a match and return true. Otherwise update `*expected` with the observed value. "
        .. note,
      "&count, &old, 1",
      true,
    })
  end
  for _, op in ipairs(ops) do
    for _, explicit in ipairs { false, true } do
      local name = "atomic_" .. op[1] .. (explicit and "_explicit" or "")
      local params, example = op[3], op[5]
      local note = " Uses sequential consistency."
      if explicit then
        params = params
          .. (
            op[6] and ", memory_order success, memory_order failure"
            or ", memory_order order"
          )
        example = example
          .. (
            op[6] and ", memory_order_acq_rel, memory_order_acquire"
            or ", memory_order_relaxed"
          )
        note = op[6]
            and " Failure ordering must not release or be stronger than success."
          or ""
      end
      if params:find("A ", 1, true) then
        note = note .. " `A` is atomic and `C` is its ordinary value type."
      end
      emit(
        op[2] .. " " .. name .. "(" .. params .. ");",
        "**C11** "
          .. op[4]
          .. note
          .. " Try `"
          .. name
          .. "("
          .. example
          .. ")`."
      )
    end
  end
  write("stdatomic")
end

---Emit type-generic mathematical functions.
local function generic_math()
  version("tgmath")
  ---Emit a function-like macro with its arguments and standard version.
  ---@param name string
  ---@param summary string
  ---@param args? string
  ---@param version? string
  local function macro(name, summary, args, version)
    emit(
      "#define " .. name .. "(" .. (args or "x") .. ")",
      (version or "**C23**") .. " " .. summary
    )
  end
  for _, key in ipairs(gen.keys(complex)) do
    local only = key == "arg"
      or key == "imag"
      or key == "real"
      or key == "conj"
      or key == "proj"
    local name = key == "abs" and "fabs"
      or only and key ~= "conj" and "c" .. key
      or key
    local note = only
        and "Requires complex support. The argument determines the precision."
      or "Real arguments select the real function. A complex argument selects the complex variant."
    macro(
      name,
      complex[key] .. " " .. note,
      key == "pow" and "x, y" or "x",
      "**C99**"
    )
  end
  -- Common real-valued functions already have individual documentation
  -- in math.h. Add the dispatch rule to the same description.
  local Scanner = require "plugins.slp.scanners.scanner"
  local Reader = require "plugins.slp.scanners.interface"
  local syntax = require("plugins.slp.languages.c.rules").interface
  local functions = {}
  for _, tag in
    ipairs(
      Reader.scan(syntax, "math.h", Scanner.lines(gen.read(root .. "math.h")))
    )
  do
    functions[tag.name] = tag
  end
  local real =
    [[atan2 cbrt ceil copysign erfc erf exp2 expm1 fdim floor fmax fma fmin
    fmod frexp hypot ilogb ldexp lgamma llrint llround log10 log1p log2 logb lrint lround
    nearbyint nextafter nexttoward remainder rint round scalbln scalbn tgamma trunc]]
  macro(
    "remquo",
    "Return the remainder of x divided by y. Store the sign and at least three low quotient bits through the int pointer quo. Use a nonzero y.",
    "x, y, quo",
    "**C99**"
  )
  for name in real:gmatch("%S+") do
    local tag = assert(functions[name], name)
    local args = {}
    for arg in tag.signature:sub(2, -2):gmatch("[^,]+") do
      args[#args + 1] = assert(arg:match("([%w_]+)$"))
    end
    macro(
      name,
      tag.documentation
        .. " When all generic inputs have type `float`, this calls `"
        .. name
        .. "f`.",
      table.concat(args, ", "),
      "**C99**"
    )
  end
  for _, item in ipairs {
    {
      "acospi",
      "Return the inverse cosine divided by π for inputs in [−1, 1].",
    },
    {
      "asinpi",
      "Return the inverse sine divided by π for inputs in [−1, 1].",
    },
    { "atanpi", "Return the inverse tangent in units of π." },
    {
      "atan2pi",
      "Return the quadrant-aware angle of the point (x, y) in units of π.",
      "y, x",
    },
    {
      "compoundn",
      "Compute (1 + x) raised to integer n, for example `compoundn(0.04, 5)` for compound growth.",
      "x, n",
    },
    { "cospi", "Return the cosine of π times the input. Try `cospi(0.5)`." },
    { "sinpi", "Return the sine of π times the input. Try `sinpi(0.5)`." },
    {
      "tanpi",
      "Return the tangent of π times the input. Half-integers are poles.",
    },
    { "logp1", "Compute the natural logarithm of 1 + x accurately near zero." },
    { "llogb", "Extract the binary scaling exponent as a long long integer." },
    {
      "nextup",
      "Return the next representable value toward positive infinity.",
    },
    {
      "nextdown",
      "Return the next representable value toward negative infinity.",
    },
    { "pown", "Raise the base x to a signed integer exponent n.", "x, n" },
    { "powr", "Compute x raised to y using a nonnegative base.", "x, y" },
    {
      "rootn",
      "Compute the real nth root. Use an odd n for a negative input.",
      "x, n",
    },
    { "rsqrt", "Compute the reciprocal square root. Zero is a pole." },
    {
      "roundeven",
      "Round to the nearest integer, breaking ties toward an even value. The result is floating-point.",
    },
    { "exp10", "Raise ten to the supplied power." },
  } do
    macro(item[1], item[2] .. " The real input selects the precision.", item[3])
  end
  for _, base in ipairs { "10", "2" } do
    macro(
      "exp" .. base .. "m1",
      "Compute "
        .. base
        .. " raised to x minus one with extra accuracy near zero."
    )
    macro(
      "log" .. base .. "p1",
      "Compute the base-" .. base .. " logarithm of 1 + x accurately near zero."
    )
  end
  for _, direction in ipairs { "maximum", "minimum" } do
    for _, suffix in ipairs { "", "_mag", "_num", "_mag_num" } do
      local compare = suffix:find("mag") and " by magnitude" or ""
      local nan = suffix:find("num")
          and "Prefer the numeric argument when exactly one input is NaN."
        or "Propagate a NaN input."
      macro(
        "f" .. direction .. suffix,
        "Select the "
          .. direction
          .. compare
          .. " of two real arguments. "
          .. nan,
        "x, y"
      )
    end
  end
  for _, prefix in ipairs { "", "u" } do
    for _, suffix in ipairs { "", "x" } do
      local sign = prefix == "u" and "unsigned" or "signed"
      local flag = suffix == "x" and "Report inexact conversions."
        or "Suppress the inexact exception."
      macro(
        prefix .. "fromfp" .. suffix,
        "Convert to a "
          .. sign
          .. " integer of the specified width, using the rounding direction selected by `round`. "
          .. flag,
        "x, round, width"
      )
    end
  end
  for _, target in ipairs {
    { "f", "float" },
    { "d", "double" },
    { "d32", "_Decimal32" },
    { "d64", "_Decimal64" },
  } do
    local decimal = target[1]:find("%d")
        and " Requires decimal floating-point support."
      or ""
    for _, op in ipairs {
      { "add", "Add the operands" },
      { "sub", "Subtract y from x" },
      { "mul", "Multiply the operands" },
      { "div", "Divide x by y" },
      { "fma", "Compute x × y + z with a single rounding", "x, y, z" },
      { "sqrt", "Compute the square root", "x" },
    } do
      macro(
        target[1] .. op[1],
        op[2] .. " and round the result to `" .. target[2] .. "`." .. decimal,
        op[3] or "x, y"
      )
    end
  end
  for _, item in ipairs {
    { "quantize", "Round x to the quantum of y.", "x, y" },
    {
      "samequantum",
      "Test whether the operands have the same quantum.",
      "x, y",
    },
    {
      "quantum",
      "Return a positive unit with the same quantum exponent as x.",
    },
    {
      "llquantexp",
      "Return the quantum exponent of a finite value as a long long integer.",
    },
  } do
    macro(
      item[1],
      item[2] .. " Requires decimal floating-point support.",
      item[3]
    )
  end
  write("tgmath")
end

gen.main(function()
  complex_header()
  bits()
  atomics()
  generic_math()
end)
