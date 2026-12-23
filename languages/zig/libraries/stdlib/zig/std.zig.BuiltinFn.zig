const std = @import("std");

/// Access `std.zig.BuiltinFn` after `const std = @import("std");`.
pub const BuiltinFn = struct {

  /// The `std.zig.BuiltinFn.Tag` enum in `std.zig.BuiltinFn`.
  pub const Tag = enum {

    /// Use `.add_with_overflow` when a `std.zig.BuiltinFn.Tag` value is expected.
    add_with_overflow,

    /// Use `.addrspace_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    addrspace_cast,

    /// Use `.align_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    align_cast,

    /// Use `.align_of` when a `std.zig.BuiltinFn.Tag` value is expected.
    align_of,

    /// Use `.as` when a `std.zig.BuiltinFn.Tag` value is expected.
    as,

    /// Use `.atomic_load` when a `std.zig.BuiltinFn.Tag` value is expected.
    atomic_load,

    /// Use `.atomic_rmw` when a `std.zig.BuiltinFn.Tag` value is expected.
    atomic_rmw,

    /// Use `.atomic_store` when a `std.zig.BuiltinFn.Tag` value is expected.
    atomic_store,

    /// Use `.bit_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    bit_cast,

    /// Use `.bit_offset_of` when a `std.zig.BuiltinFn.Tag` value is expected.
    bit_offset_of,

    /// Use `.int_from_bool` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_from_bool,

    /// Use `.bit_size_of` when a `std.zig.BuiltinFn.Tag` value is expected.
    bit_size_of,

    /// Use `.branch_hint` when a `std.zig.BuiltinFn.Tag` value is expected.
    branch_hint,

    /// Use `.breakpoint` when a `std.zig.BuiltinFn.Tag` value is expected.
    breakpoint,

    /// Use `.disable_instrumentation` when a `std.zig.BuiltinFn.Tag` value is expected.
    disable_instrumentation,

    /// Use `.disable_intrinsics` when a `std.zig.BuiltinFn.Tag` value is expected.
    disable_intrinsics,

    /// Use `.mul_add` when a `std.zig.BuiltinFn.Tag` value is expected.
    mul_add,

    /// Use `.byte_swap` when a `std.zig.BuiltinFn.Tag` value is expected.
    byte_swap,

    /// Use `.bit_reverse` when a `std.zig.BuiltinFn.Tag` value is expected.
    bit_reverse,

    /// Use `.offset_of` when a `std.zig.BuiltinFn.Tag` value is expected.
    offset_of,

    /// Use `.call` when a `std.zig.BuiltinFn.Tag` value is expected.
    call,

    /// Use `.clz` when a `std.zig.BuiltinFn.Tag` value is expected.
    clz,

    /// Use `.cmpxchg_strong` when a `std.zig.BuiltinFn.Tag` value is expected.
    cmpxchg_strong,

    /// Use `.cmpxchg_weak` when a `std.zig.BuiltinFn.Tag` value is expected.
    cmpxchg_weak,

    /// Use `.compile_error` when a `std.zig.BuiltinFn.Tag` value is expected.
    compile_error,

    /// Use `.compile_log` when a `std.zig.BuiltinFn.Tag` value is expected.
    compile_log,

    /// Use `.const_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    const_cast,

    /// Use `.ctz` when a `std.zig.BuiltinFn.Tag` value is expected.
    ctz,

    /// Use `.c_va_arg` when a `std.zig.BuiltinFn.Tag` value is expected.
    c_va_arg,

    /// Use `.c_va_copy` when a `std.zig.BuiltinFn.Tag` value is expected.
    c_va_copy,

    /// Use `.c_va_end` when a `std.zig.BuiltinFn.Tag` value is expected.
    c_va_end,

    /// Use `.c_va_start` when a `std.zig.BuiltinFn.Tag` value is expected.
    c_va_start,

    /// Use `.div_ceil` when a `std.zig.BuiltinFn.Tag` value is expected.
    div_ceil,

    /// Use `.div_exact` when a `std.zig.BuiltinFn.Tag` value is expected.
    div_exact,

    /// Use `.div_floor` when a `std.zig.BuiltinFn.Tag` value is expected.
    div_floor,

    /// Use `.div_trunc` when a `std.zig.BuiltinFn.Tag` value is expected.
    div_trunc,

    /// Use `.embed_file` when a `std.zig.BuiltinFn.Tag` value is expected.
    embed_file,

    /// Use `.int_from_enum` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_from_enum,

    /// Use `.error_name` when a `std.zig.BuiltinFn.Tag` value is expected.
    error_name,

    /// Use `.error_return_trace` when a `std.zig.BuiltinFn.Tag` value is expected.
    error_return_trace,

    /// Use `.int_from_error` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_from_error,

    /// Use `.error_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    error_cast,

    /// Use `.field` when a `std.zig.BuiltinFn.Tag` value is expected.
    field,

    /// Use `.field_parent_ptr` when a `std.zig.BuiltinFn.Tag` value is expected.
    field_parent_ptr,

    /// Use `.FieldType` when a `std.zig.BuiltinFn.Tag` value is expected.
    FieldType,

    /// Use `.float_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    float_cast,

    /// Use `.int_from_float` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_from_float,

    /// Use `.frame` when a `std.zig.BuiltinFn.Tag` value is expected.
    frame,

    /// Use `.Frame` when a `std.zig.BuiltinFn.Tag` value is expected.
    Frame,

    /// Use `.frame_address` when a `std.zig.BuiltinFn.Tag` value is expected.
    frame_address,

    /// Use `.has_decl` when a `std.zig.BuiltinFn.Tag` value is expected.
    has_decl,

    /// Use `.has_field` when a `std.zig.BuiltinFn.Tag` value is expected.
    has_field,

    /// Use `.import` when a `std.zig.BuiltinFn.Tag` value is expected.
    import,

    /// Use `.in_comptime` when a `std.zig.BuiltinFn.Tag` value is expected.
    in_comptime,

    /// Use `.int_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_cast,

    /// Use `.backing_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    backing_int,

    /// Use `.from_backing_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    from_backing_int,

    /// Use `.enum_from_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    enum_from_int,

    /// Use `.error_from_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    error_from_int,

    /// Use `.float_from_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    float_from_int,

    /// Use `.ptr_from_int` when a `std.zig.BuiltinFn.Tag` value is expected.
    ptr_from_int,

    /// Use `.max` when a `std.zig.BuiltinFn.Tag` value is expected.
    max,

    /// Use `.memcpy` when a `std.zig.BuiltinFn.Tag` value is expected.
    memcpy,

    /// Use `.memset` when a `std.zig.BuiltinFn.Tag` value is expected.
    memset,

    /// Use `.memmove` when a `std.zig.BuiltinFn.Tag` value is expected.
    memmove,

    /// Use `.min` when a `std.zig.BuiltinFn.Tag` value is expected.
    min,

    /// Use `.wasm_memory_size` when a `std.zig.BuiltinFn.Tag` value is expected.
    wasm_memory_size,

    /// Use `.wasm_memory_grow` when a `std.zig.BuiltinFn.Tag` value is expected.
    wasm_memory_grow,

    /// Use `.mod` when a `std.zig.BuiltinFn.Tag` value is expected.
    mod,

    /// Use `.mul_with_overflow` when a `std.zig.BuiltinFn.Tag` value is expected.
    mul_with_overflow,

    /// Use `.panic` when a `std.zig.BuiltinFn.Tag` value is expected.
    panic,

    /// Use `.pop_count` when a `std.zig.BuiltinFn.Tag` value is expected.
    pop_count,

    /// Use `.prefetch` when a `std.zig.BuiltinFn.Tag` value is expected.
    prefetch,

    /// Use `.ptr_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    ptr_cast,

    /// Use `.int_from_ptr` when a `std.zig.BuiltinFn.Tag` value is expected.
    int_from_ptr,

    /// Use `.rem` when a `std.zig.BuiltinFn.Tag` value is expected.
    rem,

    /// Use `.return_address` when a `std.zig.BuiltinFn.Tag` value is expected.
    return_address,

    /// Use `.select` when a `std.zig.BuiltinFn.Tag` value is expected.
    select,

    /// Use `.set_eval_branch_quota` when a `std.zig.BuiltinFn.Tag` value is expected.
    set_eval_branch_quota,

    /// Use `.set_float_mode` when a `std.zig.BuiltinFn.Tag` value is expected.
    set_float_mode,

    /// Use `.set_runtime_safety` when a `std.zig.BuiltinFn.Tag` value is expected.
    set_runtime_safety,

    /// Use `.shl_exact` when a `std.zig.BuiltinFn.Tag` value is expected.
    shl_exact,

    /// Use `.shl_with_overflow` when a `std.zig.BuiltinFn.Tag` value is expected.
    shl_with_overflow,

    /// Use `.shr_exact` when a `std.zig.BuiltinFn.Tag` value is expected.
    shr_exact,

    /// Use `.shuffle` when a `std.zig.BuiltinFn.Tag` value is expected.
    shuffle,

    /// Use `.size_of` when a `std.zig.BuiltinFn.Tag` value is expected.
    size_of,

    /// Use `.splat` when a `std.zig.BuiltinFn.Tag` value is expected.
    splat,

    /// Use `.reduce` when a `std.zig.BuiltinFn.Tag` value is expected.
    reduce,

    /// Use `.src` when a `std.zig.BuiltinFn.Tag` value is expected.
    src,

    /// Use `.sqrt` when a `std.zig.BuiltinFn.Tag` value is expected.
    sqrt,

    /// Use `.sin` when a `std.zig.BuiltinFn.Tag` value is expected.
    sin,

    /// Use `.cos` when a `std.zig.BuiltinFn.Tag` value is expected.
    cos,

    /// Use `.tan` when a `std.zig.BuiltinFn.Tag` value is expected.
    tan,

    /// Use `.exp` when a `std.zig.BuiltinFn.Tag` value is expected.
    exp,

    /// Use `.exp2` when a `std.zig.BuiltinFn.Tag` value is expected.
    exp2,

    /// Use `.log` when a `std.zig.BuiltinFn.Tag` value is expected.
    log,

    /// Use `.log2` when a `std.zig.BuiltinFn.Tag` value is expected.
    log2,

    /// Use `.log10` when a `std.zig.BuiltinFn.Tag` value is expected.
    log10,

    /// Use `.abs` when a `std.zig.BuiltinFn.Tag` value is expected.
    abs,

    /// Use `.floor` when a `std.zig.BuiltinFn.Tag` value is expected.
    floor,

    /// Use `.ceil` when a `std.zig.BuiltinFn.Tag` value is expected.
    ceil,

    /// Use `.trunc` when a `std.zig.BuiltinFn.Tag` value is expected.
    trunc,

    /// Use `.round` when a `std.zig.BuiltinFn.Tag` value is expected.
    round,

    /// Use `.sub_with_overflow` when a `std.zig.BuiltinFn.Tag` value is expected.
    sub_with_overflow,

    /// Use `.tag_name` when a `std.zig.BuiltinFn.Tag` value is expected.
    tag_name,

    /// Use `.This` when a `std.zig.BuiltinFn.Tag` value is expected.
    This,

    /// Use `.trap` when a `std.zig.BuiltinFn.Tag` value is expected.
    trap,

    /// Use `.truncate` when a `std.zig.BuiltinFn.Tag` value is expected.
    truncate,

    /// Use `.EnumLiteral` when a `std.zig.BuiltinFn.Tag` value is expected.
    EnumLiteral,

    /// Use `.Int` when a `std.zig.BuiltinFn.Tag` value is expected.
    Int,

    /// Use `.Tuple` when a `std.zig.BuiltinFn.Tag` value is expected.
    Tuple,

    /// Use `.Pointer` when a `std.zig.BuiltinFn.Tag` value is expected.
    Pointer,

    /// Use `.Fn` when a `std.zig.BuiltinFn.Tag` value is expected.
    Fn,

    /// Use `.Struct` when a `std.zig.BuiltinFn.Tag` value is expected.
    Struct,

    /// Use `.Union` when a `std.zig.BuiltinFn.Tag` value is expected.
    Union,

    /// Use `.Enum` when a `std.zig.BuiltinFn.Tag` value is expected.
    Enum,

    /// Use `.SpirvType` when a `std.zig.BuiltinFn.Tag` value is expected.
    SpirvType,

    /// Use `.type_info` when a `std.zig.BuiltinFn.Tag` value is expected.
    type_info,

    /// Use `.type_name` when a `std.zig.BuiltinFn.Tag` value is expected.
    type_name,

    /// Use `.TypeOf` when a `std.zig.BuiltinFn.Tag` value is expected.
    TypeOf,

    /// Use `.union_init` when a `std.zig.BuiltinFn.Tag` value is expected.
    union_init,

    /// Use `.Vector` when a `std.zig.BuiltinFn.Tag` value is expected.
    Vector,

    /// Use `.volatile_cast` when a `std.zig.BuiltinFn.Tag` value is expected.
    volatile_cast,

    /// Use `.work_item_id` when a `std.zig.BuiltinFn.Tag` value is expected.
    work_item_id,

    /// Use `.work_group_size` when a `std.zig.BuiltinFn.Tag` value is expected.
    work_group_size,

    /// Use `.work_group_id` when a `std.zig.BuiltinFn.Tag` value is expected.
    work_group_id,
  };

  /// The `std.zig.BuiltinFn.EvalToError` enum in `std.zig.BuiltinFn`.
  pub const EvalToError = enum {

    /// The builtin cannot possibly evaluate to an error.
    never,

    /// The builtin will always evaluate to an error.
    always,

    /// The builtin may or may not evaluate to an error depending on the parameters.
    maybe,
  };

  /// Use `std.zig.BuiltinFn.list` from `std.zig.BuiltinFn`. See `BuiltinFn.zig` for the target-specific definition.
  pub const list = undefined;
};
