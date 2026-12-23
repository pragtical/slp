const std = @import("std");

/// Uniform Resource Identifier (URI) parsing roughly adhering to
/// <https://tools.ietf.org/html/rfc3986>. Does not do perfect grammar and
/// character class checking, but should be robust against URIs in the wild.
pub const Uri = struct {

  /// Use `std.Uri.getHost` from `std.Uri`. Defined as `@compileError("This function has been moved to std.Io.net.HostName.fromUri")`.
  pub const getHost = @compileError("This function has been moved to std.Io.net.HostName.fromUri");

  /// Use `std.Uri.getHostAlloc` from `std.Uri`. Defined as `@compileError("This function has been deleted. See std.Io.net.HostName.fromUri instead")`.
  pub const getHostAlloc = @compileError("This function has been deleted. See std.Io.net.HostName.fromUri instead");

  /// The `std.Uri.Component` union in `std.Uri`.
  pub const Component = union {

    /// Invalid characters in this component must be percent encoded
    /// before being printed as part of a URI.
    raw,

    /// This component is already percent-encoded, it can be printed
    /// directly as part of a URI.
    percent_encoded,

    /// Use `std.Uri.Component.empty` from `std.Uri.Component`. Defined as `.{ .percent_encoded = "" }`.
    pub const empty: Component = .{ .percent_encoded = "" };

    /// Call `std.Uri.Component.isEmpty(component: Component)`. The result type is `bool`.
    pub fn isEmpty(component: Component) bool { unreachable; }

    /// Returned value may point into `buffer` or be the original string.
    pub fn toRaw(component: Component, buffer: []u8) error{NoSpaceLeft}![]const u8 { unreachable; }

    /// Allocates the result with `arena` only if needed, so the result should not be freed.
    pub fn toRawMaybeAlloc(component: Component, arena: Allocator) Allocator.Error![]const u8 { unreachable; }

    /// Call `std.Uri.Component.formatRaw(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatRaw(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatEscaped(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatEscaped(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatUser(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatUser(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatPassword(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatPassword(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatHost(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatHost(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatPath(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatPath(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatQuery(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatQuery(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.formatFragment(component: Component, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn formatFragment(component: Component, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.Uri.Component.percentEncode(w: *Writer, raw: []const u8, comptime isValidChar: fn (u8) bool)`. The result type is `Writer.Error!void`.
    pub fn percentEncode(w: *Writer, raw: []const u8, comptime isValidChar: fn (u8) bool) Writer.Error!void { unreachable; }
  };

  /// Percent decodes all %XX where XX is a valid hex number.
  /// `output` may alias `input` if `output.ptr <= input.ptr`.
  /// Mutates and returns a subslice of `output`.
  pub fn percentDecodeBackwards(output: []u8, input: []const u8) []u8 { unreachable; }

  /// Percent decodes all %XX where XX is a valid hex number.
  /// Mutates and returns a subslice of `buffer`.
  pub fn percentDecodeInPlace(buffer: []u8) []u8 { unreachable; }

  /// Use `std.Uri.ParseError` from `std.Uri`. Defined as `error{ UnexpectedCharacter, InvalidFormat, InvalidPort, InvalidHostName }`.
  pub const ParseError = error{ UnexpectedCharacter, InvalidFormat, InvalidPort, InvalidHostName };

  /// Parses the URI or returns an error. This function is not compliant, but is required to parse
  /// some forms of URIs in the wild, such as HTTP Location headers.
  /// The return value will contain strings pointing into the original `text`.
  /// Each component that is provided, will be non-`null`.
  pub fn parseAfterScheme(scheme: []const u8, text: []const u8) ParseError!Uri { unreachable; }

  /// Call `std.Uri.format(uri: *const Uri, writer: *Writer)`. The result type is `Writer.Error!void`.
  pub fn format(uri: *const Uri, writer: *Writer) Writer.Error!void { unreachable; }

  /// Call `std.Uri.writeToStream(uri: *const Uri, writer: *Writer, flags: Format.Flags)`. The result type is `Writer.Error!void`.
  pub fn writeToStream(uri: *const Uri, writer: *Writer, flags: Format.Flags) Writer.Error!void { unreachable; }

  /// The `std.Uri.Format` struct in `std.Uri`.
  pub const Format = struct {

    /// Field of `std.Uri.Format` with type `*const Uri`.
    uri: *const Uri,

    /// Field of `std.Uri.Format` with type `Flags`. Defaults to `.{}`.
    flags: Flags,

    /// The `std.Uri.Format.Flags` struct in `std.Uri.Format`.
    pub const Flags = struct {

      /// When true, include the scheme part of the URI.
      scheme: bool,

      /// When true, include the user and password part of the URI. Ignored if `authority` is false.
      authentication: bool,

      /// When true, include the authority part of the URI.
      authority: bool,

      /// When true, include the path part of the URI.
      path: bool,

      /// When true, include the query part of the URI. Ignored when `path` is false.
      query: bool,

      /// When true, include the fragment part of the URI. Ignored when `path` is false.
      fragment: bool,

      /// When true, include the port part of the URI. Ignored when `port` is null.
      port: bool,

      /// Use `std.Uri.Format.Flags.all` from `std.Uri.Format.Flags`. See `Uri.zig` for the target-specific definition.
      pub const all: Flags = undefined;
    };

    /// Call `std.Uri.Format.default(f: Format, writer: *Writer)`. The result type is `Writer.Error!void`.
    pub fn default(f: Format, writer: *Writer) Writer.Error!void { unreachable; }
  };

  /// Call `std.Uri.fmt(uri: *const Uri, flags: Format.Flags)`. The result type is `std.fmt.Alt(Format, Format.default)`.
  pub fn fmt(uri: *const Uri, flags: Format.Flags) std.fmt.Alt(Format, Format.default) { unreachable; }

  /// The return value will contain strings pointing into the original `text`.
  /// Each component that is provided will be non-`null`.
  pub fn parse(text: []const u8) ParseError!Uri { unreachable; }

  /// Use `std.Uri.ResolveInPlaceError` from `std.Uri`. Defined as `ParseError || error{NoSpaceLeft}`.
  pub const ResolveInPlaceError = ParseError || error{NoSpaceLeft};

  /// Resolves a URI against a base URI, conforming to
  /// [RFC 3986, Section 5](https://www.rfc-editor.org/rfc/rfc3986#section-5)
  ///
  /// Assumes new location is already copied to the beginning of `aux_buf.*`.
  /// Parses that new location as a URI, and then resolves the path in place.
  ///
  /// If a merge needs to take place, the newly constructed path will be stored
  /// in `aux_buf.*` just after the copied location, and `aux_buf.*` will be
  /// modified to only contain the remaining unused space.
  pub fn resolveInPlace(base: Uri, new_len: usize, aux_buf: *[]u8) ResolveInPlaceError!Uri { unreachable; }
};
