const std = @import("std");

/// JSON parsing and stringification conforming to RFC 8259. https://datatracker.ietf.org/doc/html/rfc8259
///
/// The low-level `Scanner` API produces `Token`s from an input slice or successive slices of inputs,
/// The `Reader` API connects a `std.Io.Reader` to a `Scanner`.
///
/// The high-level `parseFromSlice` and `parseFromTokenSource` deserialize a JSON document into a Zig type.
/// Parse into a dynamically-typed `Value` to load any JSON value for runtime inspection.
///
/// The low-level `writeStream` emits syntax-conformant JSON tokens to a `std.Io.Writer`.
/// The high-level `stringify` serializes a Zig or `Value` type into JSON.
pub const json = struct {

  /// Use `std.json.ObjectMap` from `std.json`. Defined as `@import("json/dynamic.zig").ObjectMap`.
  pub const ObjectMap = @import("json/dynamic.zig").ObjectMap;

  /// Use `std.json.Array` from `std.json`. Defined as `@import("json/dynamic.zig").Array`.
  pub const Array = @import("json/dynamic.zig").Array;

  /// Use `std.json.Value` from `std.json`. Defined as `@import("json/dynamic.zig").Value`.
  pub const Value = @import("json/dynamic.zig").Value;

  /// Use `std.json.ArrayHashMap` from `std.json`. Defined as `@import("json/hashmap.zig").ArrayHashMap`.
  pub const ArrayHashMap = @import("json/hashmap.zig").ArrayHashMap;

  /// Use `std.json.validate` from `std.json`. Defined as `Scanner.validate`.
  pub const validate = Scanner.validate;

  /// Use `std.json.Error` from `std.json`. Defined as `Scanner.Error`.
  pub const Error = Scanner.Error;

  /// Use `std.json.default_buffer_size` from `std.json`. Defined as `Scanner.default_buffer_size`.
  pub const default_buffer_size = Scanner.default_buffer_size;

  /// Use `std.json.Token` from `std.json`. Defined as `Scanner.Token`.
  pub const Token = Scanner.Token;

  /// Use `std.json.TokenType` from `std.json`. Defined as `Scanner.TokenType`.
  pub const TokenType = Scanner.TokenType;

  /// Use `std.json.Diagnostics` from `std.json`. Defined as `Scanner.Diagnostics`.
  pub const Diagnostics = Scanner.Diagnostics;

  /// Use `std.json.AllocWhen` from `std.json`. Defined as `Scanner.AllocWhen`.
  pub const AllocWhen = Scanner.AllocWhen;

  /// Use `std.json.default_max_value_len` from `std.json`. Defined as `Scanner.default_max_value_len`.
  pub const default_max_value_len = Scanner.default_max_value_len;

  /// Use `std.json.Reader` from `std.json`. Defined as `Scanner.Reader`.
  pub const Reader = Scanner.Reader;

  /// Use `std.json.isNumberFormattedLikeAnInteger` from `std.json`. Defined as `Scanner.isNumberFormattedLikeAnInteger`.
  pub const isNumberFormattedLikeAnInteger = Scanner.isNumberFormattedLikeAnInteger;

  /// Use `std.json.ParseOptions` from `std.json`. Defined as `@import("json/static.zig").ParseOptions`.
  pub const ParseOptions = @import("json/static.zig").ParseOptions;

  /// Use `std.json.Parsed` from `std.json`. Defined as `@import("json/static.zig").Parsed`.
  pub const Parsed = @import("json/static.zig").Parsed;

  /// Use `std.json.parseFromSlice` from `std.json`. Defined as `@import("json/static.zig").parseFromSlice`.
  pub const parseFromSlice = @import("json/static.zig").parseFromSlice;

  /// Use `std.json.parseFromSliceLeaky` from `std.json`. Defined as `@import("json/static.zig").parseFromSliceLeaky`.
  pub const parseFromSliceLeaky = @import("json/static.zig").parseFromSliceLeaky;

  /// Use `std.json.parseFromTokenSource` from `std.json`. Defined as `@import("json/static.zig").parseFromTokenSource`.
  pub const parseFromTokenSource = @import("json/static.zig").parseFromTokenSource;

  /// Use `std.json.parseFromTokenSourceLeaky` from `std.json`. Defined as `@import("json/static.zig").parseFromTokenSourceLeaky`.
  pub const parseFromTokenSourceLeaky = @import("json/static.zig").parseFromTokenSourceLeaky;

  /// Use `std.json.innerParse` from `std.json`. Defined as `@import("json/static.zig").innerParse`.
  pub const innerParse = @import("json/static.zig").innerParse;

  /// Use `std.json.parseFromValue` from `std.json`. Defined as `@import("json/static.zig").parseFromValue`.
  pub const parseFromValue = @import("json/static.zig").parseFromValue;

  /// Use `std.json.parseFromValueLeaky` from `std.json`. Defined as `@import("json/static.zig").parseFromValueLeaky`.
  pub const parseFromValueLeaky = @import("json/static.zig").parseFromValueLeaky;

  /// Use `std.json.innerParseFromValue` from `std.json`. Defined as `@import("json/static.zig").innerParseFromValue`.
  pub const innerParseFromValue = @import("json/static.zig").innerParseFromValue;

  /// Use `std.json.ParseError` from `std.json`. Defined as `@import("json/static.zig").ParseError`.
  pub const ParseError = @import("json/static.zig").ParseError;

  /// Use `std.json.ParseFromValueError` from `std.json`. Defined as `@import("json/static.zig").ParseFromValueError`.
  pub const ParseFromValueError = @import("json/static.zig").ParseFromValueError;

  /// Returns a formatter that formats the given value using stringify.
  pub fn fmt(value: anytype, options: Stringify.Options) Formatter(@TypeOf(value)) { unreachable; }

  /// Formats the given value using stringify.
  pub fn Formatter(comptime T: type) type { unreachable; }
};
