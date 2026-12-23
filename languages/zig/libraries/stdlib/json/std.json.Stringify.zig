const std = @import("std");

/// Writes JSON ([RFC8259](https://tools.ietf.org/html/rfc8259)) formatted data
/// to a stream.
///
/// The sequence of method calls to write JSON content must follow this grammar:
/// ```
///  <once> = <value>
///  <value> =
///    | <object>
///    | <array>
///    | write
///    | print
///    | <writeRawStream>
///  <object> = beginObject ( <field> <value> )* endObject
///  <field> = objectField | objectFieldRaw | <objectFieldRawStream>
///  <array> = beginArray ( <value> )* endArray
///  <writeRawStream> = beginWriteRaw ( stream.writeAll )* endWriteRaw
///  <objectFieldRawStream> = beginObjectFieldRaw ( stream.writeAll )* endObjectFieldRaw
/// ```
pub const Stringify = struct {

  /// Use `std.json.Stringify.Error` from `std.json.Stringify`. Defined as `Writer.Error`.
  pub const Error = Writer.Error;

  /// Call `std.json.Stringify.beginArray(self: *Stringify)`. The result type is `Error!void`.
  pub fn beginArray(self: *Stringify) Error!void { unreachable; }

  /// Call `std.json.Stringify.beginObject(self: *Stringify)`. The result type is `Error!void`.
  pub fn beginObject(self: *Stringify) Error!void { unreachable; }

  /// Call `std.json.Stringify.endArray(self: *Stringify)`. The result type is `Error!void`.
  pub fn endArray(self: *Stringify) Error!void { unreachable; }

  /// Call `std.json.Stringify.endObject(self: *Stringify)`. The result type is `Error!void`.
  pub fn endObject(self: *Stringify) Error!void { unreachable; }

  /// An alternative to calling `write` that formats a value with `std.fmt`.
  /// This function does the usual punctuation and indentation formatting
  /// assuming the resulting formatted string represents a single complete value;
  /// e.g. `"1"`, `"[]"`, `"[1,2]"`, not `"1,2"`.
  /// This function may be useful for doing your own number formatting.
  pub fn print(self: *Stringify, comptime fmt: []const u8, args: anytype) Error!void { unreachable; }

  /// An alternative to calling `write` that allows you to write directly to the `.writer` field, e.g. with `.writer.writeAll()`.
  /// Call `beginWriteRaw()`, then write a complete value (including any quotes if necessary) directly to the `.writer` field,
  /// then call `endWriteRaw()`.
  /// This can be useful for streaming very long strings into the output without needing it all buffered in memory.
  pub fn beginWriteRaw(self: *Stringify) !void { unreachable; }

  /// See `beginWriteRaw`.
  pub fn endWriteRaw(self: *Stringify) void { unreachable; }

  /// See `Stringify` for when to call this method.
  /// `key` is the string content of the property name.
  /// Surrounding quotes will be added and any special characters will be escaped.
  /// See also `objectFieldRaw`.
  pub fn objectField(self: *Stringify, key: []const u8) Error!void { unreachable; }

  /// See `Stringify` for when to call this method.
  /// `quoted_key` is the complete bytes of the key including quotes and any necessary escape sequences.
  /// A few assertions are performed on the given value to ensure that the caller of this function understands the API contract.
  /// See also `objectField`.
  pub fn objectFieldRaw(self: *Stringify, quoted_key: []const u8) Error!void { unreachable; }

  /// In the rare case that you need to write very long object field names,
  /// this is an alternative to `objectField` and `objectFieldRaw` that allows you to write directly to the `.writer` field
  /// similar to `beginWriteRaw`.
  /// Call `endObjectFieldRaw()` when you're done.
  pub fn beginObjectFieldRaw(self: *Stringify) !void { unreachable; }

  /// See `beginObjectFieldRaw`.
  pub fn endObjectFieldRaw(self: *Stringify) void { unreachable; }

  /// Renders the given Zig value as JSON.
  ///
  /// Supported types:
  ///  * Zig `bool` -> JSON `true` or `false`.
  ///  * Zig `?T` -> `null` or the rendering of `T`.
  ///  * Zig `i32`, `u64`, etc. -> JSON number or string.
  ///      * When option `emit_nonportable_numbers_as_strings` is true, if the value is outside the range `+-1<<53` (the precise integer range of f64), it is rendered as a JSON string in base 10. Otherwise, it is rendered as JSON number.
  ///  * Zig floats -> JSON number or string.
  ///      * If the value cannot be precisely represented by an f64, it is rendered as a JSON string. Otherwise, it is rendered as JSON number.
  ///      * TODO: Float rendering will likely change in the future, e.g. to remove the unnecessary "e+00".
  ///  * Zig `[]const u8`, `[]u8`, `*[N]u8`, `@Vector(N, u8)`, and similar -> JSON string.
  ///      * See `Options.emit_strings_as_arrays`.
  ///      * If the content is not valid UTF-8, rendered as an array of numbers instead.
  ///  * Zig `[]T`, `[N]T`, `*[N]T`, `@Vector(N, T)`, and similar -> JSON array of the rendering of each item.
  ///  * Zig tuple -> JSON array of the rendering of each item.
  ///  * Zig `struct` -> JSON object with each field in declaration order.
  ///      * If the struct declares a method `pub fn jsonStringify(self: *@This(), jw: anytype) !void`, it is called to do the serialization instead of the default behavior. The given `jw` is a pointer to this `Stringify`. See `std.json.Value` for an example.
  ///      * See `Options.emit_null_optional_fields`.
  ///  * Zig `union(enum)` -> JSON object with one field named for the active tag and a value representing the payload.
  ///      * If the payload is `void`, then the emitted value is `{}`.
  ///      * If the union declares a method `pub fn jsonStringify(self: *@This(), jw: anytype) !void`, it is called to do the serialization instead of the default behavior. The given `jw` is a pointer to this `Stringify`.
  ///  * Zig `enum` -> JSON string naming the active tag.
  ///      * If the enum declares a method `pub fn jsonStringify(self: *@This(), jw: anytype) !void`, it is called to do the serialization instead of the default behavior. The given `jw` is a pointer to this `Stringify`.
  ///      * If the enum is non-exhaustive, unnamed values are rendered as integers.
  ///  * Zig untyped enum literal -> JSON string naming the active tag.
  ///  * Zig error -> JSON string naming the error.
  ///  * Zig `*T` -> the rendering of `T`. Note there is no guard against circular-reference infinite recursion.
  ///
  /// See also alternative functions `print` and `beginWriteRaw`.
  /// For writing object field names, use `objectField` instead.
  pub fn write(self: *Stringify, v: anytype) Error!void { unreachable; }

  /// The `std.json.Stringify.Options` struct in `std.json.Stringify`.
  pub const Options = struct {

    /// Should optional fields with null value be written?
    emit_null_optional_fields: bool,

    /// Arrays/slices of u8 are typically encoded as JSON strings.
    /// This option emits them as arrays of numbers instead.
    /// Does not affect calls to `objectField*()`.
    emit_strings_as_arrays: bool,

    /// Should unicode characters be escaped in strings?
    escape_unicode: bool,

    /// When true, renders numbers outside the range `+-1<<53` (the precise integer range of f64) as JSON strings in base 10.
    emit_nonportable_numbers_as_strings: bool,
  };

  /// Writes the given value to the `Writer` writer.
  /// See `Stringify` for how the given value is serialized into JSON.
  /// The maximum nesting depth of the output JSON document is 256.
  pub fn value(v: anytype, options: Options, writer: *Writer) Error!void { unreachable; }

  /// Calls `value` and stores the result in dynamically allocated memory instead
  /// of taking a writer.
  ///
  /// Caller owns returned memory.
  pub fn valueAlloc(gpa: Allocator, v: anytype, options: Options) error{OutOfMemory}![]u8 { unreachable; }

  /// Write `string` to `writer` as a JSON encoded string.
  pub fn encodeJsonString(string: []const u8, options: Options, writer: *Writer) Error!void { unreachable; }

  /// Write `chars` to `writer` as JSON encoded string characters.
  pub fn encodeJsonStringChars(chars: []const u8, options: Options, writer: *Writer) Error!void { unreachable; }
};
