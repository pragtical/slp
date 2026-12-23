const std = @import("std");

/// Access `std.spirv` after `const std = @import("std");`.
pub const spirv = struct {

  /// Use `std.spirv.position_in` from `std.spirv`. Defined as `@extern(*addrspace(.input) @Vector(4, f32), .{ .name = "position" })`.
  pub const position_in = @extern(*addrspace(.input) @Vector(4, f32), .{ .name = "position" });

  /// Use `std.spirv.position_out` from `std.spirv`. Defined as `@extern(*addrspace(.output) @Vector(4, f32), .{ .name = "position" })`.
  pub const position_out = @extern(*addrspace(.output) @Vector(4, f32), .{ .name = "position" });

  /// Use `std.spirv.point_size_in` from `std.spirv`. Defined as `@extern(*addrspace(.input) f32, .{ .name = "point_size" })`.
  pub const point_size_in = @extern(*addrspace(.input) f32, .{ .name = "point_size" });

  /// Use `std.spirv.point_size_out` from `std.spirv`. Defined as `@extern(*addrspace(.output) f32, .{ .name = "point_size" })`.
  pub const point_size_out = @extern(*addrspace(.output) f32, .{ .name = "point_size" });

  /// The `std.spirv.Scope` enum in `std.spirv`.
  pub const Scope = enum {

    /// Use `.cross_device` when a `std.spirv.Scope` value is expected.
    cross_device,

    /// Use `.device` when a `std.spirv.Scope` value is expected.
    device,

    /// Use `.workgroup` when a `std.spirv.Scope` value is expected.
    workgroup,

    /// Use `.subgroup` when a `std.spirv.Scope` value is expected.
    subgroup,

    /// Use `.invocation` when a `std.spirv.Scope` value is expected.
    invocation,

    /// Use `.queue_family` when a `std.spirv.Scope` value is expected.
    queue_family,

    /// Use `.shader_call_khr` when a `std.spirv.Scope` value is expected.
    shader_call_khr,
  };

  /// The `std.spirv.MemorySemantics` struct in `std.spirv`.
  pub const MemorySemantics = struct {

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    _reserved_bit_0: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    acquire: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    release: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    acquire_release: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    sequentially_consistent: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    _reserved_bit_5: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    uniform_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    subgroup_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    workgroup_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    cross_workgroup_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    atomic_counter_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    image_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    output_memory: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    make_available: bool,

    /// Field of `std.spirv.MemorySemantics` with type `bool`. Defaults to `false`.
    make_visible: bool,

    /// Field of `std.spirv.MemorySemantics` with type `u16`. Defaults to `0`.
    _reserved: u16,

    /// Use `std.spirv.MemorySemantics.none` from `std.spirv.MemorySemantics`. Defined as `.{}`.
    pub const none: MemorySemantics = .{};
  };

  /// Call `std.spirv.controlBarrier(comptime execution: Scope, comptime memory: Scope, comptime semantics: MemorySemantics)`. The result type is `void`.
  pub fn controlBarrier(comptime execution: Scope, comptime memory: Scope, comptime semantics: MemorySemantics) void { unreachable; }

  /// Call `std.spirv.memoryBarrier(comptime memory: Scope, comptime semantics: MemorySemantics)`. The result type is `void`.
  pub fn memoryBarrier(comptime memory: Scope, comptime semantics: MemorySemantics) void { unreachable; }

  /// Call `std.spirv.workgroupBarrier()`. The result type is `void`.
  pub fn workgroupBarrier() void { unreachable; }

  /// Call `std.spirv.specConst(T: type, comptime default_value: T, comptime spec_id: u32)`. The result type is `T`.
  pub fn specConst(T: type, comptime default_value: T, comptime spec_id: u32) T { unreachable; }

  /// The type of `sampled_image` must be a pointer to a SPIR-V sampled image.
  pub fn imageSampleImplicitLod(sampled_image: anytype, coordinate: ImageCoordinate(std.meta.Child(@TypeOf(sampled_image)), f32)) @Vector(4, ImageSampledType(std.meta.Child(@TypeOf(sampled_image)))) { unreachable; }

  /// Query the dimensions of `image`, with no level of detail.
  pub fn imageQuerySize(image: anytype) ImageCoordinate(std.meta.Child(@TypeOf(image)), u32) { unreachable; }

  /// Write a texel to an image without a sampler.
  /// The type of `image` must be a pointer to a SPIR-V image.
  pub fn imageWrite(image: anytype, T: type, coordinate: ImageCoordinate(std.meta.Child(@TypeOf(image)), T), texel: @Vector(4, ImageSampledType(std.meta.Child(@TypeOf(image))))) void { unreachable; }

  /// Call `std.spirv.setMeshOutputs(vertex_count: u32, primitive_count: u32)`. The result type is `void`.
  pub fn setMeshOutputs(vertex_count: u32, primitive_count: u32) void { unreachable; }
};
