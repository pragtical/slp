const std = @import("std");

/// Lower level control over serialization, you can create a new instance with `serializer`.
///
/// Useful when you want control over which fields are serialized, how they're represented,
/// or want to write a ZON object that does not exist in memory.
///
/// You can serialize values with `value`. To serialize recursive types, the following are provided:
/// * `valueMaxDepth`
/// * `valueArbitraryDepth`
///
/// You can also serialize values using specific notations:
/// * `int`
/// * `float`
/// * `codePoint`
/// * `tuple`
/// * `tupleMaxDepth`
/// * `tupleArbitraryDepth`
/// * `string`
/// * `multilineString`
///
/// For manual serialization of containers, see:
/// * `beginStruct`
/// * `beginTuple`
pub const Serializer = struct {

  /// Use `std.zon.Serializer.Error` from `std.zon.Serializer`. Defined as `Writer.Error`.
  pub const Error = Writer.Error;

  /// Use `std.zon.Serializer.DepthError` from `std.zon.Serializer`. Defined as `Error || error{ExceededMaxDepth}`.
  pub const DepthError = Error || error{ExceededMaxDepth};

  /// The `std.zon.Serializer.Options` struct in `std.zon.Serializer`.
  pub const Options = struct {

    /// If false, only syntactically necessary whitespace is emitted.
    whitespace: bool,
  };

  /// Options for manual serialization of container types.
  pub const ContainerOptions = struct {
  };

  /// Options for serialization of an individual value.
  ///
  /// See `SerializeOptions` for more information on these options.
  pub const ValueOptions = struct {

    /// Field of `std.zon.Serializer.ValueOptions` with type `EmitCodepointLiterals`. Defaults to `.never`.
    emit_codepoint_literals: EmitCodepointLiterals,

    /// Field of `std.zon.Serializer.ValueOptions` with type `bool`. Defaults to `false`.
    emit_strings_as_containers: bool,

    /// Field of `std.zon.Serializer.ValueOptions` with type `bool`. Defaults to `true`.
    emit_default_optional_fields: bool,

    /// Field of `std.zon.Serializer.ValueOptions` with type `bool`. Defaults to `false`.
    escape_non_ascii: bool,
  };

  /// Determines when to emit Unicode code point literals as opposed to integer literals.
  pub const EmitCodepointLiterals = enum {

    /// Never emit Unicode code point literals.
    never,

    /// Emit Unicode code point literals for any `u8` in the printable ASCII range.
    printable_ascii,

    /// Emit Unicode code point literals for any unsigned integer with 21 bits or fewer
    /// whose value is a valid non-surrogate code point.
    always,
  };

  /// Serialize a value, similar to `serialize`.
  pub fn value(self: *Serializer, val: anytype, options: ValueOptions) Error!void { unreachable; }

  /// Serialize a value, similar to `serializeMaxDepth`.
  /// Can return `error.ExceededMaxDepth`.
  pub fn valueMaxDepth(self: *Serializer, val: anytype, options: ValueOptions, depth: usize) DepthError!void { unreachable; }

  /// Serialize a value, similar to `serializeArbitraryDepth`.
  pub fn valueArbitraryDepth(self: *Serializer, val: anytype, options: ValueOptions) Error!void { unreachable; }

  /// Serialize an integer.
  pub fn int(self: *Serializer, val: anytype) Error!void { unreachable; }

  /// Serialize a float.
  pub fn float(self: *Serializer, val: anytype) Error!void { unreachable; }

  /// Serialize `name` as an identifier prefixed with `.`.
  ///
  /// Escapes the identifier if necessary.
  pub fn ident(self: *Serializer, name: []const u8) Error!void { unreachable; }

  /// Use `std.zon.Serializer.CodePointError` from `std.zon.Serializer`. Defined as `Error || error{InvalidCodepoint}`.
  pub const CodePointError = Error || error{InvalidCodepoint};

  /// Options for formatting code points.
  pub const CodePointOptions = struct {

    /// Field of `std.zon.Serializer.CodePointOptions` with type `bool`. Defaults to `false`.
    escape_non_ascii: bool,
  };

  /// Serialize `val` as a Unicode codepoint.
  ///
  /// Returns `error.InvalidCodepoint` if `val` is not a valid Unicode codepoint.
  pub fn codePoint(self: *Serializer, val: u21, options: CodePointOptions) CodePointError!void { unreachable; }

  /// Like `value`, but always serializes `val` as a tuple.
  ///
  /// Will fail at comptime if `val` is not a tuple, array, pointer to an array, or slice.
  pub fn tuple(self: *Serializer, val: anytype, options: ValueOptions) Error!void { unreachable; }

  /// Like `tuple`, but recursive types are allowed.
  ///
  /// Returns `error.ExceededMaxDepth` if `depth` is exceeded.
  pub fn tupleMaxDepth(self: *Serializer, val: anytype, options: ValueOptions, depth: usize) DepthError!void { unreachable; }

  /// Like `tuple`, but recursive types are allowed.
  ///
  /// It is the caller's responsibility to ensure that `val` does not contain cycles.
  pub fn tupleArbitraryDepth(self: *Serializer, val: anytype, options: ValueOptions) Error!void { unreachable; }

  /// The `std.zon.Serializer.StringOptions` struct in `std.zon.Serializer`.
  pub const StringOptions = struct {

    /// Field of `std.zon.Serializer.StringOptions` with type `bool`. Defaults to `false`.
    escape_non_ascii: bool,
  };

  /// Like `value`, but always serializes `val` as a string.
  pub fn string(self: *Serializer, val: []const u8, options: StringOptions) Writer.Error!void { unreachable; }

  /// Options for formatting multiline strings.
  pub const MultilineStringOptions = struct {

    /// If top level is true, whitespace before and after the multiline string is elided.
    /// If it is true, a newline is printed, then the value, followed by a newline, and if
    /// whitespace is true any necessary indentation follows.
    top_level: bool,
  };

  /// Use `std.zon.Serializer.MultilineStringError` from `std.zon.Serializer`. Defined as `Error || error{InnerCarriageReturn}`.
  pub const MultilineStringError = Error || error{InnerCarriageReturn};

  /// Like `value`, but always serializes to a multiline string literal.
  ///
  /// Returns `error.InnerCarriageReturn` if `val` contains a CR not followed by a newline,
  /// since multiline strings cannot represent CR without a following newline.
  pub fn multilineString(self: *Serializer, val: []const u8, options: MultilineStringOptions) MultilineStringError!void { unreachable; }

  /// Create a `Struct` for writing ZON structs field by field.
  pub fn beginStruct(self: *Serializer, options: ContainerOptions) Error!Struct { unreachable; }

  /// Creates a `Tuple` for writing ZON tuples field by field.
  pub fn beginTuple(self: *Serializer, options: ContainerOptions) Error!Tuple { unreachable; }

  /// Writes ZON tuples field by field.
  pub const Tuple = struct {

    /// Field of `std.zon.Serializer.Tuple` with type `Container`.
    container: Container,

    /// Finishes serializing the tuple.
    ///
    /// Prints a trailing comma as configured when appropriate, and the closing bracket.
    pub fn end(self: *Tuple) Error!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by `value`.
    pub fn field(self: *Tuple, val: anytype, options: ValueOptions) Error!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by `valueMaxDepth`.
    /// Returns `error.ExceededMaxDepth` if `depth` is exceeded.
    pub fn fieldMaxDepth(self: *Tuple, val: anytype, options: ValueOptions, depth: usize) DepthError!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by
    /// `valueArbitraryDepth`.
    pub fn fieldArbitraryDepth(self: *Tuple, val: anytype, options: ValueOptions) Error!void { unreachable; }

    /// Starts a field with a struct as a value. Returns the struct.
    pub fn beginStructField(self: *Tuple, options: ContainerOptions) Error!Struct { unreachable; }

    /// Starts a field with a tuple as a value. Returns the tuple.
    pub fn beginTupleField(self: *Tuple, options: ContainerOptions) Error!Tuple { unreachable; }

    /// Print a field prefix. This prints any necessary commas, and whitespace as
    /// configured. Useful if you want to serialize the field value yourself.
    pub fn fieldPrefix(self: *Tuple) Error!void { unreachable; }
  };

  /// Writes ZON structs field by field.
  pub const Struct = struct {

    /// Field of `std.zon.Serializer.Struct` with type `Container`.
    container: Container,

    /// Finishes serializing the struct.
    ///
    /// Prints a trailing comma as configured when appropriate, and the closing bracket.
    pub fn end(self: *Struct) Error!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by `value`.
    pub fn field(self: *Struct, name: []const u8, val: anytype, options: ValueOptions) Error!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by `valueMaxDepth`.
    /// Returns `error.ExceededMaxDepth` if `depth` is exceeded.
    pub fn fieldMaxDepth(self: *Struct, name: []const u8, val: anytype, options: ValueOptions, depth: usize) DepthError!void { unreachable; }

    /// Serialize a field. Equivalent to calling `fieldPrefix` followed by
    /// `valueArbitraryDepth`.
    pub fn fieldArbitraryDepth(self: *Struct, name: []const u8, val: anytype, options: ValueOptions) Error!void { unreachable; }

    /// Starts a field with a struct as a value. Returns the struct.
    pub fn beginStructField(self: *Struct, name: []const u8, options: ContainerOptions) Error!Struct { unreachable; }

    /// Starts a field with a tuple as a value. Returns the tuple.
    pub fn beginTupleField(self: *Struct, name: []const u8, options: ContainerOptions) Error!Tuple { unreachable; }

    /// Print a field prefix. This prints any necessary commas, the field name (escaped if
    /// necessary) and whitespace as configured. Useful if you want to serialize the field
    /// value yourself.
    pub fn fieldPrefix(self: *Struct, name: []const u8) Error!void { unreachable; }
  };
};
