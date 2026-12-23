const std = @import("std");

/// A secure DER parser that:
/// - Prefers calling `fn decodeDer(self: @This(), decoder: *der.Decoder)`
/// - Does NOT allocate. If you wish to parse lists you can do so lazily
///   with an opaque type.
/// - Does NOT read memory outside `bytes`.
/// - Does NOT return elements with slices outside `bytes`.
/// - Errors on values that do NOT follow DER rules:
///   - Lengths that could be represented in a shorter form.
///   - Booleans that are not 0xff or 0x00.
pub const Decoder = struct {

  /// Expect a value.
  pub fn any(self: *Decoder, comptime T: type) !T { unreachable; }

  /// / Expect a sequence.
  pub fn sequence(self: *Decoder) !Element { unreachable; }

  /// / Expect an element.
  pub fn element(self: *Decoder, expected: ExpectedTag) (error{ EndOfStream, UnexpectedElement } || Element.DecodeError)!Element { unreachable; }

  /// View of element bytes.
  pub fn view(self: Decoder, elem: Element) []const u8 { unreachable; }
};
