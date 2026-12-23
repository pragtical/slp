const std = @import("std");

/// Zig Intermediate Representation.
///
/// Astgen.zig converts AST nodes to these untyped IR instructions. Next,
/// Sema.zig processes these into AIR.
/// The minimum amount of information needed to represent a list of ZIR instructions.
/// Once this structure is completed, it can be used to generate AIR, followed by
/// machine code, without any memory access into the AST tree token list, node list,
/// or source bytes. Exceptions include:
///  * Compile errors, which may need to reach into these data structures to
///    create a useful report.
///  * In the future, possibly inline assembly, which needs to get parsed and
///    handled by the codegen backend, and errors reported there. However for now,
///    inline assembly is not an exception.
pub const Zir = struct {

  /// The data stored at byte offset 0 when ZIR is stored in a file.
  pub const Header = struct {

    /// Field of `std.zig.Zir.Header` with type `u32`.
    instructions_len: u32,

    /// Field of `std.zig.Zir.Header` with type `u32`.
    string_bytes_len: u32,

    /// Field of `std.zig.Zir.Header` with type `u32`.
    extra_len: u32,

    /// We could leave this as padding, however it triggers a Valgrind warning because
    /// we read and write undefined bytes to the file system. This is harmless, but
    /// it's essentially free to have a zero field here and makes the warning go away,
    /// making it more likely that following Valgrind warnings will be taken seriously.
    unused: u32,

    /// Field of `std.zig.Zir.Header` with type `Io.File.INode`.
    stat_inode: Io.File.INode,

    /// Field of `std.zig.Zir.Header` with type `u64`.
    stat_size: u64,

    /// Field of `std.zig.Zir.Header` with type `i128`.
    stat_mtime: i128,
  };

  /// The `std.zig.Zir.ExtraIndex` enum in `std.zig.Zir`.
  pub const ExtraIndex = enum {

    /// If this is 0, no compile errors. Otherwise there is a `CompileErrors`
    /// payload at this index.
    compile_errors,

    /// If this is 0, this file contains no imports. Otherwise there is a `Imports`
    /// payload at this index.
    imports,
  };

  /// Returns the requested data, as well as the new index which is at the start of the
  /// trailers for the object.
  pub fn extraData(code: Zir, comptime T: type, index: usize) ExtraData(T) { unreachable; }

  /// The `std.zig.Zir.NullTerminatedString` enum in `std.zig.Zir`.
  pub const NullTerminatedString = enum {

    /// Use `.empty` when a `std.zig.Zir.NullTerminatedString` value is expected.
    empty,
  };

  /// Given an index into `string_bytes` returns the null-terminated string found there.
  pub fn nullTerminatedString(code: Zir, index: NullTerminatedString) [:0]const u8 { unreachable; }

  /// Call `std.zig.Zir.refSlice(code: Zir, start: usize, len: usize)`. The result type is `[]Inst.Ref`.
  pub fn refSlice(code: Zir, start: usize, len: usize) []Inst.Ref { unreachable; }

  /// Call `std.zig.Zir.bodySlice(zir: Zir, start: usize, len: usize)`. The result type is `[]Inst.Index`.
  pub fn bodySlice(zir: Zir, start: usize, len: usize) []Inst.Index { unreachable; }

  /// Call `std.zig.Zir.hasCompileErrors(code: Zir)`. The result type is `bool`.
  pub fn hasCompileErrors(code: Zir) bool { unreachable; }

  /// Call `std.zig.Zir.loweringFailed(code: Zir)`. The result type is `bool`.
  pub fn loweringFailed(code: Zir) bool { unreachable; }

  /// Call `std.zig.Zir.deinit(code: *Zir, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(code: *Zir, gpa: Allocator) void { unreachable; }

  /// These are untyped instructions generated from an Abstract Syntax Tree.
  /// The data here is immutable because it is possible to have multiple
  /// analyses on the same ZIR happening at the same time.
  pub const Inst = struct {

    /// Field of `std.zig.Zir.Inst` with type `Tag`.
    tag: Tag,

    /// Field of `std.zig.Zir.Inst` with type `Data`.
    data: Data,

    /// These names are used directly as the instruction names in the text format.
    /// See `data_field_map` for a list of which `Data` fields are used by each `Tag`.
    pub const Tag = enum {

      /// Arithmetic addition, asserts no integer overflow.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      add,

      /// Twos complement wrapping integer addition.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      addwrap,

      /// Saturating addition.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      add_sat,

      /// The same as `add` except no safety check.
      add_unsafe,

      /// Arithmetic subtraction. Asserts no integer overflow.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      sub,

      /// Twos complement wrapping integer subtraction.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      subwrap,

      /// Saturating subtraction.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      sub_sat,

      /// Arithmetic multiplication. Asserts no integer overflow.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      mul,

      /// Twos complement wrapping integer multiplication.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      mulwrap,

      /// Saturating multiplication.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      mul_sat,

      /// Implements the `@divExact` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      div_exact,

      /// Implements the `@divFloor` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      div_floor,

      /// Implements the `@divCeil` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      div_ceil,

      /// Implements the `@divTrunc` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      div_trunc,

      /// Implements the `@mod` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      mod,

      /// Implements the `@rem` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      rem,

      /// Ambiguously remainder division or modulus. If the computation would possibly have
      /// a different value depending on whether the operation is remainder division or modulus,
      /// a compile error is emitted. Otherwise the computation is performed.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      mod_rem,

      /// Integer shift-left. Zeroes are shifted in from the right hand side.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      shl,

      /// Implements the `@shlExact` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      shl_exact,

      /// Saturating shift-left.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      shl_sat,

      /// Integer shift-right. Arithmetic or logical depending on the signedness of
      /// the integer type.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      shr,

      /// Implements the `@shrExact` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      shr_exact,

      /// Declares a parameter of the current function. Used for:
      /// * debug info
      /// * checking shadowing against declarations in the current namespace
      /// * parameter type expressions referencing other parameters
      /// These occur in the block outside a function body (the same block as
      /// contains the func instruction).
      /// Uses the `pl_tok` field. Token is the parameter name, payload is a `Param`.
      param,

      /// Same as `param` except the parameter is marked comptime.
      param_comptime,

      /// Same as `param` except the parameter is marked anytype.
      /// Uses the `str_tok` field. Token is the parameter name. String is the parameter name.
      param_anytype,

      /// Same as `param` except the parameter is marked both comptime and anytype.
      /// Uses the `str_tok` field. Token is the parameter name. String is the parameter name.
      param_anytype_comptime,

      /// Array concatenation. `a ++ b`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      array_cat,

      /// `[N]T` syntax. No source location provided.
      /// Uses the `pl_node` union field. Payload is `Bin`. lhs is length, rhs is element type.
      array_type,

      /// `[N:S]T` syntax. Source location is the array type expression node.
      /// Uses the `pl_node` union field. Payload is `ArrayTypeSentinel`.
      array_type_sentinel,

      /// `@Int` builtin.
      /// Uses the `pl_node` union field with `Bin` payload.
      /// lhs is signedness, rhs is bit count.
      reify_int,

      /// `@Vector` builtin.
      /// Uses the `pl_node` union field with `Bin` payload.
      /// lhs is length, rhs is element type.
      vector_type,

      /// Given a pointer type, returns its element type. Reaches through any optional or error
      /// union types wrapping the pointer. Asserts that the underlying type is a pointer type.
      /// Returns generic poison if the element type is `anyopaque`.
      /// Uses the `un_node` field.
      elem_type,

      /// Given an indexable pointer (slice, many-ptr, single-ptr-to-array), returns its
      /// element type. Emits a compile error if the type is not an indexable pointer.
      /// Uses the `un_node` field.
      indexable_ptr_elem_type,

      /// Given a vector or array type, strips off any error unions or
      /// optionals layered on top and returns its element type.
      ///
      /// `!?[N]T` -> `T`
      ///
      /// Uses the `un_node` field.
      splat_op_result_ty,

      /// Given a type, strips away any error unions or optionals stacked
      /// on top, validates it for usage with `@fromBackingInt` and returns
      /// its backing integer type.
      ///
      /// `E!?enum(T) { _ }` -> `T`
      ///
      /// Uses the `un_node` field.
      from_backing_int_arg_ty,

      /// Given a pointer to an indexable object, returns the len property. This is
      /// used by for loops. This instruction also emits a for-loop specific compile
      /// error if the indexable object is not indexable.
      /// Uses the `un_node` field. The AST node is the for loop node.
      indexable_ptr_len,

      /// Create a `anyframe->T` type.
      /// Uses the `un_node` field.
      anyframe_type,

      /// Type coercion to the function's return type.
      /// Uses the `pl_node` field. Payload is `As`. AST node could be many things.
      as_node,

      /// Same as `as_node` but ignores runtime to comptime int error.
      as_shift_operand,

      /// Bitwise AND. `&`
      bit_and,

      /// Reinterpret the memory representation of a value as a different type.
      /// Uses the pl_node field with payload `Bin`.
      bitcast,

      /// Bitwise NOT. `~`
      /// Uses `un_node`.
      bit_not,

      /// Bitwise OR. `|`
      bit_or,

      /// A labeled block of code, which can return a value.
      /// Uses the `pl_node` union field. Payload is `Block`.
      block,

      /// Like `block`, but forces full evaluation of its contents at compile-time.
      /// Exited with `break_inline`.
      /// Uses the `pl_node` union field. Payload is `BlockComptime`.
      block_comptime,

      /// A list of instructions which are analyzed in the parent context, without
      /// generating a runtime block. Must terminate with an "inline" variant of
      /// a noreturn instruction.
      /// Uses the `pl_node` union field. Payload is `Block`.
      block_inline,

      /// This instruction may only ever appear in the list of declarations for a
      /// namespace type, e.g. within a `struct_decl` instruction. It represents a
      /// single source declaration (`const`/`var`/`fn`), containing the name,
      /// attributes, type, and value of the declaration.
      /// Uses the `declaration` union field. Payload is `Declaration`.
      declaration,

      /// Implements `suspend {...}`.
      /// Uses the `pl_node` union field. Payload is `Block`.
      suspend_block,

      /// Boolean NOT. See also `bit_not`.
      /// Uses the `un_node` field.
      bool_not,

      /// Short-circuiting boolean `and`. `lhs` is a boolean `Ref` and the other operand
      /// is a block, which is evaluated if `lhs` is `true`.
      /// Uses the `pl_node` union field. Payload is `BoolBr`.
      bool_br_and,

      /// Short-circuiting boolean `or`. `lhs` is a boolean `Ref` and the other operand
      /// is a block, which is evaluated if `lhs` is `false`.
      /// Uses the `pl_node` union field. Payload is `BoolBr`.
      bool_br_or,

      /// Return a value from a block. This instruction is used as the terminator
      /// of a `block_inline`. It allows using the return value from `Sema.analyzeBody`.
      /// This instruction may also be used when it is known that there is only one
      /// break instruction in a block, and the target block is the parent.
      /// Uses the `break` union field.
      break_inline,

      /// Branch from within a switch case to the case specified by the operand.
      /// Uses the `break` union field. `block_inst` refers to a `switch_block`/
      /// `switch_block_ref`/`switch_block_err_union`.
      switch_continue,

      /// Checks that comptime control flow does not happen inside a runtime block.
      /// Uses the `un_node` union field.
      check_comptime_control_flow,

      /// Function call.
      /// Uses the `pl_node` union field with payload `Call`.
      /// AST node is the function call.
      call,

      /// Function call using `a.b()` syntax.
      /// Uses the named field as the callee. If there is no such field, searches in the type for
      /// a decl matching the field name. The decl is resolved and we ensure that it's a function
      /// which can accept the object as the first parameter, with one pointer fixup. This
      /// function is then used as the callee, with the object as an implicit first parameter.
      /// Uses the `pl_node` union field with payload `FieldCall`.
      /// AST node is the function call.
      field_call,

      /// Implements the `@call` builtin.
      /// Uses the `pl_node` union field with payload `BuiltinCall`.
      /// AST node is the builtin call.
      builtin_call,

      /// `<`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_lt,

      /// `<=`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_lte,

      /// `==`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_eq,

      /// `>=`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_gte,

      /// `>`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_gt,

      /// `!=`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      cmp_neq,

      /// Conditional branch. Splits control flow based on a boolean condition value.
      /// Uses the `pl_node` union field. AST node is an if, while, for, etc.
      /// Payload is `CondBr`.
      condbr,

      /// Same as `condbr`, except the condition is coerced to a comptime value, and
      /// only the taken branch is analyzed. The then block and else block must
      /// terminate with an "inline" variant of a noreturn instruction.
      condbr_inline,

      /// Same as `try` except the operand is a pointer and the result is a pointer.
      try_ptr,

      /// An error set type definition. Contains a list of field names.
      /// Uses the `pl_node` union field. Payload is `ErrorSetDecl`.
      error_set_decl,

      /// Declares the beginning of a statement. Used for debug info.
      /// Uses the `dbg_stmt` union field. The line and column are offset
      /// from the parent declaration.
      dbg_stmt,

      /// Marks a variable declaration. Used for debug info.
      /// Uses the `str_op` union field. The string is the local variable name,
      /// and the operand is the pointer to the variable's location. The local
      /// may be a const or a var.
      dbg_var_ptr,

      /// Same as `dbg_var_ptr` but the local is always a const and the operand
      /// is the local's value.
      dbg_var_val,

      /// Uses a name to identify a Decl and takes a pointer to it.
      ///
      /// Uses the `str_tok` union field.
      decl_ref,

      /// Uses a name to identify a Decl and uses it as a value.
      /// Uses the `str_tok` union field.
      decl_val,

      /// Load the value from a pointer. Assumes `x.*` syntax.
      /// Uses `un_node` field. AST node is the `x.*` syntax.
      load,

      /// Arithmetic division. Asserts no integer overflow.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      div,

      /// Given a pointer to an array, slice, or pointer, returns a pointer to the element at
      /// the provided index.
      /// Uses the `pl_node` union field. AST node is a[b] syntax. Payload is `Bin`.
      elem_ptr_node,

      /// Same as `elem_ptr_node` but used only for for loop.
      /// Uses the `pl_node` union field. AST node is the condition of a for loop.
      /// Payload is `Bin`.
      /// No OOB safety check is emitted.
      elem_ptr,

      /// Given a pointer to an array, slice, or pointer, loads the element
      /// at the provided index.
      ///
      /// Uses the `pl_node` union field. AST node is a[b] syntax. Payload is `Bin`.
      elem_ptr_load,

      /// Given an array, slice, or pointer, returns the element at the
      /// provided index.
      ///
      /// Uses the `pl_node` union field. AST node is the condition of a for
      /// loop. Payload is `Bin`.
      ///
      /// No OOB safety check is emitted.
      elem_val,

      /// Same as `elem_val` but takes the index as an immediate value.
      /// No OOB safety check is emitted. A prior instruction must validate this operation.
      /// Uses the `elem_val_imm` union field.
      elem_val_imm,

      /// Emits a compile error if the operand is not `void`.
      /// Uses the `un_node` field.
      ensure_result_used,

      /// Emits a compile error if an error is ignored.
      /// Uses the `un_node` field.
      ensure_result_non_error,

      /// Emits a compile error error union payload is not void.
      ensure_err_union_payload_void,

      /// Create a `E!T` type.
      /// Uses the `pl_node` field with `Bin` payload.
      error_union_type,

      /// `error.Foo` syntax. Uses the `str_tok` field of the Data union.
      error_value,

      /// Given a pointer to a struct or object that contains virtual fields, returns a pointer
      /// to the named field. The field name is stored in string_bytes. Used by a.b syntax.
      /// Uses `pl_node` field. The AST node is the a.b syntax. Payload is Field.
      field_ptr,

      /// Given a pointer to a struct or object that contains virtual fields, loads from the
      /// named field.
      ///
      /// The field name is stored in string_bytes. Used by a.b syntax.
      ///
      /// This instruction also accepts a pointer.
      ///
      /// Uses `pl_node` field. The AST node is the a.b syntax. Payload is Field.
      field_ptr_load,

      /// Given a pointer to a struct or object that contains virtual fields, returns a pointer
      /// to the named field. The field name is a comptime instruction. Used by @field.
      /// Uses `pl_node` field. The AST node is the builtin call. Payload is FieldNamed.
      field_ptr_named,

      /// Given a pointer to a struct or object that contains virtual fields,
      /// loads from the named field.
      ///
      /// The field name is a comptime instruction. Used by @field.
      ///
      /// Uses `pl_node` field. The AST node is the builtin call. Payload is FieldNamed.
      field_ptr_named_load,

      /// Returns a function type, or a function instance, depending on whether
      /// the body_len is 0. Calling convention is auto.
      /// Uses the `pl_node` union field. `payload_index` points to a `Func`.
      func,

      /// Same as `func` but has an inferred error set.
      func_inferred,

      /// Represents a function declaration or function prototype, depending on
      /// whether body_len is 0.
      /// Uses the `pl_node` union field. `payload_index` points to a `FuncFancy`.
      func_fancy,

      /// Implements the `@import` builtin.
      /// Uses the `pl_tok` field.
      import,

      /// Integer literal that fits in a u64. Uses the `int` union field.
      int,

      /// Arbitrary sized integer literal. Uses the `str` union field.
      int_big,

      /// A float literal that fits in a f64. Uses the float union value.
      float,

      /// A float literal that fits in a f128. Uses the `pl_node` union value.
      /// Payload is `Float128`.
      float128,

      /// Make an integer type out of signedness and bit count.
      /// Payload is `int_type`
      int_type,

      /// Return a boolean false if an optional is null. `x != null`
      /// Uses the `un_node` field.
      is_non_null,

      /// Return a boolean false if an optional is null. `x.* != null`
      /// Uses the `un_node` field.
      is_non_null_ptr,

      /// Return a boolean false if value is an error
      /// Uses the `un_node` field.
      is_non_err,

      /// Return a boolean false if dereferenced pointer is an error
      /// Uses the `un_node` field.
      is_non_err_ptr,

      /// Same as `is_non_er` but doesn't validate that the type can be an error.
      /// Uses the `un_node` field.
      ret_is_non_err,

      /// A labeled block of code that loops forever. At the end of the body will have either
      /// a `repeat` instruction or a `repeat_inline` instruction.
      /// Uses the `pl_node` field. The AST node is either a for loop or while loop.
      /// This ZIR instruction is needed because AIR does not (yet?) match ZIR, and Sema
      /// needs to emit more than 1 AIR block for this instruction.
      /// The payload is `Block`.
      loop,

      /// Sends runtime control flow back to the beginning of the current block.
      /// Uses the `node` field.
      repeat,

      /// Sends comptime control flow back to the beginning of the current block.
      /// Uses the `node` field.
      repeat_inline,

      /// Asserts that all the lengths provided match. Used to build a for loop.
      /// Return value is the length as a usize.
      /// Uses the `pl_node` field with payload `MultiOp`.
      /// There are two items for each AST node inside the for loop condition.
      /// If both items in a pair are `.none`, then this node is an unbounded range.
      /// If only the second item in a pair is `.none`, then the first is an indexable.
      /// Otherwise, the node is a bounded range `a..b`, with the items being `a` and `b`.
      /// Illegal behaviors:
      ///  * If all lengths are unbounded ranges (always a compile error).
      ///  * If any two lengths do not match each other.
      for_len,

      /// Merge two error sets into one, `E1 || E2`.
      /// Uses the `pl_node` field with payload `Bin`.
      merge_error_sets,

      /// Turns an R-Value into a const L-Value. In other words, it takes a value,
      /// stores it in a memory location, and returns a const single-item pointer to it.
      /// If the value is `comptime`, the memory location is global static constant data.
      /// Otherwise, the memory location is in the stack frame, local to the scope
      /// containing the instruction.
      /// Uses the `un_tok` union field.
      ref,

      /// Implements the dereference operator (`.*`). Checks that operand is a pointer
      /// that supports being directly dereferenced.
      /// Uses the `un_node` union field.
      deref,

      /// Emitted when a dereference (`.*`) with a reference result location occurs.
      /// Checks that operand is a pointer that supports being directly dereferenced
      /// and returns a single-item pointer to the dereferenced memory location.
      /// Uses the `un_node` union field.
      ref_deref,

      /// Sends control flow back to the function's callee.
      /// Includes an operand as the return value.
      /// Includes an AST node source location.
      /// Uses the `un_node` union field.
      ret_node,

      /// Sends control flow back to the function's callee.
      /// The operand is a `ret_ptr` instruction, where the return value can be found.
      /// Includes an AST node source location.
      /// Uses the `un_node` union field.
      ret_load,

      /// Sends control flow back to the function's callee.
      /// Includes an operand as the return value.
      /// Includes a token source location.
      /// Uses the `un_tok` union field.
      ret_implicit,

      /// Sends control flow back to the function's callee.
      /// The return operand is `error.foo` where `foo` is given by the string.
      /// If the current function has an inferred error set, the error given by the
      /// name is added to it.
      /// Uses the `str_tok` union field.
      ret_err_value,

      /// Obtains a pointer to the return value.
      /// Uses the `node` union field.
      ret_ptr,

      /// Obtains the return type of the in-scope function.
      /// Uses the `node` union field.
      ret_type,

      /// Create a pointer type which can have a sentinel, alignment, address space, and/or bit range.
      /// Uses the `ptr_type` union field.
      ptr_type,

      /// Slice operation `lhs[rhs..]`. No sentinel and no end offset.
      /// Returns a pointer to the subslice.
      /// Uses the `pl_node` field. AST node is the slice syntax. Payload is `SliceStart`.
      slice_start,

      /// Slice operation `array_ptr[start..end]`. No sentinel.
      /// Returns a pointer to the subslice.
      /// Uses the `pl_node` field. AST node is the slice syntax. Payload is `SliceEnd`.
      slice_end,

      /// Slice operation `array_ptr[start..end:sentinel]`.
      /// Returns a pointer to the subslice.
      /// Uses the `pl_node` field. AST node is the slice syntax. Payload is `SliceSentinel`.
      slice_sentinel,

      /// Slice operation `array_ptr[start..][0..len]`. Optional sentinel.
      /// Returns a pointer to the subslice.
      /// Uses the `pl_node` field. AST node is the slice syntax. Payload is `SliceLength`.
      slice_length,

      /// Given a value which is a pointer to the LHS of a slice operation, return the sentinel
      /// type, used as the result type of the slice sentinel (i.e. `s` in `lhs[a..b :s]`).
      /// Uses the `un_node` field. AST node is the slice syntax. Operand is `lhs`.
      slice_sentinel_ty,

      /// Same as `store` except provides a source location.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      store_node,

      /// Same as `store_node` but the type of the value being stored will be
      /// used to infer the pointer type of an `alloc_inferred`.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      store_to_inferred_ptr,

      /// String Literal. Makes an anonymous Decl and then takes a pointer to it.
      /// Uses the `str` union field.
      str,

      /// Arithmetic negation. Asserts no integer overflow.
      /// Same as sub with a lhs of 0, split into a separate instruction to save memory.
      /// Uses `un_node`.
      negate,

      /// Twos complement wrapping integer negation.
      /// Same as subwrap with a lhs of 0, split into a separate instruction to save memory.
      /// Uses `un_node`.
      negate_wrap,

      /// Returns the type of a value.
      /// Uses the `un_node` field.
      typeof,

      /// Implements `@TypeOf` for one operand.
      /// Uses the `pl_node` field. Payload is `Block`.
      typeof_builtin,

      /// Given a value, look at the type of it, which must be an integer type.
      /// Returns the integer type for the RHS of a shift operation.
      /// Uses the `un_node` field.
      typeof_log2_int_type,

      /// Bitwise XOR. `^`
      /// Uses the `pl_node` union field. Payload is `Bin`.
      xor,

      /// Create an optional type '?T'
      /// Uses the `un_node` field.
      optional_type,

      /// ?T => T with safety.
      /// Given an optional value, returns the payload value, with a safety check that
      /// the value is non-null. Used for `orelse`, `if` and `while`.
      /// Uses the `un_node` field.
      optional_payload_safe,

      /// ?T => T without safety.
      /// Given an optional value, returns the payload value. No safety checks.
      /// Uses the `un_node` field.
      optional_payload_unsafe,

      /// *?T => *T with safety.
      /// Given a pointer to an optional value, returns a pointer to the payload value,
      /// with a safety check that the value is non-null. Used for `orelse`, `if` and `while`.
      /// Uses the `un_node` field.
      optional_payload_safe_ptr,

      /// *?T => *T without safety.
      /// Given a pointer to an optional value, returns a pointer to the payload value.
      /// No safety checks.
      /// Uses the `un_node` field.
      optional_payload_unsafe_ptr,

      /// E!T => T without safety.
      /// Given an error union value, returns the payload value. No safety checks.
      /// Uses the `un_node` field.
      err_union_payload_unsafe,

      /// *E!T => *T without safety.
      /// Given a pointer to a error union value, returns a pointer to the payload value.
      /// No safety checks.
      /// Uses the `un_node` field.
      err_union_payload_unsafe_ptr,

      /// E!T => E without safety.
      /// Given an error union value, returns the error code. No safety checks.
      /// Uses the `un_node` field.
      err_union_code,

      /// *E!T => E without safety.
      /// Given a pointer to an error union value, returns the error code. No safety checks.
      /// Uses the `un_node` field.
      err_union_code_ptr,

      /// An enum literal. Uses the `str_tok` union field.
      enum_literal,

      /// A decl literal. This is similar to `field`, but unwraps error unions and optionals,
      /// and coerces the result to the given type.
      /// Uses the `pl_node` union field. Payload is `Field`.
      decl_literal,

      /// The same as `decl_literal`, but the coercion is omitted. This is used for decl literal
      /// function call syntax, i.e. `.foo()`.
      /// Uses the `pl_node` union field. Payload is `Field`.
      decl_literal_no_coerce,

      /// A switch expression. Uses the `pl_node` union field.
      /// AST node is the switch, payload is `SwitchBlock`.
      switch_block,

      /// A switch expression. Uses the `pl_node` union field.
      /// AST node is the switch, payload is `SwitchBlock`. Operand is a pointer.
      switch_block_ref,

      /// A switch on an error union:
      /// - `eu catch |err| switch (err) {...}`, AST node is the `catch`.
      /// - `if (eu) |payload| {...} else |err| {...}`, AST node is the `if`.
      /// Uses the `pl_node` union field. Payload is `SwitchBlock`.
      switch_block_err_union,

      /// Check that the operand's type is an array or tuple with the given number of elements.
      /// Uses the `pl_node` field. Payload is `ValidateDestructure`.
      validate_destructure,

      /// Given a struct or union, and a field name as a Ref,
      /// returns the field type. Uses the `pl_node` field. Payload is `FieldTypeRef`.
      field_type_ref,

      /// Given a pointer, initializes all error unions and optionals in the pointee to payloads,
      /// returning the base payload pointer. For instance, converts *E!?T into a valid *T
      /// (clobbering any existing error or null value).
      /// Uses the `un_node` field.
      opt_eu_base_ptr_init,

      /// Coerce a given value such that when a reference is taken, the resulting pointer will be
      /// coercible to the given type. For instance, given a value of type 'u32' and the pointer
      /// type '*u64', coerces the value to a 'u64'. Asserts that the type is a pointer type.
      /// Uses the `pl_node` field. Payload is `Bin`.
      /// LHS is the pointer type, RHS is the value.
      coerce_ptr_elem_ty,

      /// Given a type, validate that it is a pointer type suitable for return from the address-of
      /// operator. Emit a compile error if not.
      /// Uses the `un_tok` union field. Token is the `&` operator. Operand is the type.
      validate_ref_ty,

      /// Given a value, check whether it is a valid local constant in this scope.
      /// In a runtime scope, this is always a nop.
      /// In a comptime scope, raises a compile error if the value is runtime-known.
      /// Result is always void.
      /// Uses the `un_node` union field. Node is the initializer. Operand is the initializer value.
      validate_const,

      /// A struct literal with a specified explicit type, with no fields.
      /// Uses the `un_node` field.
      struct_init_empty,

      /// An anonymous struct literal with a known result type, with no fields.
      /// Uses the `un_node` field.
      struct_init_empty_result,

      /// An anonymous struct literal with no fields, returned by reference, with a known result
      /// type for the pointer. Asserts that the type is a pointer.
      /// Uses the `un_node` field.
      struct_init_empty_ref_result,

      /// Struct initialization without a type. Creates a value of an anonymous struct type.
      /// Uses the `pl_node` field. Payload is `StructInitAnon`.
      struct_init_anon,

      /// Finalizes a typed struct or union initialization, performs validation, and returns the
      /// struct or union value. The given type must be validated prior to this instruction, using
      /// `validate_struct_init_ty` or `validate_struct_init_result_ty`. If the given type is
      /// generic poison, this is downgraded to an anonymous initialization.
      /// Uses the `pl_node` field. Payload is `StructInit`.
      struct_init,

      /// Struct initialization syntax, make the result a pointer. Equivalent to `struct_init`
      /// followed by `ref` - this ZIR tag exists as an optimization for a common pattern.
      /// Uses the `pl_node` field. Payload is `StructInit`.
      struct_init_ref,

      /// Checks that the type supports struct init syntax. Always returns void.
      /// Uses the `un_node` field.
      validate_struct_init_ty,

      /// Like `validate_struct_init_ty`, but additionally accepts types which structs coerce to.
      /// Used on the known result type of a struct init expression. Always returns void.
      /// Uses the `un_node` field.
      validate_struct_init_result_ty,

      /// Given a set of `struct_init_field_ptr` instructions, assumes they are all part of a
      /// struct initialization expression, and emits compile errors for duplicate fields as well
      /// as missing fields, if applicable.
      /// This instruction asserts that there is at least one struct_init_field_ptr instruction,
      /// because it must use one of them to find out the struct type.
      /// Uses the `pl_node` field. Payload is `Block`.
      validate_ptr_struct_init,

      /// Given a type being used for a struct initialization expression, returns the type of the
      /// field with the given name.
      /// Uses the `pl_node` field. Payload is `FieldType`.
      struct_init_field_type,

      /// Given a pointer being used as the result pointer of a struct initialization expression,
      /// return a pointer to the field of the given name.
      /// Uses the `pl_node` field. The AST node is the field initializer. Payload is Field.
      struct_init_field_ptr,

      /// Array initialization without a type. Creates a value of a tuple type.
      /// Uses the `pl_node` field. Payload is `MultiOp`.
      array_init_anon,

      /// Array initialization syntax with a known type. The given type must be validated prior to
      /// this instruction, using some `validate_array_init_*_ty` instruction.
      /// Uses the `pl_node` field. Payload is `MultiOp`, where the first operand is the type.
      array_init,

      /// Array initialization syntax, make the result a pointer. Equivalent to `array_init`
      /// followed by `ref`- this ZIR tag exists as an optimization for a common pattern.
      /// Uses the `pl_node` field. Payload is `MultiOp`, where the first operand is the type.
      array_init_ref,

      /// Checks that the type supports array init syntax. Always returns void.
      /// Uses the `pl_node` field. Payload is `ArrayInit`.
      validate_array_init_ty,

      /// Like `validate_array_init_ty`, but additionally accepts types which arrays coerce to.
      /// Used on the known result type of an array init expression. Always returns void.
      /// Uses the `pl_node` field. Payload is `ArrayInit`.
      validate_array_init_result_ty,

      /// Given a pointer or slice type and an element count, return the expected type of an array
      /// initializer such that a pointer to the initializer has the given pointer type, checking
      /// that this type supports array init syntax and emitting a compile error if not. Preserves
      /// error union and optional wrappers on the array type, if any.
      /// Asserts that the given type is a pointer or slice type.
      /// Uses the `pl_node` field. Payload is `ArrayInitRefTy`.
      validate_array_init_ref_ty,

      /// Given a set of `array_init_elem_ptr` instructions, assumes they are all part of an array
      /// initialization expression, and emits a compile error if the number of elements does not
      /// match the array type.
      /// This instruction asserts that there is at least one `array_init_elem_ptr` instruction,
      /// because it must use one of them to find out the array type.
      /// Uses the `pl_node` field. Payload is `Block`.
      validate_ptr_array_init,

      /// Given a type being used for an array initialization expression, returns the type of the
      /// element at the given index.
      /// Uses the `bin` union field. lhs is the indexable type, rhs is the index.
      array_init_elem_type,

      /// Given a pointer being used as the result pointer of an array initialization expression,
      /// return a pointer to the element at the given index.
      /// Uses the `pl_node` union field. AST node is an element inside array initialization
      /// syntax. Payload is `ElemPtrImm`.
      array_init_elem_ptr,

      /// Implements the `@unionInit` builtin.
      /// Uses the `pl_node` field. Payload is `UnionInit`.
      union_init,

      /// Implements the `@typeInfo` builtin. Uses `un_node`.
      type_info,

      /// Implements the `@sizeOf` builtin. Uses `un_node`.
      size_of,

      /// Implements the `@bitSizeOf` builtin. Uses `un_node`.
      bit_size_of,

      /// Implement builtin `@intFromPtr`. Uses `un_node`.
      /// Convert a pointer to a `usize` integer.
      int_from_ptr,

      /// Emit an error message and fail compilation.
      /// Uses the `un_node` field.
      compile_error,

      /// Changes the maximum number of backwards branches that compile-time
      /// code execution can use before giving up and making a compile error.
      /// Uses the `un_node` union field.
      set_eval_branch_quota,

      /// Converts an enum value into an integer. Resulting type will be the tag type
      /// of the enum. Uses `un_node`.
      int_from_enum,

      /// Implements the `@backingInt` builtin.
      /// Uses `un_node`.
      backing_int,

      /// Implement builtin `@alignOf`. Uses `un_node`.
      align_of,

      /// Implement builtin `@intFromBool`. Uses `un_node`.
      int_from_bool,

      /// Implement builtin `@embedFile`. Uses `un_node`.
      embed_file,

      /// Implement builtin `@errorName`. Uses `un_node`.
      error_name,

      /// Implement builtin `@panic`. Uses `un_node`.
      panic,

      /// Implements `@trap`.
      /// Uses the `node` field.
      trap,

      /// Implement builtin `@setRuntimeSafety`. Uses `un_node`.
      set_runtime_safety,

      /// Implement builtin `@sqrt`. Uses `un_node`.
      sqrt,

      /// Implement builtin `@sin`. Uses `un_node`.
      sin,

      /// Implement builtin `@cos`. Uses `un_node`.
      cos,

      /// Implement builtin `@tan`. Uses `un_node`.
      tan,

      /// Implement builtin `@exp`. Uses `un_node`.
      exp,

      /// Implement builtin `@exp2`. Uses `un_node`.
      exp2,

      /// Implement builtin `@log`. Uses `un_node`.
      log,

      /// Implement builtin `@log2`. Uses `un_node`.
      log2,

      /// Implement builtin `@log10`. Uses `un_node`.
      log10,

      /// Implement builtin `@abs`. Uses `un_node`.
      abs,

      /// Implement builtin `@floor`. Uses `un_node`.
      floor,

      /// Implement builtin `@ceil`. Uses `un_node`.
      ceil,

      /// Implement builtin `@trunc`. Uses `un_node`.
      trunc,

      /// Implement builtin `@round`. Uses `un_node`.
      round,

      /// Implement builtin `@tagName`. Uses `un_node`.
      tag_name,

      /// Implement builtin `@typeName`. Uses `un_node`.
      type_name,

      /// Implement builtin `@Frame`. Uses `un_node`.
      frame_type,

      /// Implements the `@intFromFloat` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      int_from_float,

      /// Implements the `@floatFromInt` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      float_from_int,

      /// Implements the `@ptrFromInt` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      ptr_from_int,

      /// Converts an integer into an enum value.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      enum_from_int,

      /// Implements the `@fromBackingInt` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      from_backing_int,

      /// Convert a larger float type to any other float type, possibly causing
      /// a loss of precision.
      /// Uses the `pl_node` field. AST is the `@floatCast` syntax.
      /// Payload is `Bin` with lhs as the dest type, rhs the operand.
      float_cast,

      /// Implements the `@intCast` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      /// Convert an integer value to another integer type, asserting that the destination type
      /// can hold the same mathematical value.
      int_cast,

      /// Implements the `@ptrCast` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      /// Not every `@ptrCast` will correspond to this instruction - see also
      /// `ptr_cast_full` in `Extended`.
      ptr_cast,

      /// Implements the `@truncate` builtin.
      /// Uses `pl_node` with payload `Bin`. `lhs` is dest type, `rhs` is operand.
      truncate,

      /// Implements the `@hasDecl` builtin.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      has_decl,

      /// Implements the `@hasField` builtin.
      /// Uses the `pl_node` union field. Payload is `Bin`.
      has_field,

      /// Implements the `@clz` builtin. Uses the `un_node` union field.
      clz,

      /// Implements the `@ctz` builtin. Uses the `un_node` union field.
      ctz,

      /// Implements the `@popCount` builtin. Uses the `un_node` union field.
      pop_count,

      /// Implements the `@byteSwap` builtin. Uses the `un_node` union field.
      byte_swap,

      /// Implements the `@bitReverse` builtin. Uses the `un_node` union field.
      bit_reverse,

      /// Implements the `@bitOffsetOf` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      bit_offset_of,

      /// Implements the `@offsetOf` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      offset_of,

      /// Implements the `@splat` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      splat,

      /// Implements the `@reduce` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      reduce,

      /// Implements the `@shuffle` builtin.
      /// Uses the `pl_node` union field with payload `Shuffle`.
      shuffle,

      /// Implements the `@atomicLoad` builtin.
      /// Uses the `pl_node` union field with payload `AtomicLoad`.
      atomic_load,

      /// Implements the `@atomicRmw` builtin.
      /// Uses the `pl_node` union field with payload `AtomicRmw`.
      atomic_rmw,

      /// Implements the `@atomicStore` builtin.
      /// Uses the `pl_node` union field with payload `AtomicStore`.
      atomic_store,

      /// Implements the `@mulAdd` builtin.
      /// Uses the `pl_node` union field with payload `MulAdd`.
      /// The addend communicates the type of the builtin.
      /// The mulends need to be coerced to the same type.
      mul_add,

      /// Implements the `@memcpy` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      memcpy,

      /// Implements the `@memmove` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      memmove,

      /// Implements the `@memset` builtin.
      /// Uses the `pl_node` union field with payload `Bin`.
      memset,

      /// Implements the `@min` builtin for 2 args.
      /// Uses the `pl_node` union field with payload `Bin`
      min,

      /// Implements the `@max` builtin for 2 args.
      /// Uses the `pl_node` union field with payload `Bin`
      max,

      /// Allocates stack local memory.
      /// Uses the `un_node` union field. The operand is the type of the allocated object.
      /// The node source location points to a var decl node.
      /// A `make_ptr_const` instruction should be used once the value has
      /// been stored to the allocation. To ensure comptime value detection
      /// functions, there are some restrictions on how this pointer should be
      /// used prior to the `make_ptr_const` instruction: no pointer derived
      /// from this `alloc` may be returned from a block or stored to another
      /// address. In other words, it must be trivial to determine whether any
      /// given pointer derives from this one.
      alloc,

      /// Same as `alloc` except mutable. As such, `make_ptr_const` need not be used,
      /// and there are no restrictions on the usage of the pointer.
      alloc_mut,

      /// Allocates comptime-mutable memory.
      /// Uses the `un_node` union field. The operand is the type of the allocated object.
      /// The node source location points to a var decl node.
      alloc_comptime_mut,

      /// Same as `alloc` except the type is inferred.
      /// Uses the `node` union field.
      alloc_inferred,

      /// Same as `alloc_inferred` except mutable.
      alloc_inferred_mut,

      /// Allocates comptime const memory.
      /// Uses the `node` union field. The type of the allocated object is inferred.
      /// The node source location points to a var decl node.
      alloc_inferred_comptime,

      /// Same as `alloc_comptime_mut` except the type is inferred.
      alloc_inferred_comptime_mut,

      /// Each `store_to_inferred_ptr` puts the type of the stored value into a set,
      /// and then `resolve_inferred_alloc` triggers peer type resolution on the set.
      /// The operand is a `alloc_inferred` or `alloc_inferred_mut` instruction, which
      /// is the allocation that needs to have its type inferred.
      /// Results in the final resolved pointer. The `alloc_inferred[_comptime][_mut]`
      /// instruction should never be referred to after this instruction.
      /// Uses the `un_node` field. The AST node is the var decl.
      resolve_inferred_alloc,

      /// Turns a pointer coming from an `alloc` or `Extended.alloc` into a constant
      /// version of the same pointer. For inferred allocations this is instead implicitly
      /// handled by the `resolve_inferred_alloc` instruction.
      /// Uses the `un_node` union field.
      make_ptr_const,

      /// Requests that Sema update the saved error return trace index for the enclosing
      /// block, if the operand is .none or of an error/error-union type.
      /// Uses the `save_err_ret_index` field.
      save_err_ret_index,

      /// Specialized form of `Extended.restore_err_ret_index`.
      /// Unconditionally restores the error return index to its last saved state
      /// in the block referred to by `operand`. If `operand` is `none`, restores
      /// to the point of function entry.
      /// Uses the `un_node` field.
      restore_err_ret_index_unconditional,

      /// Specialized form of `Extended.restore_err_ret_index`.
      /// Restores the error return index to its state at the entry of
      /// the current function conditional on `operand` being a non-error.
      /// If `operand` is `none`, restores unconditionally.
      /// Uses the `un_node` field.
      restore_err_ret_index_fn_entry,

      /// The ZIR instruction tag is one of the `Extended` ones.
      /// Uses the `extended` union field.
      extended,

      /// Returns whether the instruction is one of the control flow "noreturn" types.
      /// Function calls do not count.
      pub fn isNoReturn(tag: Tag) bool { unreachable; }

      /// AstGen uses this to find out if `Ref.void_value` should be used in place
      /// of the result of a given instruction. This allows Sema to forego adding
      /// the instruction to the map after analysis.
      pub fn isAlwaysVoid(tag: Tag, data: Data) bool { unreachable; }

      /// Used by debug safety-checking code.
      pub const data_tags = undefined;
    };

    /// Rarer instructions are here; ones that do not fit in the 8-bit `Tag` enum.
    /// `noreturn` instructions may not go here; they must be part of the main `Tag` enum.
    pub const Extended = enum {

      /// A struct type definition. Contains references to ZIR instructions for
      /// the field types, defaults, and alignments.
      /// `operand` is payload index to `StructDecl`.
      /// `small` is `StructDecl.Small`.
      struct_decl,

      /// An enum type definition. Contains references to ZIR instructions for
      /// the field value expressions and optional type tag expression.
      /// `operand` is payload index to `EnumDecl`.
      /// `small` is `EnumDecl.Small`.
      enum_decl,

      /// A union type definition. Contains references to ZIR instructions for
      /// the field types and optional type tag expression.
      /// `operand` is payload index to `UnionDecl`.
      /// `small` is `UnionDecl.Small`.
      union_decl,

      /// An opaque type definition. Contains references to decls and captures.
      /// `operand` is payload index to `OpaqueDecl`.
      /// `small` is `OpaqueDecl.Small`.
      opaque_decl,

      /// A tuple type. Note that tuples are not namespace/container types.
      /// `operand` is payload index to `TupleDecl`.
      /// `small` is `fields_len: u16`.
      tuple_decl,

      /// Implements the `@This` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      this,

      /// Implements the `@returnAddress` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      ret_addr,

      /// Implements the `@src` builtin.
      /// `operand` is payload index to `LineColumn`.
      builtin_src,

      /// Implements the `@errorReturnTrace` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      error_return_trace,

      /// Implements the `@frame` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      frame,

      /// Implements the `@frameAddress` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      frame_address,

      /// Same as `alloc` from `Tag` but may contain an alignment instruction.
      /// `operand` is payload index to `AllocExtended`.
      /// `small`:
      ///  * 0b000X - has type
      ///  * 0b00X0 - has alignment
      ///  * 0b0X00 - 1=const, 0=var
      ///  * 0bX000 - is comptime
      alloc,

      /// The `@extern` builtin.
      /// `operand` is payload index to `BinNode`.
      builtin_extern,

      /// Same as `asm` except the assembly template is not a string literal but a comptime
      /// expression.
      /// The `asm_source` field of the Asm is not a null-terminated string
      /// but instead a Ref.
      asm_expr,

      /// Log compile time variables and emit an error message.
      /// `operand` is payload index to `NodeMultiOp`.
      /// `small` is `operands_len`.
      /// The AST node is the compile log builtin call.
      compile_log,

      /// The builtin `@TypeOf` which returns the type after Peer Type Resolution
      /// of one or more params.
      /// `operand` is payload index to `TypeOfPeer`.
      /// `small` is `operands_len`.
      /// The AST node is the builtin call.
      typeof_peer,

      /// Implements the `@min` builtin for more than 2 args.
      /// `operand` is payload index to `NodeMultiOp`.
      /// `small` is `operands_len`.
      /// The AST node is the builtin call.
      min_multi,

      /// Implements the `@max` builtin for more than 2 args.
      /// `operand` is payload index to `NodeMultiOp`.
      /// `small` is `operands_len`.
      /// The AST node is the builtin call.
      max_multi,

      /// Implements the `@addWithOverflow` builtin.
      /// `operand` is payload index to `BinNode`.
      /// `small` is unused.
      add_with_overflow,

      /// Implements the `@subWithOverflow` builtin.
      /// `operand` is payload index to `BinNode`.
      /// `small` is unused.
      sub_with_overflow,

      /// Implements the `@mulWithOverflow` builtin.
      /// `operand` is payload index to `BinNode`.
      /// `small` is unused.
      mul_with_overflow,

      /// Implements the `@shlWithOverflow` builtin.
      /// `operand` is payload index to `BinNode`.
      /// `small` is unused.
      shl_with_overflow,

      /// `@round`, `@floor`, `@ceil`, or `@trunc`, with a result type.
      /// `operand` is payload index to `BinNode`.
      /// `small` is a `RoundOp` representing the specific operation being performed.
      round_op,

      /// Returns the type for the operand of a rounding op.
      /// `operand` is `UnNode`.
      /// `small` is unused.
      round_op_ty,

      /// `operand` is payload index to `UnNode`.
      wasm_memory_size,

      /// `operand` is payload index to `BinNode`.
      wasm_memory_grow,

      /// The `@prefetch` builtin.
      /// `operand` is payload index to `BinNode`.
      prefetch,

      /// Implement builtin `@setFloatMode`.
      /// `operand` is payload index to `UnNode`.
      set_float_mode,

      /// Implements the `@errorCast` builtin.
      /// `operand` is payload index to `BinNode`. `lhs` is dest type, `rhs` is operand.
      error_cast,

      /// Implements `@breakpoint`.
      /// `operand` is `src_node: Ast.Node.Offset`.
      breakpoint,

      /// Implement builtin `@disableInstrumentation`. `operand` is `src_node: Ast.Node.Offset`.
      disable_instrumentation,

      /// Implement builtin `@disableIntrinsics`. `operand` is `src_node: i32`.
      disable_intrinsics,

      /// Implements the `@select` builtin.
      /// `operand` is payload index to `Select`.
      select,

      /// Implement builtin `@errToInt`.
      /// `operand` is payload index to `UnNode`.
      int_from_error,

      /// Implement builtin `@errorFromInt`.
      /// `operand` is payload index to `UnNode`.
      error_from_int,

      /// Given a comptime-known operand of type `[]const A`, returns the type `*const [operand.len]B`.
      /// The types `A` and `B` are determined from `ReifySliceArgInfo`.
      /// This instruction is used to provide result types to arguments of `@Fn`, `@Struct`, etc.
      /// `operand` is payload index to `UnNode`.
      /// `small` is a bitcast `ReifySliceArgInfo`.
      reify_slice_arg_ty,

      /// Like `reify_slice_arg_ty` for the specific case of `[]const []const u8` to `[]const TagInt`,
      /// as needed for `@Enum`.
      /// `operand` is payload index to `BinNode`. lhs is the type `TagInt`. rhs is the `[]const []const u8` value.
      /// `small` is unused.
      reify_enum_value_slice_ty,

      /// Given a comptime-known operand of type `type`, returns the type `?operand` if possible, otherwise `?noreturn`.
      /// Used for the final arg of `@Pointer` to allow reifying pointers to opaque types.
      /// `operand` is payload index to `UnNode`.
      /// `small` is unused.
      reify_pointer_sentinel_ty,

      /// Implements builtin `@Tuple`.
      /// `operand` is payload index to `UnNode`.
      reify_tuple,

      /// Implements builtin `@Pointer`.
      /// `operand` is payload index to `ReifyPointer`.
      reify_pointer,

      /// Implements builtin `@Fn`.
      /// `operand` is payload index to `ReifyFn`.
      reify_fn,

      /// Implements builtin `@Struct`.
      /// `operand` is payload index to `ReifyStruct`.
      /// `small` contains `NameStrategy`.
      reify_struct,

      /// Implements builtin `@Union`.
      /// `operand` is payload index to `ReifyUnion`.
      /// `small` contains `NameStrategy`.
      reify_union,

      /// Implements builtin `@Enum`.
      /// `operand` is payload index to `ReifyEnum`.
      /// `small` contains `NameStrategy`.
      reify_enum,

      /// Implements builtin `@SpirvType`.
      /// `operand` is payload index to `ReifyFn`.
      reify_spirv_type,

      /// Implements the `@cmpxchgStrong` and `@cmpxchgWeak` builtins.
      /// `small` 0=>weak 1=>strong
      /// `operand` is payload index to `Cmpxchg`.
      cmpxchg,

      /// Implement builtin `@cVaArg`.
      /// `operand` is payload index to `BinNode`.
      c_va_arg,

      /// Implement builtin `@cVaCopy`.
      /// `operand` is payload index to `UnNode`.
      c_va_copy,

      /// Implement builtin `@cVaEnd`.
      /// `operand` is payload index to `UnNode`.
      c_va_end,

      /// Implement builtin `@cVaStart`.
      /// `operand` is `src_node: Ast.Node.Offset`.
      c_va_start,

      /// Implements the following builtins:
      /// `@ptrCast`, `@alignCast`, `@addrSpaceCast`, `@constCast`, `@volatileCast`.
      /// Represents an arbitrary nesting of the above builtins. Such a nesting is treated as a
      /// single operation which can modify multiple components of a pointer type.
      /// `operand` is payload index to `BinNode`.
      /// `small` contains `FullPtrCastFlags`.
      /// AST node is the root of the nested casts.
      /// `lhs` is dest type, `rhs` is operand.
      ptr_cast_full,

      /// `operand` is payload index to `UnNode`.
      /// `small` contains `FullPtrCastFlags`.
      /// Guaranteed to only have flags where no explicit destination type is
      /// required (const_cast and volatile_cast).
      /// AST node is the root of the nested casts.
      ptr_cast_no_dest,

      /// Implements the `@workItemId` builtin.
      /// `operand` is payload index to `UnNode`.
      work_item_id,

      /// Implements the `@workGroupSize` builtin.
      /// `operand` is payload index to `UnNode`.
      work_group_size,

      /// Implements the `@workGroupId` builtin.
      /// `operand` is payload index to `UnNode`.
      work_group_id,

      /// Implements the `@inComptime` builtin.
      /// `operand` is `src_node: Ast.Node.Offset`.
      in_comptime,

      /// Restores the error return index to its last saved state in a given
      /// block. If the block is `.none`, restores to the state from the point
      /// of function entry. If the operand is not `.none`, the restore is
      /// conditional on the operand value not being an error.
      /// `operand` is payload index to `RestoreErrRetIndex`.
      /// `small` is undefined.
      restore_err_ret_index,

      /// Retrieves a value from the current type declaration scope's closure.
      /// `operand` is `src_node: Ast.Node.Offset`.
      /// `small` is closure index.
      closure_get,

      /// Used as a placeholder instruction which is just a dummy index for Sema to replace
      /// with a specific value. For instance, this is used for the capture of an `errdefer`.
      /// This should never appear in a body.
      value_placeholder,

      /// Implements the `@fieldParentPtr` builtin.
      /// `operand` is payload index to `FieldParentPtr`.
      /// `small` contains `FullPtrCastFlags`.
      /// Guaranteed to not have the `ptr_cast` flag.
      /// Uses the `pl_node` union field with payload `FieldParentPtr`.
      field_parent_ptr,

      /// Get a type or value from `std.lang`.
      /// `operand` is `src_node: Ast.Node.Offset`.
      /// `small` is an `Inst.StdLangValue`.
      std_lang_value,

      /// Provide a `@branchHint` for the current block.
      /// `operand` is payload index to `UnNode`.
      /// `small` is unused.
      branch_hint,

      /// Compute the result type for in-place arithmetic, e.g. `+=`.
      /// `operand` is `Zir.Inst.Ref` of the loaded LHS (*not* its type).
      /// `small` is an `Inst.InplaceOp`.
      inplace_arith_result_ty,

      /// Marks a statement that can be stepped to but produces no code.
      /// `operand` and `small` are ignored.
      dbg_empty_stmt,

      /// At this point, AstGen encountered a fatal error which terminated ZIR lowering for this body.
      /// A file-level error has been reported. Sema should terminate semantic analysis.
      /// `operand` and `small` are ignored.
      /// This instruction is always `noreturn`, however, it is not considered as such by ZIR-level queries. This allows AstGen to assume that
      /// any code may have gone here, avoiding false-positive "unreachable code" errors.
      astgen_error,

      /// Given a type, strips away any error unions or optionals stacked
      /// on top and returns the base type. That base type must be a float.
      /// For example: Provided with `error{Foo}!?f64`, returns `f64`.
      /// `operand` is payload index to `UnNode`.
      float_op_result_ty,

      /// The `std.zig.Zir.Inst.Extended.InstData` struct in `std.zig.Zir.Inst.Extended`.
      pub const InstData = struct {

        /// Field of `std.zig.Zir.Inst.Extended.InstData` with type `Extended`.
        opcode: Extended,

        /// Field of `std.zig.Zir.Inst.Extended.InstData` with type `u16`.
        small: u16,

        /// Field of `std.zig.Zir.Inst.Extended.InstData` with type `u32`.
        operand: u32,
      };
    };

    /// The position of a ZIR instruction within the `Zir` instructions array.
    pub const Index = enum {

      /// ZIR is structured so that the outermost "main" struct of any file
      /// is always at index 0.
      main_struct_inst,

      /// Call `std.zig.Zir.Inst.Index.toRef(i: Index)`. The result type is `Inst.Ref`.
      pub fn toRef(i: Index) Inst.Ref { unreachable; }

      /// Call `std.zig.Zir.Inst.Index.toOptional(i: Index)`. The result type is `OptionalIndex`.
      pub fn toOptional(i: Index) OptionalIndex { unreachable; }
    };

    /// The `std.zig.Zir.Inst.OptionalIndex` enum in `std.zig.Zir.Inst`.
    pub const OptionalIndex = enum {

      /// ZIR is structured so that the outermost "main" struct of any file
      /// is always at index 0.
      main_struct_inst,

      /// Use `.none` when a `std.zig.Zir.Inst.OptionalIndex` value is expected.
      none,

      /// Call `std.zig.Zir.Inst.OptionalIndex.unwrap(oi: OptionalIndex)`. The result type is `?Index`.
      pub fn unwrap(oi: OptionalIndex) ?Index { unreachable; }
    };

    /// A reference to ZIR instruction, or to an InternPool index, or neither.
    ///
    /// If the integer tag value is < InternPool.static_len, then it
    /// corresponds to an InternPool index. Otherwise, this refers to a ZIR
    /// instruction.
    ///
    /// The tag type is specified so that it is safe to bitcast between `[]u32`
    /// and `[]Ref`.
    pub const Ref = enum {

      /// Use `.u0_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u0_type,

      /// Use `.u1_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u1_type,

      /// Use `.u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u8_type,

      /// Use `.i8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      i8_type,

      /// Use `.u16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u16_type,

      /// Use `.i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      i16_type,

      /// Use `.u29_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u29_type,

      /// Use `.u32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u32_type,

      /// Use `.i32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      i32_type,

      /// Use `.u64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u64_type,

      /// Use `.i64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      i64_type,

      /// Use `.u80_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u80_type,

      /// Use `.u128_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u128_type,

      /// Use `.i128_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      i128_type,

      /// Use `.u256_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      u256_type,

      /// Use `.usize_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      usize_type,

      /// Use `.isize_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      isize_type,

      /// Use `.c_char_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_char_type,

      /// Use `.c_short_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_short_type,

      /// Use `.c_ushort_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_ushort_type,

      /// Use `.c_int_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_int_type,

      /// Use `.c_uint_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_uint_type,

      /// Use `.c_long_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_long_type,

      /// Use `.c_ulong_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_ulong_type,

      /// Use `.c_longlong_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_longlong_type,

      /// Use `.c_ulonglong_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_ulonglong_type,

      /// Use `.c_longdouble_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      c_longdouble_type,

      /// Use `.f16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      f16_type,

      /// Use `.f32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      f32_type,

      /// Use `.f64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      f64_type,

      /// Use `.f80_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      f80_type,

      /// Use `.f128_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      f128_type,

      /// Use `.anyopaque_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      anyopaque_type,

      /// Use `.bool_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      bool_type,

      /// Use `.void_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      void_type,

      /// Use `.type_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      type_type,

      /// Use `.anyerror_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      anyerror_type,

      /// Use `.comptime_int_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      comptime_int_type,

      /// Use `.comptime_float_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      comptime_float_type,

      /// Use `.noreturn_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      noreturn_type,

      /// Use `.anyframe_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      anyframe_type,

      /// Use `.null_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      null_type,

      /// Use `.undefined_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      undefined_type,

      /// Use `.enum_literal_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      enum_literal_type,

      /// Use `.ptr_usize_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      ptr_usize_type,

      /// Use `.ptr_const_comptime_int_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      ptr_const_comptime_int_type,

      /// Use `.manyptr_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      manyptr_u8_type,

      /// Use `.manyptr_const_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      manyptr_const_u8_type,

      /// Use `.manyptr_const_u8_sentinel_0_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      manyptr_const_u8_sentinel_0_type,

      /// Use `.slice_const_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      slice_const_u8_type,

      /// Use `.slice_const_u8_sentinel_0_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      slice_const_u8_sentinel_0_type,

      /// Use `.manyptr_const_slice_const_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      manyptr_const_slice_const_u8_type,

      /// Use `.slice_const_slice_const_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      slice_const_slice_const_u8_type,

      /// Use `.optional_type_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      optional_type_type,

      /// Use `.manyptr_const_type_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      manyptr_const_type_type,

      /// Use `.slice_const_type_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      slice_const_type_type,

      /// Use `.vector_8_i8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_i8_type,

      /// Use `.vector_16_i8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_i8_type,

      /// Use `.vector_32_i8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_32_i8_type,

      /// Use `.vector_64_i8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_64_i8_type,

      /// Use `.vector_1_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_1_u8_type,

      /// Use `.vector_2_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_u8_type,

      /// Use `.vector_4_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_u8_type,

      /// Use `.vector_8_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_u8_type,

      /// Use `.vector_16_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_u8_type,

      /// Use `.vector_32_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_32_u8_type,

      /// Use `.vector_64_u8_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_64_u8_type,

      /// Use `.vector_2_i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_i16_type,

      /// Use `.vector_4_i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_i16_type,

      /// Use `.vector_8_i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_i16_type,

      /// Use `.vector_16_i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_i16_type,

      /// Use `.vector_32_i16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_32_i16_type,

      /// Use `.vector_4_u16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_u16_type,

      /// Use `.vector_8_u16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_u16_type,

      /// Use `.vector_16_u16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_u16_type,

      /// Use `.vector_32_u16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_32_u16_type,

      /// Use `.vector_2_i32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_i32_type,

      /// Use `.vector_4_i32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_i32_type,

      /// Use `.vector_8_i32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_i32_type,

      /// Use `.vector_16_i32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_i32_type,

      /// Use `.vector_4_u32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_u32_type,

      /// Use `.vector_8_u32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_u32_type,

      /// Use `.vector_16_u32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_u32_type,

      /// Use `.vector_2_i64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_i64_type,

      /// Use `.vector_4_i64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_i64_type,

      /// Use `.vector_8_i64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_i64_type,

      /// Use `.vector_2_u64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_u64_type,

      /// Use `.vector_4_u64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_u64_type,

      /// Use `.vector_8_u64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_u64_type,

      /// Use `.vector_1_u128_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_1_u128_type,

      /// Use `.vector_2_u128_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_u128_type,

      /// Use `.vector_1_u256_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_1_u256_type,

      /// Use `.vector_4_f16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_f16_type,

      /// Use `.vector_8_f16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_f16_type,

      /// Use `.vector_16_f16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_f16_type,

      /// Use `.vector_32_f16_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_32_f16_type,

      /// Use `.vector_2_f32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_f32_type,

      /// Use `.vector_4_f32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_f32_type,

      /// Use `.vector_8_f32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_f32_type,

      /// Use `.vector_16_f32_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_16_f32_type,

      /// Use `.vector_2_f64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_2_f64_type,

      /// Use `.vector_4_f64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_4_f64_type,

      /// Use `.vector_8_f64_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      vector_8_f64_type,

      /// Use `.optional_noreturn_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      optional_noreturn_type,

      /// Use `.anyerror_void_error_union_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      anyerror_void_error_union_type,

      /// Use `.adhoc_inferred_error_set_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      adhoc_inferred_error_set_type,

      /// Use `.generic_poison_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      generic_poison_type,

      /// Use `.empty_tuple_type` when a `std.zig.Zir.Inst.Ref` value is expected.
      empty_tuple_type,

      /// Use `.undef` when a `std.zig.Zir.Inst.Ref` value is expected.
      undef,

      /// Use `.undef_bool` when a `std.zig.Zir.Inst.Ref` value is expected.
      undef_bool,

      /// Use `.undef_usize` when a `std.zig.Zir.Inst.Ref` value is expected.
      undef_usize,

      /// Use `.undef_u1` when a `std.zig.Zir.Inst.Ref` value is expected.
      undef_u1,

      /// Use `.zero` when a `std.zig.Zir.Inst.Ref` value is expected.
      zero,

      /// Use `.zero_usize` when a `std.zig.Zir.Inst.Ref` value is expected.
      zero_usize,

      /// Use `.zero_u1` when a `std.zig.Zir.Inst.Ref` value is expected.
      zero_u1,

      /// Use `.zero_u8` when a `std.zig.Zir.Inst.Ref` value is expected.
      zero_u8,

      /// Use `.one` when a `std.zig.Zir.Inst.Ref` value is expected.
      one,

      /// Use `.one_usize` when a `std.zig.Zir.Inst.Ref` value is expected.
      one_usize,

      /// Use `.one_u1` when a `std.zig.Zir.Inst.Ref` value is expected.
      one_u1,

      /// Use `.one_u8` when a `std.zig.Zir.Inst.Ref` value is expected.
      one_u8,

      /// Use `.four_u8` when a `std.zig.Zir.Inst.Ref` value is expected.
      four_u8,

      /// Use `.negative_one` when a `std.zig.Zir.Inst.Ref` value is expected.
      negative_one,

      /// Use `.void_value` when a `std.zig.Zir.Inst.Ref` value is expected.
      void_value,

      /// Use `.unreachable_value` when a `std.zig.Zir.Inst.Ref` value is expected.
      unreachable_value,

      /// Use `.null_value` when a `std.zig.Zir.Inst.Ref` value is expected.
      null_value,

      /// Use `.bool_true` when a `std.zig.Zir.Inst.Ref` value is expected.
      bool_true,

      /// Use `.bool_false` when a `std.zig.Zir.Inst.Ref` value is expected.
      bool_false,

      /// Use `.empty_tuple` when a `std.zig.Zir.Inst.Ref` value is expected.
      empty_tuple,

      /// This Ref does not correspond to any ZIR instruction or constant
      /// value and may instead be used as a sentinel to indicate null.
      none,

      /// Use `std.zig.Zir.Inst.Ref.static_len` from `std.zig.Zir.Inst.Ref`. Defined as `@typeInfo(@This()).@"enum".field_names.len - 1`.
      pub const static_len = @typeInfo(@This()).@"enum".field_names.len - 1;

      /// Call `std.zig.Zir.Inst.Ref.toIndex(inst: Ref)`. The result type is `?Index`.
      pub fn toIndex(inst: Ref) ?Index { unreachable; }

      /// Call `std.zig.Zir.Inst.Ref.toIndexAllowNone(inst: Ref)`. The result type is `?Index`.
      pub fn toIndexAllowNone(inst: Ref) ?Index { unreachable; }
    };

    /// All instructions have an 8-byte payload, which is contained within
    /// this union. `Tag` determines which union field is active, as well as
    /// how to interpret the data within.
    pub const Data = union {

      /// Used for `Tag.extended`. The extended opcode determines the meaning
      /// of the `small` and `operand` fields.
      extended,

      /// Use `.bin` when a `std.zig.Zir.Inst.Data` value is expected.
      bin,

      /// Offset from Decl AST token index.
      tok,

      /// Offset from Decl AST node index.
      node,

      /// Use `.int` when a `std.zig.Zir.Inst.Data` value is expected.
      int,

      /// Use `.float` when a `std.zig.Zir.Inst.Data` value is expected.
      float,

      /// Use `.dbg_stmt` when a `std.zig.Zir.Inst.Data` value is expected.
      dbg_stmt,

      /// TODO this has to be kept in sync with `Data` which we want to be an untagged
      /// union. There is some kind of language awkwardness here and it has to do with
      /// deserializing an untagged union (in this case `Data`) from a file, and trying
      /// to preserve the hidden safety field.
      pub const FieldEnum = enum {

        /// Use `.extended` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        extended,

        /// Use `.un_node` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        un_node,

        /// Use `.un_tok` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        un_tok,

        /// Use `.pl_node` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        pl_node,

        /// Use `.pl_tok` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        pl_tok,

        /// Use `.bin` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        bin,

        /// Use `.str` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        str,

        /// Use `.str_tok` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        str_tok,

        /// Use `.tok` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        tok,

        /// Use `.node` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        node,

        /// Use `.int` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        int,

        /// Use `.float` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        float,

        /// Use `.ptr_type` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        ptr_type,

        /// Use `.int_type` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        int_type,

        /// Use `.dbg_stmt` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        dbg_stmt,

        /// Use `.inst_node` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        inst_node,

        /// Use `.str_op` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        str_op,

        /// Use `.save_err_ret_index` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        save_err_ret_index,

        /// Use `.elem_val_imm` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        elem_val_imm,

        /// Use `.declaration` when a `std.zig.Zir.Inst.Data.FieldEnum` value is expected.
        declaration,
      };
    };

    /// The `std.zig.Zir.Inst.Break` struct in `std.zig.Zir.Inst`.
    pub const Break = struct {

      /// Field of `std.zig.Zir.Inst.Break` with type `Ast.Node.OptionalOffset`.
      operand_src_node: Ast.Node.OptionalOffset,

      /// Field of `std.zig.Zir.Inst.Break` with type `Index`.
      block_inst: Index,
    };

    /// Trailing:
    /// 0. Output for every outputs_len
    /// 1. Input for every inputs_len
    pub const Asm = struct {

      /// Field of `std.zig.Zir.Inst.Asm` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.Asm` with type `NullTerminatedString`.
      asm_source: NullTerminatedString,

      /// 1 bit for each outputs_len: whether it uses `-> T` or not.
      ///   0b0 - operand is a pointer to where to store the output.
      ///   0b1 - operand is a type; asm expression has the output as the result.
      /// 0b0X is the first output, 0bX0 is the second, etc.
      output_type_bits: u32,

      /// Field of `std.zig.Zir.Inst.Asm` with type `Ref`.
      clobbers: Ref,

      /// The `std.zig.Zir.Inst.Asm.Small` struct in `std.zig.Zir.Inst.Asm`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.Asm.Small` with type `bool`.
        is_volatile: bool,

        /// Field of `std.zig.Zir.Inst.Asm.Small` with type `u7`.
        outputs_len: u7,

        /// Field of `std.zig.Zir.Inst.Asm.Small` with type `u8`.
        inputs_len: u8,
      };

      /// The `std.zig.Zir.Inst.Asm.Output` struct in `std.zig.Zir.Inst.Asm`.
      pub const Output = struct {

        /// index into string_bytes (null terminated)
        name: NullTerminatedString,

        /// index into string_bytes (null terminated)
        constraint: NullTerminatedString,

        /// How to interpret this is determined by `output_type_bits`.
        operand: Ref,
      };

      /// The `std.zig.Zir.Inst.Asm.Input` struct in `std.zig.Zir.Inst.Asm`.
      pub const Input = struct {

        /// index into string_bytes (null terminated)
        name: NullTerminatedString,

        /// index into string_bytes (null terminated)
        constraint: NullTerminatedString,

        /// Field of `std.zig.Zir.Inst.Asm.Input` with type `Ref`.
        operand: Ref,
      };
    };

    /// Trailing:
    /// if (ret_ty.body_len == 1) {
    ///   0. return_type: Ref
    /// }
    /// if (ret_ty.body_len > 1) {
    ///   1. return_type: Index // for each ret_ty.body_len
    /// }
    /// 2. body: Index // for each body_len
    /// 3. src_locs: SrcLocs // if body_len != 0
    /// 4. proto_hash: std.zig.SrcHash // if body_len != 0; hash of function prototype
    pub const Func = struct {

      /// Field of `std.zig.Zir.Inst.Func` with type `RetTy`.
      ret_ty: RetTy,

      /// Points to the block that contains the param instructions for this function.
      /// If this is a `declaration`, it refers to the declaration's value body.
      param_block: Index,

      /// Field of `std.zig.Zir.Inst.Func` with type `u32`.
      body_len: u32,

      /// The `std.zig.Zir.Inst.Func.RetTy` struct in `std.zig.Zir.Inst.Func`.
      pub const RetTy = struct {

        /// 0 means `void`.
        /// 1 means the type is a simple `Ref`.
        /// Otherwise, the length of a trailing body.
        body_len: u31,

        /// Whether the return type is generic, i.e. refers to one or more previous parameters.
        is_generic: bool,
      };

      /// The `std.zig.Zir.Inst.Func.SrcLocs` struct in `std.zig.Zir.Inst.Func`.
      pub const SrcLocs = struct {

        /// Line index in the source file relative to the parent decl.
        lbrace_line: u32,

        /// Line index in the source file relative to the parent decl.
        rbrace_line: u32,

        /// lbrace_column is least significant bits u16
        /// rbrace_column is most significant bits u16
        columns: u32,
      };
    };

    /// Trailing:
    /// if (has_cc_ref and !has_cc_body) {
    ///   0. cc: Ref,
    /// }
    /// if (has_cc_body) {
    ///   1. cc_body_len: u32
    ///   2. cc_body: u32 // for each cc_body_len
    /// }
    /// if (has_ret_ty_ref and !has_ret_ty_body) {
    ///   3. ret_ty: Ref,
    /// }
    /// if (has_ret_ty_body) {
    ///   4. ret_ty_body_len: u32
    ///   5. ret_ty_body: u32 // for each ret_ty_body_len
    /// }
    /// 6. noalias_bits: u32 // if has_any_noalias
    ///    - each bit starting with LSB corresponds to parameter indexes
    /// 7. body: Index // for each body_len
    /// 8. src_locs: Func.SrcLocs // if body_len != 0
    /// 9. proto_hash: std.zig.SrcHash // if body_len != 0; hash of function prototype
    pub const FuncFancy = struct {

      /// Points to the block that contains the param instructions for this function.
      /// If this is a `declaration`, it refers to the declaration's value body.
      param_block: Index,

      /// Field of `std.zig.Zir.Inst.FuncFancy` with type `u32`.
      body_len: u32,

      /// Field of `std.zig.Zir.Inst.FuncFancy` with type `Bits`.
      bits: Bits,

      /// If both has_cc_ref and has_cc_body are false, it means auto calling convention.
      /// If both has_ret_ty_ref and has_ret_ty_body are false, it means void return type.
      pub const Bits = struct {

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        is_var_args: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        is_inferred_error: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        is_noinline: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        has_cc_ref: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        has_cc_body: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        has_ret_ty_ref: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        has_ret_ty_body: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        has_any_noalias: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `bool`.
        ret_ty_is_generic: bool,

        /// Field of `std.zig.Zir.Inst.FuncFancy.Bits` with type `u23`. Defaults to `0`.
        _: u23,
      };
    };

    /// This data is stored inside extra, with trailing operands according to `operands_len`.
    /// Each operand is a `Ref`.
    pub const MultiOp = struct {

      /// Field of `std.zig.Zir.Inst.MultiOp` with type `u32`.
      operands_len: u32,
    };

    /// Trailing: operand: Ref, // for each `operands_len` (stored in `small`).
    pub const NodeMultiOp = struct {

      /// Field of `std.zig.Zir.Inst.NodeMultiOp` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,
    };

    /// This data is stored inside extra, with trailing operands according to `body_len`.
    /// Each operand is an `Index`.
    pub const Block = struct {

      /// Field of `std.zig.Zir.Inst.Block` with type `u32`.
      body_len: u32,
    };

    /// Trailing:
    /// * inst: Index // for each `body_len`
    pub const BlockComptime = struct {

      /// Field of `std.zig.Zir.Inst.BlockComptime` with type `std.zig.SimpleComptimeReason`.
      reason: std.zig.SimpleComptimeReason,

      /// Field of `std.zig.Zir.Inst.BlockComptime` with type `u32`.
      body_len: u32,
    };

    /// Trailing:
    /// * inst: Index // for each `body_len`
    pub const BoolBr = struct {

      /// Field of `std.zig.Zir.Inst.BoolBr` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.BoolBr` with type `u32`.
      body_len: u32,
    };

    /// Trailing:
    /// 0. name: NullTerminatedString      // if `flags.id.hasName()`
    /// 1. lib_name: NullTerminatedString  // if `flags.id.hasLibName()`
    /// 2. type_body_len: u32              // if `flags.id.hasTypeBody()`
    /// 3. align_body_len: u32             // if `flags.id.hasSpecialBodies()`
    /// 4. linksection_body_len: u32       // if `flags.id.hasSpecialBodies()`
    /// 5. addrspace_body_len: u32         // if `flags.id.hasSpecialBodies()`
    /// 6. value_body_len: u32             // if `flags.id.hasValueBody()`
    /// 7. type_body_inst: Zir.Inst.Index
    ///    - for each `type_body_len`
    ///    - body to be exited via `break_inline` to this `declaration` instruction
    /// 8. align_body_inst: Zir.Inst.Index
    ///    - for each `align_body_len`
    ///    - body to be exited via `break_inline` to this `declaration` instruction
    /// 9. linksection_body_inst: Zir.Inst.Index
    ///    - for each `linksection_body_len`
    ///    - body to be exited via `break_inline` to this `declaration` instruction
    /// 10. addrspace_body_inst: Zir.Inst.Index
    ///    - for each `addrspace_body_len`
    ///    - body to be exited via `break_inline` to this `declaration` instruction
    /// 11. value_body_inst: Zir.Inst.Index
    ///    - for each `value_body_len`
    ///    - body to be exited via `break_inline` to this `declaration` instruction
    ///    - within this body, the `declaration` instruction refers to the resolved type from the type body
    pub const Declaration = struct {

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      src_hash_0: u32,

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      src_hash_1: u32,

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      src_hash_2: u32,

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      src_hash_3: u32,

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      flags_0: u32,

      /// Field of `std.zig.Zir.Inst.Declaration` with type `u32`.
      flags_1: u32,

      /// The `std.zig.Zir.Inst.Declaration.Unwrapped` struct in `std.zig.Zir.Inst.Declaration`.
      pub const Unwrapped = struct {

        /// The `std.zig.Zir.Inst.Declaration.Unwrapped.Kind` enum in `std.zig.Zir.Inst.Declaration.Unwrapped`.
        pub const Kind = enum {

          /// Use `.unnamed_test` when a `std.zig.Zir.Inst.Declaration.Unwrapped.Kind` value is expected.
          unnamed_test,

          /// Use `.decltest` when a `std.zig.Zir.Inst.Declaration.Unwrapped.Kind` value is expected.
          decltest,
        };

        /// The `std.zig.Zir.Inst.Declaration.Unwrapped.Linkage` enum in `std.zig.Zir.Inst.Declaration.Unwrapped`.
        pub const Linkage = enum {

          /// Use `.normal` when a `std.zig.Zir.Inst.Declaration.Unwrapped.Linkage` value is expected.
          normal,
        };

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `Ast.Node.Index`.
        src_node: Ast.Node.Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `u32`.
        src_line: u32,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `u32`.
        src_column: u32,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `Kind`.
        kind: Kind,

        /// Always `.empty` for `kind` of `unnamed_test`, `.@"comptime"`
        name: NullTerminatedString,

        /// Always `false` for `kind` of `unnamed_test`, `.@"test"`, `.decltest`, `.@"comptime"`.
        is_pub: bool,

        /// Always `false` for `kind != .@"var"`.
        is_threadlocal: bool,

        /// Always `.normal` for `kind != .@"const" and kind != .@"var"`.
        linkage: Linkage,

        /// Always `.empty` for `linkage != .@"extern"`.
        lib_name: NullTerminatedString,

        /// Always populated for `linkage == .@"extern".
        type_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `?[]const Inst.Index`.
        align_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `?[]const Inst.Index`.
        linksection_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Unwrapped` with type `?[]const Inst.Index`.
        addrspace_body: ?[]const Inst.Index,

        /// Always populated for `linkage != .@"extern".
        value_body: ?[]const Inst.Index,
      };

      /// The `std.zig.Zir.Inst.Declaration.Flags` struct in `std.zig.Zir.Inst.Declaration`.
      pub const Flags = struct {

        /// Field of `std.zig.Zir.Inst.Declaration.Flags` with type `u30`.
        src_line: u30,

        /// Field of `std.zig.Zir.Inst.Declaration.Flags` with type `u29`.
        src_column: u29,

        /// Field of `std.zig.Zir.Inst.Declaration.Flags` with type `Id`.
        id: Id,

        /// The `std.zig.Zir.Inst.Declaration.Flags.Id` enum in `std.zig.Zir.Inst.Declaration.Flags`.
        pub const Id = enum {

          /// Use `.unnamed_test` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          unnamed_test,

          /// Use `.decltest` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          decltest,

          /// Use `.const_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          const_simple,

          /// Use `.const_typed` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          const_typed,

          /// Use `.pub_const_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_const_simple,

          /// Use `.pub_const_typed` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_const_typed,

          /// Use `.pub_const` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_const,

          /// Use `.extern_const_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          extern_const_simple,

          /// Use `.extern_const` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          extern_const,

          /// Use `.pub_extern_const_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_extern_const_simple,

          /// Use `.pub_extern_const` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_extern_const,

          /// Use `.export_const` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          export_const,

          /// Use `.pub_export_const` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_export_const,

          /// Use `.var_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          var_simple,

          /// Use `.var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          var_threadlocal,

          /// Use `.pub_var_simple` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_var_simple,

          /// Use `.pub_var` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_var,

          /// Use `.pub_var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_var_threadlocal,

          /// Use `.extern_var` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          extern_var,

          /// Use `.extern_var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          extern_var_threadlocal,

          /// Use `.pub_extern_var` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_extern_var,

          /// Use `.pub_extern_var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_extern_var_threadlocal,

          /// Use `.export_var` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          export_var,

          /// Use `.export_var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          export_var_threadlocal,

          /// Use `.pub_export_var` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_export_var,

          /// Use `.pub_export_var_threadlocal` when a `std.zig.Zir.Inst.Declaration.Flags.Id` value is expected.
          pub_export_var_threadlocal,

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.hasName(id: Id)`. The result type is `bool`.
          pub fn hasName(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.hasLibName(id: Id)`. The result type is `bool`.
          pub fn hasLibName(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.hasTypeBody(id: Id)`. The result type is `bool`.
          pub fn hasTypeBody(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.hasValueBody(id: Id)`. The result type is `bool`.
          pub fn hasValueBody(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.hasSpecialBodies(id: Id)`. The result type is `bool`.
          pub fn hasSpecialBodies(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.linkage(id: Id)`. The result type is `Declaration.Unwrapped.Linkage`.
          pub fn linkage(id: Id) Declaration.Unwrapped.Linkage { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.kind(id: Id)`. The result type is `Declaration.Unwrapped.Kind`.
          pub fn kind(id: Id) Declaration.Unwrapped.Kind { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.isPub(id: Id)`. The result type is `bool`.
          pub fn isPub(id: Id) bool { unreachable; }

          /// Call `std.zig.Zir.Inst.Declaration.Flags.Id.isThreadlocal(id: Id)`. The result type is `bool`.
          pub fn isThreadlocal(id: Id) bool { unreachable; }
        };
      };

      /// The `std.zig.Zir.Inst.Declaration.Name` enum in `std.zig.Zir.Inst.Declaration`.
      pub const Name = enum {

        /// Use `.unnamed_test` when a `std.zig.Zir.Inst.Declaration.Name` value is expected.
        unnamed_test,

        /// Call `std.zig.Zir.Inst.Declaration.Name.isNamedTest(name: Name, zir: Zir)`. The result type is `bool`.
        pub fn isNamedTest(name: Name, zir: Zir) bool { unreachable; }

        /// Call `std.zig.Zir.Inst.Declaration.Name.toString(name: Name, zir: Zir)`. The result type is `?NullTerminatedString`.
        pub fn toString(name: Name, zir: Zir) ?NullTerminatedString { unreachable; }
      };

      /// The `std.zig.Zir.Inst.Declaration.Bodies` struct in `std.zig.Zir.Inst.Declaration`.
      pub const Bodies = struct {

        /// Field of `std.zig.Zir.Inst.Declaration.Bodies` with type `?[]const Index`.
        type_body: ?[]const Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Bodies` with type `?[]const Index`.
        align_body: ?[]const Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Bodies` with type `?[]const Index`.
        linksection_body: ?[]const Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Bodies` with type `?[]const Index`.
        addrspace_body: ?[]const Index,

        /// Field of `std.zig.Zir.Inst.Declaration.Bodies` with type `?[]const Index`.
        value_body: ?[]const Index,
      };

      /// Call `std.zig.Zir.Inst.Declaration.getBodies(declaration: Declaration, extra_end: u32, zir: Zir)`. The result type is `Bodies`.
      pub fn getBodies(declaration: Declaration, extra_end: u32, zir: Zir) Bodies { unreachable; }
    };

    /// Stored inside extra, with trailing arguments according to `args_len`.
    /// Implicit 0. arg_0_start: u32, // always same as `args_len`
    /// 1. arg_end: u32, // for each `args_len`
    /// arg_N_start is the same as arg_N-1_end
    pub const Call = struct {

      /// Field of `std.zig.Zir.Inst.Call` with type `Flags`.
      flags: Flags,

      /// Field of `std.zig.Zir.Inst.Call` with type `Ref`.
      callee: Ref,

      /// The `std.zig.Zir.Inst.Call.Flags` struct in `std.zig.Zir.Inst.Call`.
      pub const Flags = struct {

        /// std.lang.CallModifier in packed form
        pub const PackedModifier = u3;

        /// Use `std.zig.Zir.Inst.Call.Flags.PackedArgsLen` from `std.zig.Zir.Inst.Call.Flags`. Defined as `u27`.
        pub const PackedArgsLen = u27;

        /// Field of `std.zig.Zir.Inst.Call.Flags` with type `PackedModifier`.
        packed_modifier: PackedModifier,

        /// Field of `std.zig.Zir.Inst.Call.Flags` with type `bool`. Defaults to `false`.
        ensure_result_used: bool,

        /// Field of `std.zig.Zir.Inst.Call.Flags` with type `bool`.
        pop_error_return_trace: bool,

        /// Field of `std.zig.Zir.Inst.Call.Flags` with type `PackedArgsLen`.
        args_len: PackedArgsLen,
      };
    };

    /// Stored inside extra, with trailing arguments according to `args_len`.
    /// Implicit 0. arg_0_start: u32, // always same as `args_len`
    /// 1. arg_end: u32, // for each `args_len`
    /// arg_N_start is the same as arg_N-1_end
    pub const FieldCall = struct {

      /// Field of `std.zig.Zir.Inst.FieldCall` with type `Call.Flags`.
      flags: Call.Flags,

      /// Field of `std.zig.Zir.Inst.FieldCall` with type `Ref`.
      obj_ptr: Ref,

      /// Offset into `string_bytes`.
      field_name_start: NullTerminatedString,
    };

    /// There is a body of instructions at `extra[body_index..][0..body_len]`.
    /// Trailing:
    /// 0. operand: Ref // for each `operands_len`
    pub const TypeOfPeer = struct {

      /// Field of `std.zig.Zir.Inst.TypeOfPeer` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.TypeOfPeer` with type `u32`.
      body_len: u32,

      /// Field of `std.zig.Zir.Inst.TypeOfPeer` with type `u32`.
      body_index: u32,
    };

    /// The `std.zig.Zir.Inst.BuiltinCall` struct in `std.zig.Zir.Inst`.
    pub const BuiltinCall = struct {

      /// Field of `std.zig.Zir.Inst.BuiltinCall` with type `Flags`.
      flags: Flags,

      /// Field of `std.zig.Zir.Inst.BuiltinCall` with type `Ref`.
      modifier: Ref,

      /// Field of `std.zig.Zir.Inst.BuiltinCall` with type `Ref`.
      callee: Ref,

      /// Field of `std.zig.Zir.Inst.BuiltinCall` with type `Ref`.
      args: Ref,

      /// The `std.zig.Zir.Inst.BuiltinCall.Flags` struct in `std.zig.Zir.Inst.BuiltinCall`.
      pub const Flags = struct {

        /// Field of `std.zig.Zir.Inst.BuiltinCall.Flags` with type `bool`.
        is_nosuspend: bool,

        /// Field of `std.zig.Zir.Inst.BuiltinCall.Flags` with type `bool`.
        ensure_result_used: bool,

        /// Field of `std.zig.Zir.Inst.BuiltinCall.Flags` with type `u30`. Defaults to `0`.
        _: u30,
      };
    };

    /// This data is stored inside extra, with two sets of trailing `Ref`:
    /// * 0. the then body, according to `then_body_len`.
    /// * 1. the else body, according to `else_body_len`.
    pub const CondBr = struct {

      /// Field of `std.zig.Zir.Inst.CondBr` with type `Ref`.
      condition: Ref,

      /// Field of `std.zig.Zir.Inst.CondBr` with type `u32`.
      then_body_len: u32,

      /// Field of `std.zig.Zir.Inst.CondBr` with type `u32`.
      else_body_len: u32,
    };

    /// This data is stored inside extra, trailed by:
    /// * 0. body: Index //  for each `body_len`.
    pub const Try = struct {

      /// The error union to unwrap.
      operand: Ref,

      /// Field of `std.zig.Zir.Inst.Try` with type `u32`.
      body_len: u32,
    };

    /// Stored in extra. Depending on the flags in Data, there will be up to 5
    /// trailing Ref fields:
    /// 0. sentinel: Ref // if `has_sentinel` flag is set
    /// 1. align: Ref // if `has_align` flag is set
    /// 2. address_space: Ref // if `has_addrspace` flag is set
    /// 3. bit_start: Ref // if `has_bit_range` flag is set
    /// 4. host_size: Ref // if `has_bit_range` flag is set
    pub const PtrType = struct {

      /// Field of `std.zig.Zir.Inst.PtrType` with type `Ref`.
      elem_type: Ref,

      /// Field of `std.zig.Zir.Inst.PtrType` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,
    };

    /// The `std.zig.Zir.Inst.ArrayTypeSentinel` struct in `std.zig.Zir.Inst`.
    pub const ArrayTypeSentinel = struct {

      /// Field of `std.zig.Zir.Inst.ArrayTypeSentinel` with type `Ref`.
      len: Ref,

      /// Field of `std.zig.Zir.Inst.ArrayTypeSentinel` with type `Ref`.
      sentinel: Ref,

      /// Field of `std.zig.Zir.Inst.ArrayTypeSentinel` with type `Ref`.
      elem_type: Ref,
    };

    /// The `std.zig.Zir.Inst.SliceStart` struct in `std.zig.Zir.Inst`.
    pub const SliceStart = struct {

      /// Field of `std.zig.Zir.Inst.SliceStart` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.SliceStart` with type `Ref`.
      start: Ref,
    };

    /// The `std.zig.Zir.Inst.SliceEnd` struct in `std.zig.Zir.Inst`.
    pub const SliceEnd = struct {

      /// Field of `std.zig.Zir.Inst.SliceEnd` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.SliceEnd` with type `Ref`.
      start: Ref,

      /// Field of `std.zig.Zir.Inst.SliceEnd` with type `Ref`.
      end: Ref,
    };

    /// The `std.zig.Zir.Inst.SliceSentinel` struct in `std.zig.Zir.Inst`.
    pub const SliceSentinel = struct {

      /// Field of `std.zig.Zir.Inst.SliceSentinel` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.SliceSentinel` with type `Ref`.
      start: Ref,

      /// Field of `std.zig.Zir.Inst.SliceSentinel` with type `Ref`.
      end: Ref,

      /// Field of `std.zig.Zir.Inst.SliceSentinel` with type `Ref`.
      sentinel: Ref,
    };

    /// The `std.zig.Zir.Inst.SliceLength` struct in `std.zig.Zir.Inst`.
    pub const SliceLength = struct {

      /// Field of `std.zig.Zir.Inst.SliceLength` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.SliceLength` with type `Ref`.
      start: Ref,

      /// Field of `std.zig.Zir.Inst.SliceLength` with type `Ref`.
      len: Ref,

      /// Field of `std.zig.Zir.Inst.SliceLength` with type `Ref`.
      sentinel: Ref,

      /// Field of `std.zig.Zir.Inst.SliceLength` with type `Ast.Node.Offset`.
      start_src_node_offset: Ast.Node.Offset,
    };

    /// The meaning of these operands depends on the corresponding `Tag`.
    pub const Bin = struct {

      /// Field of `std.zig.Zir.Inst.Bin` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.Bin` with type `Ref`.
      rhs: Ref,
    };

    /// The `std.zig.Zir.Inst.BinNode` struct in `std.zig.Zir.Inst`.
    pub const BinNode = struct {

      /// Field of `std.zig.Zir.Inst.BinNode` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.BinNode` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.BinNode` with type `Ref`.
      rhs: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifySliceArgInfo` enum in `std.zig.Zir.Inst`.
    pub const ReifySliceArgInfo = enum {

      /// Input element type is `type`.
      /// Output element type is `std.lang.Type.Fn.ParamAttributes`.
      type_to_fn_param_attrs,

      /// Input element type is `[]const u8`.
      /// Output element type is `type`.
      string_to_struct_field_type,

      /// Identical to `string_to_struct_field_type` aside from emitting slightly different error messages.
      string_to_union_field_type,

      /// Input element type is `[]const u8`.
      /// Output element type is `std.lang.Type.Struct.FieldAttributes`.
      string_to_struct_field_attrs,

      /// Input element type is `[]const u8`.
      /// Output element type is `std.lang.Type.Union.FieldAttributes`.
      string_to_union_field_attrs,
    };

    /// The `std.zig.Zir.Inst.RoundOp` enum in `std.zig.Zir.Inst`.
    pub const RoundOp = enum {

      /// Use `.round` when a `std.zig.Zir.Inst.RoundOp` value is expected.
      round,

      /// Use `.floor` when a `std.zig.Zir.Inst.RoundOp` value is expected.
      floor,

      /// Use `.ceil` when a `std.zig.Zir.Inst.RoundOp` value is expected.
      ceil,

      /// Use `.trunc` when a `std.zig.Zir.Inst.RoundOp` value is expected.
      trunc,
    };

    /// The `std.zig.Zir.Inst.UnNode` struct in `std.zig.Zir.Inst`.
    pub const UnNode = struct {

      /// Field of `std.zig.Zir.Inst.UnNode` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.UnNode` with type `Ref`.
      operand: Ref,
    };

    /// The `std.zig.Zir.Inst.ElemPtrImm` struct in `std.zig.Zir.Inst`.
    pub const ElemPtrImm = struct {

      /// Field of `std.zig.Zir.Inst.ElemPtrImm` with type `Ref`.
      ptr: Ref,

      /// Field of `std.zig.Zir.Inst.ElemPtrImm` with type `u32`.
      index: u32,
    };

    /// The `std.zig.Zir.Inst.ReifyPointer` struct in `std.zig.Zir.Inst`.
    pub const ReifyPointer = struct {

      /// Field of `std.zig.Zir.Inst.ReifyPointer` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.ReifyPointer` with type `Ref`.
      size: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyPointer` with type `Ref`.
      attrs: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyPointer` with type `Ref`.
      elem_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyPointer` with type `Ref`.
      sentinel: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifyFn` struct in `std.zig.Zir.Inst`.
    pub const ReifyFn = struct {

      /// Field of `std.zig.Zir.Inst.ReifyFn` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.ReifyFn` with type `Ref`.
      param_types: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyFn` with type `Ref`.
      param_attrs: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyFn` with type `Ref`.
      ret_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyFn` with type `Ref`.
      fn_attrs: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifyStruct` struct in `std.zig.Zir.Inst`.
    pub const ReifyStruct = struct {

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `u32`.
      src_column: u32,

      /// This node is absolute, because `reify` instructions are tracked across updates, and
      /// this simplifies the logic for getting source locations for types.
      node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `Ref`.
      layout: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `Ref`.
      backing_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `Ref`.
      field_names: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `Ref`.
      field_types: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyStruct` with type `Ref`.
      field_attrs: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifyUnion` struct in `std.zig.Zir.Inst`.
    pub const ReifyUnion = struct {

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `u32`.
      src_column: u32,

      /// This node is absolute, because `reify` instructions are tracked across updates, and
      /// this simplifies the logic for getting source locations for types.
      node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `Ref`.
      layout: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `Ref`.
      arg_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `Ref`.
      field_names: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `Ref`.
      field_types: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyUnion` with type `Ref`.
      field_attrs: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifyEnum` struct in `std.zig.Zir.Inst`.
    pub const ReifyEnum = struct {

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `u32`.
      src_column: u32,

      /// This node is absolute, because `reify` instructions are tracked across updates, and
      /// this simplifies the logic for getting source locations for types.
      node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `Ref`.
      tag_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `Ref`.
      mode: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `Ref`.
      field_names: Ref,

      /// Field of `std.zig.Zir.Inst.ReifyEnum` with type `Ref`.
      field_values: Ref,
    };

    /// The `std.zig.Zir.Inst.ReifySpirvType` struct in `std.zig.Zir.Inst`.
    pub const ReifySpirvType = struct {

      /// Field of `std.zig.Zir.Inst.ReifySpirvType` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.ReifySpirvType` with type `u32`.
      src_column: u32,

      /// This node is absolute, because `reify` instructions are tracked across updates, and
      /// this simplifies the logic for getting source locations for types.
      node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.ReifySpirvType` with type `Ref`.
      operand: Ref,
    };

    /// Trailing:
    /// 0. multi_cases_len: u32, // If has_multi_cases is set.
    /// 1. payload_capture_placeholder: Inst.Index, // If payload_capture_inst_is_placeholder is set.
    ///                                             // Index of instruction prongs use to refer to their payload capture.
    /// 2. tag_capture_placeholder: Inst.Index, // If tag_capture_inst_is_placeholder is set.
    ///                                         // Index of instruction prongs use to refer to their tag capture.
    /// 3. catch_or_if_src_node_offset: Ast.Node.Offset, // If inst is switch_block_err_union.
    /// 4. non_err_info: ProngInfo.NonErr, // If inst is switch_block_err_union.
    /// 5. else_info: ProngInfo.Else, // If has_else is set.
    /// 6. scalar_prong_info: ProngInfo, // for every scalar_cases_len
    /// 7. multi_prong_info: ProngInfo, // for every multi_cases_len
    /// 8. multi_case_items_len: u32, // for every multi_cases_len
    /// 9. multi_case_ranges_len: u32, // If has_ranges is set: for every multi_cases_len
    /// 10. scalar_item_info: ItemInfo, // for every scalar_cases_len
    /// 11. multi_items_info: { // for every multi_cases_len
    ///        item_info: ItemInfo, // for each multi_case_items_len
    ///        range_items_info: { // for each multi_case_ranges_len
    ///            first_info: ItemInfo,
    ///            last_info: ItemInfo,
    ///        }
    ///    }
    /// 12. non_err_body {
    ///        body_inst: Index // for every non_err_info.body_len
    ///     }
    /// 13. else_body: { // If has_else is set.
    ///        body_inst: Inst.Index, // for every else_info.body_len
    ///    }
    /// 14. scalar_bodies: { // for every scalar_cases_len
    ///        prong_body: { // for each body_len in scalar_prong_info
    ///            body_inst: Inst.Index, // for every body_len
    ///        }
    ///        item_body: { // for each body_len in scalar_item_info
    ///            body_inst: Inst.Index, // for every body_len
    ///        }
    ///    }
    /// 15. multi_bodies: { // for each multi_items_info
    ///        prong_body: {
    ///            body_inst: Inst.Index, // for each multi_prong_info.body_len
    ///        }
    ///        item_body: { // for each item_info
    ///            body_inst: Inst.Index, // for every item_info.body_len
    ///        }
    ///        range_bodies: { // for each .{first_info, last_info} in range_items_info
    ///            first_body_inst: Inst.Index, // for every first_info.body_len
    ///            last_body_inst: Inst.Index, // for every last_info.body_len
    ///        }
    ///    }
    pub const SwitchBlock = struct {

      /// Either `catch`/`if` or `switch` operand.
      raw_operand: Ref,

      /// Field of `std.zig.Zir.Inst.SwitchBlock` with type `Bits`.
      bits: Bits,

      /// The `std.zig.Zir.Inst.SwitchBlock.Bits` struct in `std.zig.Zir.Inst.SwitchBlock`.
      pub const Bits = struct {

        /// If true, one or more prongs have multiple items.
        has_multi_cases: bool,

        /// If true, one or more prongs have ranges.
        /// Only valid if `has_multi_cases` is also set.
        any_ranges: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `bool`.
        has_else: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `bool`.
        has_under: bool,

        /// If true, at least one prong contains a `continue`.
        /// Only valid if `has_label` is set.
        has_continue: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `bool`.
        any_maybe_runtime_capture: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `bool`.
        payload_capture_inst_is_placeholder: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `bool`.
        tag_capture_inst_is_placeholder: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.Bits` with type `ScalarCasesLen`.
        scalar_cases_len: ScalarCasesLen,

        /// Use `std.zig.Zir.Inst.SwitchBlock.Bits.ScalarCasesLen` from `std.zig.Zir.Inst.SwitchBlock.Bits`. Defined as `u24`.
        pub const ScalarCasesLen = u24;
      };

      /// The `std.zig.Zir.Inst.SwitchBlock.ProngInfo` struct in `std.zig.Zir.Inst.SwitchBlock`.
      pub const ProngInfo = struct {

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo` with type `u27`.
        body_len: u27,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo` with type `ProngInfo.Capture`.
        capture: ProngInfo.Capture,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo` with type `bool`.
        is_inline: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo` with type `bool`.
        has_tag_capture: bool,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo` with type `bool`.
        is_comptime_unreach: bool,

        /// The `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Capture` enum in `std.zig.Zir.Inst.SwitchBlock.ProngInfo`.
        pub const Capture = enum {

          /// Use `.none` when a `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Capture` value is expected.
          none,

          /// Use `.by_val` when a `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Capture` value is expected.
          by_val,

          /// Use `.by_ref` when a `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Capture` value is expected.
          by_ref,
        };

        /// The `std.zig.Zir.Inst.SwitchBlock.ProngInfo.NonErr` struct in `std.zig.Zir.Inst.SwitchBlock.ProngInfo`.
        pub const NonErr = struct {

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.NonErr` with type `u29`.
          body_len: u29,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.NonErr` with type `ProngInfo.Capture`.
          capture: ProngInfo.Capture,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.NonErr` with type `bool`.
          operand_is_ref: bool,
        };

        /// The `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` struct in `std.zig.Zir.Inst.SwitchBlock.ProngInfo`.
        pub const Else = struct {

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` with type `u27`.
          body_len: u27,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` with type `ProngInfo.Capture`.
          capture: ProngInfo.Capture,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` with type `bool`.
          is_inline: bool,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` with type `bool`.
          has_tag_capture: bool,

          /// Field of `std.zig.Zir.Inst.SwitchBlock.ProngInfo.Else` with type `bool`.
          is_simple_noreturn: bool,
        };
      };

      /// The `std.zig.Zir.Inst.SwitchBlock.ItemInfo` struct in `std.zig.Zir.Inst.SwitchBlock`.
      pub const ItemInfo = struct {

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ItemInfo` with type `ItemInfo.Kind`.
        kind: ItemInfo.Kind,

        /// Field of `std.zig.Zir.Inst.SwitchBlock.ItemInfo` with type `u30`.
        data: u30,

        /// The `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Kind` enum in `std.zig.Zir.Inst.SwitchBlock.ItemInfo`.
        pub const Kind = enum {

          /// Use `.enum_literal` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Kind` value is expected.
          enum_literal,

          /// Use `.error_value` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Kind` value is expected.
          error_value,

          /// Use `.body_len` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Kind` value is expected.
          body_len,

          /// Use `.under` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Kind` value is expected.
          under,
        };

        /// The `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Unwrapped` union in `std.zig.Zir.Inst.SwitchBlock.ItemInfo`.
        pub const Unwrapped = union {

          /// Use `.enum_literal` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Unwrapped` value is expected.
          enum_literal,

          /// Use `.error_value` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Unwrapped` value is expected.
          error_value,

          /// Use `.body_len` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Unwrapped` value is expected.
          body_len,

          /// Use `.under` when a `std.zig.Zir.Inst.SwitchBlock.ItemInfo.Unwrapped` value is expected.
          under,
        };

        /// Call `std.zig.Zir.Inst.SwitchBlock.ItemInfo.wrap(unwrapped: ItemInfo.Unwrapped)`. The result type is `ItemInfo`.
        pub fn wrap(unwrapped: ItemInfo.Unwrapped) ItemInfo { unreachable; }

        /// Call `std.zig.Zir.Inst.SwitchBlock.ItemInfo.unwrap(item_info: ItemInfo)`. The result type is `ItemInfo.Unwrapped`.
        pub fn unwrap(item_info: ItemInfo) ItemInfo.Unwrapped { unreachable; }

        /// Call `std.zig.Zir.Inst.SwitchBlock.ItemInfo.bodyLen(item_info: ItemInfo)`. The result type is `?u32`.
        pub fn bodyLen(item_info: ItemInfo) ?u32 { unreachable; }
      };
    };

    /// The `std.zig.Zir.Inst.ArrayInitRefTy` struct in `std.zig.Zir.Inst`.
    pub const ArrayInitRefTy = struct {

      /// Field of `std.zig.Zir.Inst.ArrayInitRefTy` with type `Ref`.
      ptr_ty: Ref,

      /// Field of `std.zig.Zir.Inst.ArrayInitRefTy` with type `u32`.
      elem_count: u32,
    };

    /// The `std.zig.Zir.Inst.Field` struct in `std.zig.Zir.Inst`.
    pub const Field = struct {

      /// Field of `std.zig.Zir.Inst.Field` with type `Ref`.
      lhs: Ref,

      /// Offset into `string_bytes`.
      field_name_start: NullTerminatedString,
    };

    /// The `std.zig.Zir.Inst.FieldNamed` struct in `std.zig.Zir.Inst`.
    pub const FieldNamed = struct {

      /// Field of `std.zig.Zir.Inst.FieldNamed` with type `Ref`.
      lhs: Ref,

      /// Field of `std.zig.Zir.Inst.FieldNamed` with type `Ref`.
      field_name: Ref,
    };

    /// The `std.zig.Zir.Inst.As` struct in `std.zig.Zir.Inst`.
    pub const As = struct {

      /// Field of `std.zig.Zir.Inst.As` with type `Ref`.
      dest_type: Ref,

      /// Field of `std.zig.Zir.Inst.As` with type `Ref`.
      operand: Ref,
    };

    /// Trailing:
    /// 0.  captures_len: u32 // if `has_captures_len`
    /// 1.  decls_len: u32, // if `has_decls_len`
    /// 2.  fields_len: u32, // if `has_fields_len`
    /// 3.  arg_baseline_src_node: Ast.Node.Index // if `has_backing_int`
    /// 4.  fields_baseline_src_node: Ast.Node.Index // if `has_fields_len`
    /// 5.  backing_int_body_len: u32 // if `has_backing_int`
    /// 6.  capture: Capture // for every `captures_len`
    /// 7.  capture_name: NullTerminatedString // for every `captures_len`
    /// 8.  decl: Index, // for every `decls_len`; points to a `declaration` instruction
    /// 9.  field_name: NullTerminatedString // for every `fields_len`
    /// 10. field_type_body_len: u32 // for every `fields_len`
    /// 11. field_align_body_len: u32 // for every `fields_len` if `any_field_aligns`
    /// 12. field_default_body_len: u32 // for every `fields_len` if `any_field_defaults`
    /// 13. field_comptime_bits: u32 // one bit per `fields_len` if `any_comptime_fields`
    ///                              // LSB is first field, minimum number of `u32` needed
    /// 14. backing_int_body_inst: Inst.Index // for each `backing_int_body_len`
    /// 15. body_inst: Inst.Index // type body, then align body, then default body, for each field
    pub const StructDecl = struct {

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      fields_hash_0: u32,

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      fields_hash_1: u32,

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      fields_hash_2: u32,

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      fields_hash_3: u32,

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.StructDecl` with type `u32`.
      src_column: u32,

      /// This node provides a new absolute baseline node for all instructions within this struct.
      src_node: Ast.Node.Index,

      /// The `std.zig.Zir.Inst.StructDecl.Small` struct in `std.zig.Zir.Inst.StructDecl`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        has_captures_len: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        has_decls_len: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        has_fields_len: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `NameStrategy`.
        name_strategy: NameStrategy,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `std.lang.Type.ContainerLayout`.
        layout: std.lang.Type.ContainerLayout,

        /// Always `false` if `layout != .@"packed"`.
        has_backing_int_type: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        any_field_aligns: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        any_field_defaults: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `bool`.
        any_comptime_fields: bool,

        /// Field of `std.zig.Zir.Inst.StructDecl.Small` with type `u5`. Defaults to `0`.
        _: u5,
      };
    };

    /// Represents a single value being captured in a type declaration's closure.
    pub const Capture = struct {

      /// Field of `std.zig.Zir.Inst.Capture` with type `u29`.
      data: u29,

      /// The `std.zig.Zir.Inst.Capture.Unwrapped` union in `std.zig.Zir.Inst.Capture`.
      pub const Unwrapped = union {

        /// Use `.nested` when a `std.zig.Zir.Inst.Capture.Unwrapped` value is expected.
        nested,

        /// Use `.instruction` when a `std.zig.Zir.Inst.Capture.Unwrapped` value is expected.
        instruction,

        /// Use `.instruction_load` when a `std.zig.Zir.Inst.Capture.Unwrapped` value is expected.
        instruction_load,

        /// Use `.decl_val` when a `std.zig.Zir.Inst.Capture.Unwrapped` value is expected.
        decl_val,

        /// Use `.decl_ref` when a `std.zig.Zir.Inst.Capture.Unwrapped` value is expected.
        decl_ref,
      };

      /// Call `std.zig.Zir.Inst.Capture.wrap(cap: Unwrapped)`. The result type is `Capture`.
      pub fn wrap(cap: Unwrapped) Capture { unreachable; }

      /// Call `std.zig.Zir.Inst.Capture.unwrap(cap: Capture)`. The result type is `Unwrapped`.
      pub fn unwrap(cap: Capture) Unwrapped { unreachable; }
    };

    /// The `std.zig.Zir.Inst.NameStrategy` enum in `std.zig.Zir.Inst`.
    pub const NameStrategy = enum {

      /// Use the same name as the parent declaration name.
      /// e.g. `const Foo = struct {...};`.
      parent,

      /// Use the name of the currently executing comptime function call,
      /// with the current parameters. e.g. `ArrayList(i32)`.
      func,

      /// Create an anonymous name for this declaration.
      /// Like this: "ParentDeclName_struct_69"
      anon,

      /// Use the name specified in the next `dbg_var_{val,ptr}` instruction.
      dbg_var,
    };

    /// The `std.zig.Zir.Inst.FullPtrCastFlags` struct in `std.zig.Zir.Inst`.
    pub const FullPtrCastFlags = struct {

      /// Field of `std.zig.Zir.Inst.FullPtrCastFlags` with type `bool`. Defaults to `false`.
      ptr_cast: bool,

      /// Field of `std.zig.Zir.Inst.FullPtrCastFlags` with type `bool`. Defaults to `false`.
      align_cast: bool,

      /// Field of `std.zig.Zir.Inst.FullPtrCastFlags` with type `bool`. Defaults to `false`.
      addrspace_cast: bool,

      /// Field of `std.zig.Zir.Inst.FullPtrCastFlags` with type `bool`. Defaults to `false`.
      const_cast: bool,

      /// Field of `std.zig.Zir.Inst.FullPtrCastFlags` with type `bool`. Defaults to `false`.
      volatile_cast: bool,

      /// Call `std.zig.Zir.Inst.FullPtrCastFlags.needResultTypeBuiltinName(flags: FullPtrCastFlags)`. The result type is `[]const u8`.
      pub fn needResultTypeBuiltinName(flags: FullPtrCastFlags) []const u8 { unreachable; }
    };

    /// The `std.zig.Zir.Inst.StdLangValue` enum in `std.zig.Zir.Inst`.
    pub const StdLangValue = enum {

      /// Use `.atomic_order` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      atomic_order,

      /// Use `.atomic_rmw_op` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      atomic_rmw_op,

      /// Use `.calling_convention` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      calling_convention,

      /// Use `.address_space` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      address_space,

      /// Use `.float_mode` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      float_mode,

      /// Use `.signedness` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      signedness,

      /// Use `.reduce_op` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      reduce_op,

      /// Use `.call_modifier` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      call_modifier,

      /// Use `.prefetch_options` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      prefetch_options,

      /// Use `.export_options` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      export_options,

      /// Use `.extern_options` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      extern_options,

      /// Use `.branch_hint` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      branch_hint,

      /// Use `.clobbers` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      clobbers,

      /// Use `.pointer_size` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      pointer_size,

      /// Use `.pointer_attributes` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      pointer_attributes,

      /// Use `.fn_attributes` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      fn_attributes,

      /// Use `.container_layout` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      container_layout,

      /// Use `.enum_mode` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      enum_mode,

      /// Use `.spirv_type_options` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      spirv_type_options,

      /// Use `.calling_convention_c` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      calling_convention_c,

      /// Use `.calling_convention_inline` when a `std.zig.Zir.Inst.StdLangValue` value is expected.
      calling_convention_inline,
    };

    /// The `std.zig.Zir.Inst.InplaceOp` enum in `std.zig.Zir.Inst`.
    pub const InplaceOp = enum {

      /// Use `.add_eq` when a `std.zig.Zir.Inst.InplaceOp` value is expected.
      add_eq,

      /// Use `.sub_eq` when a `std.zig.Zir.Inst.InplaceOp` value is expected.
      sub_eq,
    };

    /// Trailing:
    /// 0. captures_len: u32, // if has_captures_len
    /// 1. decls_len: u32, // if has_decls_len
    /// 2. fields_len: u32, // if has_fields_len
    /// 3. tag_type_body_len: u32, // if has_tag_type
    /// 4. capture: Capture // for every `captures_len`
    /// 5. capture_name: NullTerminatedString // for every `captures_len`
    /// 6. decl: Index, // for every `decls_len`; points to a `declaration` instruction
    /// 7. field_name: NullTerminatedString // for every `fields_len`
    /// 8. field_value_body_len: u32 // for every `fields_len` if `any_field_values`
    /// 9. tag_type_body_inst: Inst.Index // for each `tag_type_body_len`
    /// 10. body_inst: Inst.Index // value body for each field
    pub const EnumDecl = struct {

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      fields_hash_0: u32,

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      fields_hash_1: u32,

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      fields_hash_2: u32,

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      fields_hash_3: u32,

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.EnumDecl` with type `u32`.
      src_column: u32,

      /// This node provides a new absolute baseline node for all instructions within this struct.
      src_node: Ast.Node.Index,

      /// The `std.zig.Zir.Inst.EnumDecl.Small` struct in `std.zig.Zir.Inst.EnumDecl`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        has_captures_len: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        has_decls_len: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        has_fields_len: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `NameStrategy`.
        name_strategy: NameStrategy,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        has_tag_type: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        nonexhaustive: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `bool`.
        any_field_values: bool,

        /// Field of `std.zig.Zir.Inst.EnumDecl.Small` with type `u8`. Defaults to `0`.
        _: u8,
      };
    };

    /// Trailing:
    /// 0.  captures_len: u32 // if `has_captures_len`
    /// 1.  decls_len: u32, // if `has_decls_len`
    /// 2.  fields_len: u32, // if `has_fields_len`
    /// 3.  arg_type_body_len: u32, // if `kind.hasArgType()`
    /// 4.  capture: Capture // for every `captures_len`
    /// 5.  capture_name: NullTerminatedString // for every `captures_len`
    /// 6.  decl: Index, // for every `decls_len`; points to a `declaration` instruction
    /// 7.  field_name: NullTerminatedString // for every `fields_len`
    /// 8.  field_type_body_len: u32 // for every `fields_len`
    /// 9 . field_align_body_len: u32 // for every `fields_len` if `any_field_aligns`
    /// 10. field_value_body_len: u32 // for every `fields_len` if `any_field_values`
    /// 11. arg_type_body_inst: Inst.Index // for each `arg_type_body_len`
    /// 12. body_inst: Inst.Index // type body, then align body, then value body, for each field
    pub const UnionDecl = struct {

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      fields_hash_0: u32,

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      fields_hash_1: u32,

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      fields_hash_2: u32,

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      fields_hash_3: u32,

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.UnionDecl` with type `u32`.
      src_column: u32,

      /// This node provides a new absolute baseline node for all instructions within this struct.
      src_node: Ast.Node.Index,

      /// The `std.zig.Zir.Inst.UnionDecl.Small` struct in `std.zig.Zir.Inst.UnionDecl`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `bool`.
        has_captures_len: bool,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `bool`.
        has_decls_len: bool,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `bool`.
        has_fields_len: bool,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `NameStrategy`.
        name_strategy: NameStrategy,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `Kind`.
        kind: Kind,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `bool`.
        any_field_aligns: bool,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `bool`.
        any_field_values: bool,

        /// Field of `std.zig.Zir.Inst.UnionDecl.Small` with type `u6`. Defaults to `0`.
        _: u6,
      };

      /// The `std.zig.Zir.Inst.UnionDecl.Kind` enum in `std.zig.Zir.Inst.UnionDecl`.
      pub const Kind = enum {

        /// `union`
        auto,

        /// `union(T)`
        tagged_explicit,

        /// `union(enum)`
        tagged_enum,

        /// `union(enum(T))`
        tagged_enum_explicit,

        /// `packed union(T)`
        packed_explicit,

        /// Call `std.zig.Zir.Inst.UnionDecl.Kind.hasArgType(k: Kind)`. The result type is `bool`.
        pub fn hasArgType(k: Kind) bool { unreachable; }

        /// Call `std.zig.Zir.Inst.UnionDecl.Kind.layout(k: Kind)`. The result type is `std.lang.Type.ContainerLayout`.
        pub fn layout(k: Kind) std.lang.Type.ContainerLayout { unreachable; }
      };
    };

    /// Trailing:
    /// 0. captures_len: u32, // if has_captures_len
    /// 1. decls_len: u32, // if has_decls_len
    /// 2. capture: Capture, // for every captures_len
    /// 3. capture_name: NullTerminatedString // for every captures_len
    /// 4. decl: Index, // for every decls_len; points to a `declaration` instruction
    pub const OpaqueDecl = struct {

      /// Field of `std.zig.Zir.Inst.OpaqueDecl` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.OpaqueDecl` with type `u32`.
      src_column: u32,

      /// This node provides a new absolute baseline node for all instructions within this struct.
      src_node: Ast.Node.Index,

      /// The `std.zig.Zir.Inst.OpaqueDecl.Small` struct in `std.zig.Zir.Inst.OpaqueDecl`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.OpaqueDecl.Small` with type `bool`.
        has_captures_len: bool,

        /// Field of `std.zig.Zir.Inst.OpaqueDecl.Small` with type `bool`.
        has_decls_len: bool,

        /// Field of `std.zig.Zir.Inst.OpaqueDecl.Small` with type `NameStrategy`.
        name_strategy: NameStrategy,

        /// Field of `std.zig.Zir.Inst.OpaqueDecl.Small` with type `u12`. Defaults to `0`.
        _: u12,
      };
    };

    /// Trailing:
    /// 1. fields: { // for every `fields_len` (stored in `extended.small`)
    ///        type: Inst.Ref,
    ///        init: Inst.Ref, // `.none` for non-`comptime` fields
    ///    }
    pub const TupleDecl = struct {

      /// Field of `std.zig.Zir.Inst.TupleDecl` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,
    };

    /// Trailing:
    /// 0. field_name: NullTerminatedString // for every fields_len
    pub const ErrorSetDecl = struct {

      /// Field of `std.zig.Zir.Inst.ErrorSetDecl` with type `u32`.
      fields_len: u32,
    };

    /// A f128 value, broken up into 4 u32 parts.
    pub const Float128 = struct {

      /// Field of `std.zig.Zir.Inst.Float128` with type `u32`.
      piece0: u32,

      /// Field of `std.zig.Zir.Inst.Float128` with type `u32`.
      piece1: u32,

      /// Field of `std.zig.Zir.Inst.Float128` with type `u32`.
      piece2: u32,

      /// Field of `std.zig.Zir.Inst.Float128` with type `u32`.
      piece3: u32,

      /// Call `std.zig.Zir.Inst.Float128.get(self: Float128)`. The result type is `f128`.
      pub fn get(self: Float128) f128 { unreachable; }
    };

    /// Trailing is an item per field.
    pub const StructInit = struct {

      /// If this is an anonymous initialization (the operand is poison), this instruction becomes the owner of a type.
      /// To resolve source locations, we need an absolute source node.
      abs_node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.StructInit` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.StructInit` with type `u32`.
      src_column: u32,

      /// Field of `std.zig.Zir.Inst.StructInit` with type `u32`.
      fields_len: u32,

      /// The `std.zig.Zir.Inst.StructInit.Item` struct in `std.zig.Zir.Inst.StructInit`.
      pub const Item = struct {

        /// The `struct_init_field_type` ZIR instruction for this field init.
        field_type: Index,

        /// The field init expression to be used as the field value. This value will be coerced
        /// to the field type if not already.
        init: Ref,
      };
    };

    /// Trailing is an Item per field.
    /// TODO make this instead array of inits followed by array of names because
    /// it will be simpler Sema code and better for CPU cache.
    pub const StructInitAnon = struct {

      /// This is an anonymous initialization, meaning this instruction becomes the owner of a type.
      /// To resolve source locations, we need an absolute source node.
      abs_node: Ast.Node.Index,

      /// Field of `std.zig.Zir.Inst.StructInitAnon` with type `u32`.
      src_line: u32,

      /// Field of `std.zig.Zir.Inst.StructInitAnon` with type `u32`.
      src_column: u32,

      /// Field of `std.zig.Zir.Inst.StructInitAnon` with type `u32`.
      fields_len: u32,

      /// The `std.zig.Zir.Inst.StructInitAnon.Item` struct in `std.zig.Zir.Inst.StructInitAnon`.
      pub const Item = struct {

        /// Null-terminated string table index.
        field_name: NullTerminatedString,

        /// The field init expression to be used as the field value.
        init: Ref,
      };
    };

    /// The `std.zig.Zir.Inst.FieldType` struct in `std.zig.Zir.Inst`.
    pub const FieldType = struct {

      /// Field of `std.zig.Zir.Inst.FieldType` with type `Ref`.
      container_type: Ref,

      /// Offset into `string_bytes`, null terminated.
      name_start: NullTerminatedString,
    };

    /// The `std.zig.Zir.Inst.FieldTypeRef` struct in `std.zig.Zir.Inst`.
    pub const FieldTypeRef = struct {

      /// Field of `std.zig.Zir.Inst.FieldTypeRef` with type `Ref`.
      container_type: Ref,

      /// Field of `std.zig.Zir.Inst.FieldTypeRef` with type `Ref`.
      field_name: Ref,
    };

    /// The `std.zig.Zir.Inst.Cmpxchg` struct in `std.zig.Zir.Inst`.
    pub const Cmpxchg = struct {

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ref`.
      ptr: Ref,

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ref`.
      expected_value: Ref,

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ref`.
      new_value: Ref,

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ref`.
      success_order: Ref,

      /// Field of `std.zig.Zir.Inst.Cmpxchg` with type `Ref`.
      failure_order: Ref,
    };

    /// The `std.zig.Zir.Inst.AtomicRmw` struct in `std.zig.Zir.Inst`.
    pub const AtomicRmw = struct {

      /// Field of `std.zig.Zir.Inst.AtomicRmw` with type `Ref`.
      ptr: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicRmw` with type `Ref`.
      operation: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicRmw` with type `Ref`.
      operand: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicRmw` with type `Ref`.
      ordering: Ref,
    };

    /// The `std.zig.Zir.Inst.UnionInit` struct in `std.zig.Zir.Inst`.
    pub const UnionInit = struct {

      /// Field of `std.zig.Zir.Inst.UnionInit` with type `Ref`.
      union_type: Ref,

      /// Field of `std.zig.Zir.Inst.UnionInit` with type `Ref`.
      field_name: Ref,

      /// Field of `std.zig.Zir.Inst.UnionInit` with type `Ref`.
      init: Ref,
    };

    /// The `std.zig.Zir.Inst.AtomicStore` struct in `std.zig.Zir.Inst`.
    pub const AtomicStore = struct {

      /// Field of `std.zig.Zir.Inst.AtomicStore` with type `Ref`.
      ptr: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicStore` with type `Ref`.
      operand: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicStore` with type `Ref`.
      ordering: Ref,
    };

    /// The `std.zig.Zir.Inst.AtomicLoad` struct in `std.zig.Zir.Inst`.
    pub const AtomicLoad = struct {

      /// Field of `std.zig.Zir.Inst.AtomicLoad` with type `Ref`.
      elem_type: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicLoad` with type `Ref`.
      ptr: Ref,

      /// Field of `std.zig.Zir.Inst.AtomicLoad` with type `Ref`.
      ordering: Ref,
    };

    /// The `std.zig.Zir.Inst.MulAdd` struct in `std.zig.Zir.Inst`.
    pub const MulAdd = struct {

      /// Field of `std.zig.Zir.Inst.MulAdd` with type `Ref`.
      mulend1: Ref,

      /// Field of `std.zig.Zir.Inst.MulAdd` with type `Ref`.
      mulend2: Ref,

      /// Field of `std.zig.Zir.Inst.MulAdd` with type `Ref`.
      addend: Ref,
    };

    /// The `std.zig.Zir.Inst.FieldParentPtr` struct in `std.zig.Zir.Inst`.
    pub const FieldParentPtr = struct {

      /// Field of `std.zig.Zir.Inst.FieldParentPtr` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.FieldParentPtr` with type `Ref`.
      parent_ptr_type: Ref,

      /// Field of `std.zig.Zir.Inst.FieldParentPtr` with type `Ref`.
      field_name: Ref,

      /// Field of `std.zig.Zir.Inst.FieldParentPtr` with type `Ref`.
      field_ptr: Ref,
    };

    /// The `std.zig.Zir.Inst.Shuffle` struct in `std.zig.Zir.Inst`.
    pub const Shuffle = struct {

      /// Field of `std.zig.Zir.Inst.Shuffle` with type `Ref`.
      elem_type: Ref,

      /// Field of `std.zig.Zir.Inst.Shuffle` with type `Ref`.
      a: Ref,

      /// Field of `std.zig.Zir.Inst.Shuffle` with type `Ref`.
      b: Ref,

      /// Field of `std.zig.Zir.Inst.Shuffle` with type `Ref`.
      mask: Ref,
    };

    /// The `std.zig.Zir.Inst.Select` struct in `std.zig.Zir.Inst`.
    pub const Select = struct {

      /// Field of `std.zig.Zir.Inst.Select` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.Select` with type `Ref`.
      elem_type: Ref,

      /// Field of `std.zig.Zir.Inst.Select` with type `Ref`.
      pred: Ref,

      /// Field of `std.zig.Zir.Inst.Select` with type `Ref`.
      a: Ref,

      /// Field of `std.zig.Zir.Inst.Select` with type `Ref`.
      b: Ref,
    };

    /// Trailing: inst: Index // for every body_len
    pub const Param = struct {

      /// Null-terminated string index.
      name: NullTerminatedString,

      /// Field of `std.zig.Zir.Inst.Param` with type `Type`.
      type: Type,

      /// The `std.zig.Zir.Inst.Param.Type` struct in `std.zig.Zir.Inst.Param`.
      pub const Type = struct {

        /// The body contains the type of the parameter.
        body_len: u31,

        /// Whether the type is generic, i.e. refers to one or more previous parameters.
        is_generic: bool,
      };
    };

    /// Trailing:
    /// 0. type_inst: Ref,  // if small 0b000X is set
    /// 1. align_inst: Ref, // if small 0b00X0 is set
    pub const AllocExtended = struct {

      /// Field of `std.zig.Zir.Inst.AllocExtended` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,

      /// The `std.zig.Zir.Inst.AllocExtended.Small` struct in `std.zig.Zir.Inst.AllocExtended`.
      pub const Small = struct {

        /// Field of `std.zig.Zir.Inst.AllocExtended.Small` with type `bool`.
        has_type: bool,

        /// Field of `std.zig.Zir.Inst.AllocExtended.Small` with type `bool`.
        has_align: bool,

        /// Field of `std.zig.Zir.Inst.AllocExtended.Small` with type `bool`.
        is_const: bool,

        /// Field of `std.zig.Zir.Inst.AllocExtended.Small` with type `bool`.
        is_comptime: bool,

        /// Field of `std.zig.Zir.Inst.AllocExtended.Small` with type `u12`. Defaults to `0`.
        _: u12,
      };
    };

    /// The `std.zig.Zir.Inst.Export` struct in `std.zig.Zir.Inst`.
    pub const Export = struct {

      /// Field of `std.zig.Zir.Inst.Export` with type `Ref`.
      exported: Ref,

      /// Field of `std.zig.Zir.Inst.Export` with type `Ref`.
      options: Ref,
    };

    /// Trailing: `CompileErrors.Item` for each `items_len`.
    pub const CompileErrors = struct {

      /// Field of `std.zig.Zir.Inst.CompileErrors` with type `u32`.
      items_len: u32,

      /// Trailing: `note_payload_index: u32` for each `notes_len`.
      /// It's a payload index of another `Item`.
      pub const Item = struct {

        /// null terminated string index
        msg: NullTerminatedString,

        /// Field of `std.zig.Zir.Inst.CompileErrors.Item` with type `Ast.Node.OptionalIndex`.
        node: Ast.Node.OptionalIndex,

        /// If node is .none then this will be populated.
        token: Ast.OptionalTokenIndex,

        /// Can be used in combination with `token`.
        byte_offset: u32,

        /// 0 or a payload index of a `Block`, each is a payload
        /// index of another `Item`.
        notes: u32,

        /// Call `std.zig.Zir.Inst.CompileErrors.Item.notesLen(item: Item, zir: Zir)`. The result type is `u32`.
        pub fn notesLen(item: Item, zir: Zir) u32 { unreachable; }
      };
    };

    /// Trailing: for each `imports_len` there is an Item
    pub const Imports = struct {

      /// Field of `std.zig.Zir.Inst.Imports` with type `u32`.
      imports_len: u32,

      /// The `std.zig.Zir.Inst.Imports.Item` struct in `std.zig.Zir.Inst.Imports`.
      pub const Item = struct {

        /// null terminated string index
        name: NullTerminatedString,

        /// points to the import name
        token: Ast.TokenIndex,
      };
    };

    /// The `std.zig.Zir.Inst.LineColumn` struct in `std.zig.Zir.Inst`.
    pub const LineColumn = struct {

      /// Field of `std.zig.Zir.Inst.LineColumn` with type `u32`.
      line: u32,

      /// Field of `std.zig.Zir.Inst.LineColumn` with type `u32`.
      column: u32,
    };

    /// The `std.zig.Zir.Inst.ArrayInit` struct in `std.zig.Zir.Inst`.
    pub const ArrayInit = struct {

      /// Field of `std.zig.Zir.Inst.ArrayInit` with type `Ref`.
      ty: Ref,

      /// Field of `std.zig.Zir.Inst.ArrayInit` with type `u32`.
      init_count: u32,
    };

    /// The `std.zig.Zir.Inst.Src` struct in `std.zig.Zir.Inst`.
    pub const Src = struct {

      /// Field of `std.zig.Zir.Inst.Src` with type `Ast.Node.Offset`.
      node: Ast.Node.Offset,

      /// Field of `std.zig.Zir.Inst.Src` with type `u32`.
      line: u32,

      /// Field of `std.zig.Zir.Inst.Src` with type `u32`.
      column: u32,
    };

    /// The `std.zig.Zir.Inst.ValidateDestructure` struct in `std.zig.Zir.Inst`.
    pub const ValidateDestructure = struct {

      /// The value being destructured.
      operand: Ref,

      /// The `destructure_assign` node.
      destructure_node: Ast.Node.Offset,

      /// The expected field count.
      expect_len: u32,
    };

    /// The `std.zig.Zir.Inst.RestoreErrRetIndex` struct in `std.zig.Zir.Inst`.
    pub const RestoreErrRetIndex = struct {

      /// Field of `std.zig.Zir.Inst.RestoreErrRetIndex` with type `Ast.Node.Offset`.
      src_node: Ast.Node.Offset,

      /// If `.none`, restore the trace to its state upon function entry.
      block: Ref,

      /// If `.none`, restore unconditionally.
      operand: Ref,
    };

    /// The `std.zig.Zir.Inst.Import` struct in `std.zig.Zir.Inst`.
    pub const Import = struct {

      /// The result type of the import, or `.none` if none was available.
      res_ty: Ref,

      /// The import path.
      path: NullTerminatedString,
    };
  };

  /// `DeclContents` contains all "interesting" instructions found within a declaration by `findTrackable`.
  /// These instructions are partitioned into a few different sets, since this makes ZIR instruction mapping
  /// more effective.
  pub const DeclContents = struct {

    /// This is a simple optional because ZIR guarantees that a `func`/`func_inferred`/`func_fancy` instruction
    /// can only occur once per `declaration`.
    func_decl: ?Inst.Index,

    /// Field of `std.zig.Zir.DeclContents` with type `std.ArrayList(Inst.Index)`.
    type_decls: std.ArrayList(Inst.Index),

    /// Field of `std.zig.Zir.DeclContents` with type `std.ArrayList(Inst.Index)`.
    other: std.ArrayList(Inst.Index),

    /// Use `std.zig.Zir.DeclContents.init` from `std.zig.Zir.DeclContents`. See `Zir.zig` for the target-specific definition.
    pub const init: DeclContents = undefined;

    /// Call `std.zig.Zir.DeclContents.clear(contents: *DeclContents)`. The result type is `void`.
    pub fn clear(contents: *DeclContents) void { unreachable; }

    /// Call `std.zig.Zir.DeclContents.deinit(contents: *DeclContents, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(contents: *DeclContents, gpa: Allocator) void { unreachable; }
  };

  /// Find all tracked ZIR instructions, recursively, within a `declaration` instruction. Does not recurse through
  /// nested declarations; to find all declarations, call this function recursively on the type declarations discovered
  /// in `contents.type_decls`.
  ///
  /// This populates an `ArrayList` because an iterator would need to allocate memory anyway.
  pub fn findTrackable(zir: Zir, gpa: Allocator, contents: *DeclContents, decl_inst: Zir.Inst.Index) !void { unreachable; }

  /// `findTrackable` does not recurse into field expressions in a type. Instead, this function will
  /// scan specifically field expressions in a given type declaration for trackable ZIR instructions.
  pub fn findTrackableFields(zir: *const Zir, gpa: Allocator, contents: *DeclContents, type_decl_inst: Zir.Inst.Index) Allocator.Error!void { unreachable; }

  /// The `std.zig.Zir.FnInfo` struct in `std.zig.Zir`.
  pub const FnInfo = struct {

    /// Field of `std.zig.Zir.FnInfo` with type `[]const Inst.Index`.
    param_body: []const Inst.Index,

    /// Field of `std.zig.Zir.FnInfo` with type `Inst.Index`.
    param_body_inst: Inst.Index,

    /// Field of `std.zig.Zir.FnInfo` with type `[]const Inst.Index`.
    ret_ty_body: []const Inst.Index,

    /// Field of `std.zig.Zir.FnInfo` with type `[]const Inst.Index`.
    body: []const Inst.Index,

    /// Field of `std.zig.Zir.FnInfo` with type `Zir.Inst.Ref`.
    ret_ty_ref: Zir.Inst.Ref,

    /// Field of `std.zig.Zir.FnInfo` with type `bool`.
    ret_ty_is_generic: bool,

    /// Field of `std.zig.Zir.FnInfo` with type `u32`.
    total_params_len: u32,

    /// Field of `std.zig.Zir.FnInfo` with type `bool`.
    inferred_error_set: bool,
  };

  /// Call `std.zig.Zir.getParamBody(zir: Zir, fn_inst: Inst.Index)`. The result type is `[]const Zir.Inst.Index`.
  pub fn getParamBody(zir: Zir, fn_inst: Inst.Index) []const Zir.Inst.Index { unreachable; }

  /// Call `std.zig.Zir.getParamName(zir: Zir, param_inst: Inst.Index)`. The result type is `?NullTerminatedString`.
  pub fn getParamName(zir: Zir, param_inst: Inst.Index) ?NullTerminatedString { unreachable; }

  /// Call `std.zig.Zir.getFnInfo(zir: Zir, fn_inst: Inst.Index)`. The result type is `FnInfo`.
  pub fn getFnInfo(zir: Zir, fn_inst: Inst.Index) FnInfo { unreachable; }

  /// Call `std.zig.Zir.getDeclaration(zir: Zir, inst: Zir.Inst.Index)`. The result type is `Inst.Declaration.Unwrapped`.
  pub fn getDeclaration(zir: Zir, inst: Zir.Inst.Index) Inst.Declaration.Unwrapped { unreachable; }

  /// Call `std.zig.Zir.getAssociatedSrcHash(zir: Zir, inst: Zir.Inst.Index)`. The result type is `?std.zig.SrcHash`.
  pub fn getAssociatedSrcHash(zir: Zir, inst: Zir.Inst.Index) ?std.zig.SrcHash { unreachable; }

  /// Call `std.zig.Zir.getSwitchBlock(zir: *const Zir, switch_inst: Inst.Index)`. The result type is `UnwrappedSwitchBlock`.
  pub fn getSwitchBlock(zir: *const Zir, switch_inst: Inst.Index) UnwrappedSwitchBlock { unreachable; }

  /// Trailing (starting at `end`):
  /// 0. case_bodies: { // for each case in Case.Iterator.next()
  ///        prong_body: {
  ///            body_inst: Inst.Index, // for every case.prong_info.body_len,
  ///        }
  ///        item_body: { // for each body_len in case.item_infos
  ///            body_inst: Inst.Index, // for every body_len
  ///        }
  ///        range_bodies: { // for each .{first_info, last_info} in case.range_infos
  ///            first_body_inst: Inst.Index, // for every first_info.body_len
  ///            last_body_inst: Inst.Index, // for every last_info.body_len
  ///        }
  ///    }
  pub const UnwrappedSwitchBlock = struct {

    /// Either `catch`/`if` or `switch` operand.
    main_operand: Inst.Ref,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `Ast.Node.Offset`.
    switch_src_node_offset: Ast.Node.Offset,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `Ast.Node.OptionalOffset`.
    catch_or_if_src_node_offset: Ast.Node.OptionalOffset,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `Inst.OptionalIndex`.
    payload_capture_placeholder: Inst.OptionalIndex,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `Inst.OptionalIndex`.
    tag_capture_placeholder: Inst.OptionalIndex,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `bool`.
    has_continue: bool,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `bool`.
    any_maybe_runtime_capture: bool,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `?Case.NonErr`.
    non_err_case: ?Case.NonErr,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `?Case.Else`.
    else_case: ?Case.Else,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `bool`.
    has_under: bool,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `[]const Inst.SwitchBlock.ProngInfo`.
    prong_infos: []const Inst.SwitchBlock.ProngInfo,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `[]const u32`.
    multi_case_items_lens: []const u32,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `?[]const u32`.
    multi_case_ranges_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `[]const Inst.SwitchBlock.ItemInfo`.
    item_infos: []const Inst.SwitchBlock.ItemInfo,

    /// Field of `std.zig.Zir.UnwrappedSwitchBlock` with type `usize`.
    end: usize,

    /// Call `std.zig.Zir.UnwrappedSwitchBlock.anyRanges(unwrapped: *const UnwrappedSwitchBlock)`. The result type is `bool`.
    pub fn anyRanges(unwrapped: *const UnwrappedSwitchBlock) bool { unreachable; }

    /// Call `std.zig.Zir.UnwrappedSwitchBlock.scalarCasesLen(unwrapped: *const UnwrappedSwitchBlock)`. The result type is `u32`.
    pub fn scalarCasesLen(unwrapped: *const UnwrappedSwitchBlock) u32 { unreachable; }

    /// Call `std.zig.Zir.UnwrappedSwitchBlock.multiCasesLen(unwrapped: *const UnwrappedSwitchBlock)`. The result type is `u32`.
    pub fn multiCasesLen(unwrapped: *const UnwrappedSwitchBlock) u32 { unreachable; }

    /// Call `std.zig.Zir.UnwrappedSwitchBlock.totalItemsLen(unwrapped: *const UnwrappedSwitchBlock)`. The result type is `u32`.
    pub fn totalItemsLen(unwrapped: *const UnwrappedSwitchBlock) u32 { unreachable; }

    /// The `std.zig.Zir.UnwrappedSwitchBlock.Case` struct in `std.zig.Zir.UnwrappedSwitchBlock`.
    pub const Case = struct {

      /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case` with type `Case.Index`.
      index: Case.Index,

      /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case` with type `Inst.SwitchBlock.ProngInfo`.
      prong_info: Inst.SwitchBlock.ProngInfo,

      /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case` with type `[]const Inst.SwitchBlock.ItemInfo`.
      item_infos: []const Inst.SwitchBlock.ItemInfo,

      /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case` with type `[]const [2]Inst.SwitchBlock.ItemInfo`.
      range_infos: []const [2]Inst.SwitchBlock.ItemInfo,

      /// The `std.zig.Zir.UnwrappedSwitchBlock.Case.Index` struct in `std.zig.Zir.UnwrappedSwitchBlock.Case`.
      pub const Index = struct {

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Index` with type `enum(u1) { scalar, multi }`.
        kind: enum(u1) { scalar, multi },

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Index` with type `u31`.
        value: u31,
      };

      /// The `std.zig.Zir.UnwrappedSwitchBlock.Case.NonErr` struct in `std.zig.Zir.UnwrappedSwitchBlock.Case`.
      pub const NonErr = struct {

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.NonErr` with type `[]const Inst.Index`.
        body: []const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.NonErr` with type `Inst.SwitchBlock.ProngInfo.Capture`.
        capture: Inst.SwitchBlock.ProngInfo.Capture,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.NonErr` with type `bool`.
        operand_is_ref: bool,
      };

      /// The `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` struct in `std.zig.Zir.UnwrappedSwitchBlock.Case`.
      pub const Else = struct {

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `Case.Index`.
        index: Case.Index,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `[]const Inst.Index`.
        body: []const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `Inst.SwitchBlock.ProngInfo.Capture`.
        capture: Inst.SwitchBlock.ProngInfo.Capture,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `bool`.
        is_inline: bool,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `bool`.
        has_tag_capture: bool,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Else` with type `bool`.
        is_simple_noreturn: bool,
      };

      /// The `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` struct in `std.zig.Zir.UnwrappedSwitchBlock.Case`.
      pub const Iterator = struct {

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` with type `u32`.
        next_idx: u32,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` with type `[]const Inst.SwitchBlock.ProngInfo`.
        prong_infos: []const Inst.SwitchBlock.ProngInfo,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` with type `[]const u32`.
        multi_case_items_lens: []const u32,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` with type `?[]const u32`.
        multi_case_ranges_lens: ?[]const u32,

        /// Field of `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator` with type `[]const Inst.SwitchBlock.ItemInfo`.
        item_infos: []const Inst.SwitchBlock.ItemInfo,

        /// Call `std.zig.Zir.UnwrappedSwitchBlock.Case.Iterator.next(it: *Iterator)`. The result type is `?Case`.
        pub fn next(it: *Iterator) ?Case { unreachable; }
      };
    };

    /// Call `std.zig.Zir.UnwrappedSwitchBlock.iterateCases(unwrapped: UnwrappedSwitchBlock)`. The result type is `Case.Iterator`.
    pub fn iterateCases(unwrapped: UnwrappedSwitchBlock) Case.Iterator { unreachable; }
  };

  /// When the ZIR update tracking logic must be modified to consider new instructions,
  /// change this constant to trigger compile errors at all relevant locations.
  pub const inst_tracking_version = 0;

  /// Asserts that a ZIR instruction is tracked across incremental updates, and
  /// thus may be given an `InternPool.TrackedInst`.
  pub fn assertTrackable(zir: Zir, inst_idx: Zir.Inst.Index) void { unreachable; }

  /// Call `std.zig.Zir.typeDecls(zir: Zir, type_decl: Inst.Index)`. The result type is `[]const Zir.Inst.Index`.
  pub fn typeDecls(zir: Zir, type_decl: Inst.Index) []const Zir.Inst.Index { unreachable; }

  /// Call `std.zig.Zir.getStructDecl(zir: *const Zir, struct_decl: Inst.Index)`. The result type is `UnwrappedStructDecl`.
  pub fn getStructDecl(zir: *const Zir, struct_decl: Inst.Index) UnwrappedStructDecl { unreachable; }

  /// The `std.zig.Zir.UnwrappedStructDecl` struct in `std.zig.Zir`.
  pub const UnwrappedStructDecl = struct {

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `u32`.
    src_line: u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `u32`.
    src_column: u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `Ast.Node.Index`.
    src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `Inst.NameStrategy`.
    name_strategy: Inst.NameStrategy,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `Ast.Node.Index`.
    arg_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `Ast.Node.Index`.
    fields_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const Inst.Capture`.
    captures: []const Inst.Capture,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const NullTerminatedString`.
    capture_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const Inst.Index`.
    decls: []const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `std.lang.Type.ContainerLayout`.
    layout: std.lang.Type.ContainerLayout,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `?[]const Inst.Index`.
    backing_int_type_body: ?[]const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const NullTerminatedString`.
    field_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const u32`.
    field_type_body_lens: []const u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `?[]const u32`.
    field_align_body_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `?[]const u32`.
    field_default_body_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `?[]const u32`.
    field_comptime_bits: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedStructDecl` with type `[]const Inst.Index`.
    field_bodies_overlong: []const Inst.Index,

    /// Call `std.zig.Zir.UnwrappedStructDecl.iterateFields(struct_decl: UnwrappedStructDecl)`. The result type is `FieldIterator`.
    pub fn iterateFields(struct_decl: UnwrappedStructDecl) FieldIterator { unreachable; }

    /// The `std.zig.Zir.UnwrappedStructDecl.FieldIterator` struct in `std.zig.Zir.UnwrappedStructDecl`.
    pub const FieldIterator = struct {

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `u32`.
      next_idx: u32,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `[]const NullTerminatedString`.
      names: []const NullTerminatedString,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `[]const u32`.
      type_body_lens: []const u32,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `?[]const u32`.
      align_body_lens: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `?[]const u32`.
      default_body_lens: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `?[]const u32`.
      comptime_bits: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator` with type `[]const Inst.Index`.
      bodies_overlong: []const Inst.Index,

      /// The `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` struct in `std.zig.Zir.UnwrappedStructDecl.FieldIterator`.
      pub const Field = struct {

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `u32`.
        idx: u32,

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `NullTerminatedString`.
        name: NullTerminatedString,

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `[]const Inst.Index`.
        type_body: []const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        align_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        default_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedStructDecl.FieldIterator.Field` with type `bool`.
        is_comptime: bool,
      };

      /// Call `std.zig.Zir.UnwrappedStructDecl.FieldIterator.next(it: *FieldIterator)`. The result type is `?Field`.
      pub fn next(it: *FieldIterator) ?Field { unreachable; }
    };
  };

  /// Call `std.zig.Zir.getUnionDecl(zir: *const Zir, union_decl: Inst.Index)`. The result type is `UnwrappedUnionDecl`.
  pub fn getUnionDecl(zir: *const Zir, union_decl: Inst.Index) UnwrappedUnionDecl { unreachable; }

  /// The `std.zig.Zir.UnwrappedUnionDecl` struct in `std.zig.Zir`.
  pub const UnwrappedUnionDecl = struct {

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `u32`.
    src_line: u32,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `u32`.
    src_column: u32,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `Ast.Node.Index`.
    src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `Inst.NameStrategy`.
    name_strategy: Inst.NameStrategy,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `Ast.Node.Index`.
    arg_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `Ast.Node.Index`.
    fields_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const Inst.Capture`.
    captures: []const Inst.Capture,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const NullTerminatedString`.
    capture_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const Inst.Index`.
    decls: []const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `Inst.UnionDecl.Kind`.
    kind: Inst.UnionDecl.Kind,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `?[]const Inst.Index`.
    arg_type_body: ?[]const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const NullTerminatedString`.
    field_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const u32`.
    field_type_body_lens: []const u32,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `?[]const u32`.
    field_align_body_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `?[]const u32`.
    field_value_body_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedUnionDecl` with type `[]const Inst.Index`.
    field_bodies_overlong: []const Inst.Index,

    /// Call `std.zig.Zir.UnwrappedUnionDecl.iterateFields(union_decl: UnwrappedUnionDecl)`. The result type is `FieldIterator`.
    pub fn iterateFields(union_decl: UnwrappedUnionDecl) FieldIterator { unreachable; }

    /// The `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` struct in `std.zig.Zir.UnwrappedUnionDecl`.
    pub const FieldIterator = struct {

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `u32`.
      next_idx: u32,

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `[]const NullTerminatedString`.
      names: []const NullTerminatedString,

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `[]const u32`.
      type_body_lens: []const u32,

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `?[]const u32`.
      align_body_lens: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `?[]const u32`.
      value_body_lens: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator` with type `[]const Inst.Index`.
      bodies_overlong: []const Inst.Index,

      /// The `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` struct in `std.zig.Zir.UnwrappedUnionDecl.FieldIterator`.
      pub const Field = struct {

        /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` with type `u32`.
        idx: u32,

        /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` with type `NullTerminatedString`.
        name: NullTerminatedString,

        /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        type_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        align_body: ?[]const Inst.Index,

        /// Field of `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        value_body: ?[]const Inst.Index,
      };

      /// Call `std.zig.Zir.UnwrappedUnionDecl.FieldIterator.next(it: *FieldIterator)`. The result type is `?Field`.
      pub fn next(it: *FieldIterator) ?Field { unreachable; }
    };
  };

  /// Call `std.zig.Zir.getEnumDecl(zir: *const Zir, enum_decl: Inst.Index)`. The result type is `UnwrappedEnumDecl`.
  pub fn getEnumDecl(zir: *const Zir, enum_decl: Inst.Index) UnwrappedEnumDecl { unreachable; }

  /// The `std.zig.Zir.UnwrappedEnumDecl` struct in `std.zig.Zir`.
  pub const UnwrappedEnumDecl = struct {

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `u32`.
    src_line: u32,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `u32`.
    src_column: u32,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `Ast.Node.Index`.
    src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `Inst.NameStrategy`.
    name_strategy: Inst.NameStrategy,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `Ast.Node.Index`.
    arg_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `Ast.Node.Index`.
    fields_baseline_src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `[]const Inst.Capture`.
    captures: []const Inst.Capture,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `[]const NullTerminatedString`.
    capture_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `[]const Inst.Index`.
    decls: []const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `?[]const Inst.Index`.
    tag_type_body: ?[]const Inst.Index,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `bool`.
    nonexhaustive: bool,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `[]const NullTerminatedString`.
    field_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `?[]const u32`.
    field_value_body_lens: ?[]const u32,

    /// Field of `std.zig.Zir.UnwrappedEnumDecl` with type `[]const Inst.Index`.
    field_bodies_overlong: []const Inst.Index,

    /// Call `std.zig.Zir.UnwrappedEnumDecl.iterateFields(enum_decl: UnwrappedEnumDecl)`. The result type is `FieldIterator`.
    pub fn iterateFields(enum_decl: UnwrappedEnumDecl) FieldIterator { unreachable; }

    /// The `std.zig.Zir.UnwrappedEnumDecl.FieldIterator` struct in `std.zig.Zir.UnwrappedEnumDecl`.
    pub const FieldIterator = struct {

      /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator` with type `u32`.
      next_idx: u32,

      /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator` with type `[]const NullTerminatedString`.
      names: []const NullTerminatedString,

      /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator` with type `?[]const u32`.
      value_body_lens: ?[]const u32,

      /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator` with type `[]const Inst.Index`.
      bodies_overlong: []const Inst.Index,

      /// The `std.zig.Zir.UnwrappedEnumDecl.FieldIterator.Field` struct in `std.zig.Zir.UnwrappedEnumDecl.FieldIterator`.
      pub const Field = struct {

        /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator.Field` with type `u32`.
        idx: u32,

        /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator.Field` with type `NullTerminatedString`.
        name: NullTerminatedString,

        /// Field of `std.zig.Zir.UnwrappedEnumDecl.FieldIterator.Field` with type `?[]const Inst.Index`.
        value_body: ?[]const Inst.Index,
      };

      /// Call `std.zig.Zir.UnwrappedEnumDecl.FieldIterator.next(it: *FieldIterator)`. The result type is `?Field`.
      pub fn next(it: *FieldIterator) ?Field { unreachable; }
    };
  };

  /// Call `std.zig.Zir.getOpaqueDecl(zir: *const Zir, opaque_decl: Inst.Index)`. The result type is `UnwrappedOpaqueDecl`.
  pub fn getOpaqueDecl(zir: *const Zir, opaque_decl: Inst.Index) UnwrappedOpaqueDecl { unreachable; }

  /// The `std.zig.Zir.UnwrappedOpaqueDecl` struct in `std.zig.Zir`.
  pub const UnwrappedOpaqueDecl = struct {

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `u32`.
    src_line: u32,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `u32`.
    src_column: u32,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `Ast.Node.Index`.
    src_node: Ast.Node.Index,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `Inst.NameStrategy`.
    name_strategy: Inst.NameStrategy,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `[]const Inst.Capture`.
    captures: []const Inst.Capture,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `[]const NullTerminatedString`.
    capture_names: []const NullTerminatedString,

    /// Field of `std.zig.Zir.UnwrappedOpaqueDecl` with type `[]const Inst.Index`.
    decls: []const Inst.Index,
  };
};
