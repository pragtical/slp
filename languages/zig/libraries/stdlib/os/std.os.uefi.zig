const std = @import("std");

/// Access `std.os.uefi` after `const std = @import("std");`.
pub const uefi = struct {

  /// Use `std.os.uefi.DevicePath` from `std.os.uefi`. Defined as `@import("uefi/device_path.zig").DevicePath`.
  pub const DevicePath = @import("uefi/device_path.zig").DevicePath;

  /// Status codes returned by EFI interfaces
  pub const Status = @import("uefi/status.zig").Status;

  /// Use `std.os.uefi.Error` from `std.os.uefi`. Defined as `UnexpectedError || Status.Error`.
  pub const Error = UnexpectedError || Status.Error;

  /// The memory type to allocate when using the pool.
  /// Defaults to `.loader_data`, the default data allocation type
  /// used by UEFI applications to allocate pool memory.
  pub var efi_pool_memory_type: tables.MemoryType = .loader_data;

  /// Use `std.os.uefi.pool_allocator` from `std.os.uefi`. Defined as `@import("uefi/pool_allocator.zig").pool_allocator`.
  pub const pool_allocator = @import("uefi/pool_allocator.zig").pool_allocator;

  /// Use `std.os.uefi.raw_pool_allocator` from `std.os.uefi`. Defined as `@import("uefi/pool_allocator.zig").raw_pool_allocator`.
  pub const raw_pool_allocator = @import("uefi/pool_allocator.zig").raw_pool_allocator;

  /// The EFI image's handle that is passed to its entry point.
  pub var handle: Handle = undefined;

  /// A pointer to the EFI System Table that is passed to the EFI image's entry point.
  pub var system_table: *tables.SystemTable = undefined;

  /// UEFI's memory interfaces exclusively act on 4096-byte pages.
  pub const Page = [4096]u8;

  /// A handle to an event structure.
  pub const Event = *opaque {};

  /// Use `std.os.uefi.EventRegistration` from `std.os.uefi`. Defined as `*const opaque {}`.
  pub const EventRegistration = *const opaque {};

  /// The `std.os.uefi.EventType` struct in `std.os.uefi`.
  pub const EventType = struct {

    /// Field of `std.os.uefi.EventType` with type `u8`. Defaults to `0`.
    lo_context: u8,

    /// If an event of this type is not already in the signaled state, then
    /// the event’s NotificationFunction will be queued at the event’s NotifyTpl
    /// whenever the event is being waited on via EFI_BOOT_SERVICES.WaitForEvent()
    /// or EFI_BOOT_SERVICES.CheckEvent() .
    wait: bool,

    /// The event’s NotifyFunction is queued whenever the event is signaled.
    signal: bool,

    /// Field of `std.os.uefi.EventType` with type `u20`. Defaults to `0`.
    hi_context: u20,

    /// The event is allocated from runtime memory. If an event is to be signaled
    /// after the call to EFI_BOOT_SERVICES.ExitBootServices() the event’s data
    /// structure and notification function need to be allocated from runtime
    /// memory.
    runtime: bool,

    /// Field of `std.os.uefi.EventType` with type `bool`. Defaults to `false`.
    timer: bool,

    /// This event should not be combined with any other event types. This event
    /// type is functionally equivalent to the EFI_EVENT_GROUP_EXIT_BOOT_SERVICES
    /// event group.
    pub const signal_exit_boot_services: EventType = undefined;

    /// The event is to be notified by the system when SetVirtualAddressMap()
    /// is performed. This event type is a composite of EVT_NOTIFY_SIGNAL,
    /// EVT_RUNTIME, and EVT_RUNTIME_CONTEXT and should not be combined with
    /// any other event types.
    pub const signal_virtual_address_change: EventType = undefined;
  };

  /// The calling convention used for all external functions part of the UEFI API.
  pub const cc: std.builtin.CallingConvention = undefined;

  /// The `std.os.uefi.MacAddress` struct in `std.os.uefi`.
  pub const MacAddress = struct {

    /// Field of `std.os.uefi.MacAddress` with type `[32]u8`.
    address: [32]u8,
  };

  /// The `std.os.uefi.Ipv4Address` struct in `std.os.uefi`.
  pub const Ipv4Address = struct {

    /// Field of `std.os.uefi.Ipv4Address` with type `[4]u8`.
    address: [4]u8,
  };

  /// The `std.os.uefi.Ipv6Address` struct in `std.os.uefi`.
  pub const Ipv6Address = struct {

    /// Field of `std.os.uefi.Ipv6Address` with type `[16]u8`.
    address: [16]u8,
  };

  /// The `std.os.uefi.IpAddress` union in `std.os.uefi`.
  pub const IpAddress = union {

    /// Use `.v4` when a `std.os.uefi.IpAddress` value is expected.
    v4,

    /// Use `.v6` when a `std.os.uefi.IpAddress` value is expected.
    v6,
  };

  /// GUIDs are align(8) unless otherwise specified.
  pub const Guid = struct {

    /// Field of `std.os.uefi.Guid` with type `u32 align(8)`.
    time_low: u32 align(8),

    /// Field of `std.os.uefi.Guid` with type `u16`.
    time_mid: u16,

    /// Field of `std.os.uefi.Guid` with type `u16`.
    time_high_and_version: u16,

    /// Field of `std.os.uefi.Guid` with type `u8`.
    clock_seq_high_and_reserved: u8,

    /// Field of `std.os.uefi.Guid` with type `u8`.
    clock_seq_low: u8,

    /// Field of `std.os.uefi.Guid` with type `[6]u8`.
    node: [6]u8,

    /// Format GUID into hexadecimal lowercase xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx format
    pub fn format(self: Guid, writer: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }

    /// Call `std.os.uefi.Guid.eql(a: Guid, b: Guid)`. The result type is `bool`.
    pub fn eql(a: Guid, b: Guid) bool { unreachable; }
  };

  /// An EFI Handle represents a collection of related interfaces.
  pub const Handle = *opaque {};

  /// This structure represents time information.
  pub const Time = struct {

    /// 1900 - 9999
    year: u16,

    /// 1 - 12
    month: u8,

    /// 1 - 31
    day: u8,

    /// 0 - 23
    hour: u8,

    /// 0 - 59
    minute: u8,

    /// 0 - 59
    second: u8,

    /// Field of `std.os.uefi.Time` with type `u8`.
    _pad1: u8,

    /// 0 - 999999999
    nanosecond: u32,

    /// The time's offset in minutes from UTC.
    /// Allowed values are -1440 to 1440 or unspecified_timezone
    timezone: i16,

    /// Field of `std.os.uefi.Time` with type `u8`.
    _pad2: u8,

    /// Time is to be interpreted as local time
    pub const unspecified_timezone: i16 = 0x7ff;

    /// Call `std.os.uefi.Time.toEpoch(self: std.os.uefi.Time)`. The result type is `u64`.
    pub fn toEpoch(self: std.os.uefi.Time) u64 { unreachable; }
  };

  /// Capabilities of the clock device
  pub const TimeCapabilities = struct {

    /// Resolution in Hz
    resolution: u32,

    /// Accuracy in an error rate of 1e-6 parts per million.
    accuracy: u32,

    /// If true, a time set operation clears the device's time below the resolution level.
    sets_to_zero: bool,
  };

  /// File Handle as specified in the EFI Shell Spec
  pub const FileHandle = *opaque {};

  /// Use `std.os.uefi.UnexpectedError` from `std.os.uefi`. Defined as `error{Unexpected}`.
  pub const UnexpectedError = error{Unexpected};

  /// Call `std.os.uefi.unexpectedStatus(status: Status)`. The result type is `UnexpectedError`.
  pub fn unexpectedStatus(status: Status) UnexpectedError { unreachable; }
};
