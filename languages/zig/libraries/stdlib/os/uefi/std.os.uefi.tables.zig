const std = @import("std");

/// Access `std.os.uefi.tables` after `const std = @import("std");`.
pub const tables = struct {

  /// Use `std.os.uefi.tables.BootServices` from `std.os.uefi.tables`. Defined as `@import("tables/boot_services.zig").BootServices`.
  pub const BootServices = @import("tables/boot_services.zig").BootServices;

  /// Use `std.os.uefi.tables.RuntimeServices` from `std.os.uefi.tables`. Defined as `@import("tables/runtime_services.zig").RuntimeServices`.
  pub const RuntimeServices = @import("tables/runtime_services.zig").RuntimeServices;

  /// Use `std.os.uefi.tables.ConfigurationTable` from `std.os.uefi.tables`. Defined as `@import("tables/configuration_table.zig").ConfigurationTable`.
  pub const ConfigurationTable = @import("tables/configuration_table.zig").ConfigurationTable;

  /// Use `std.os.uefi.tables.SystemTable` from `std.os.uefi.tables`. Defined as `@import("tables/system_table.zig").SystemTable`.
  pub const SystemTable = @import("tables/system_table.zig").SystemTable;

  /// Use `std.os.uefi.tables.TableHeader` from `std.os.uefi.tables`. Defined as `@import("tables/table_header.zig").TableHeader`.
  pub const TableHeader = @import("tables/table_header.zig").TableHeader;

  /// Use `std.os.uefi.tables.EventNotify` from `std.os.uefi.tables`. Defined as `*const fn (event: Event, ctx: *anyopaque) callconv(cc) void`.
  pub const EventNotify = *const fn (event: Event, ctx: *anyopaque) callconv(cc) void;

  /// The `std.os.uefi.tables.TimerDelay` enum in `std.os.uefi.tables`.
  pub const TimerDelay = enum {

    /// Use `.cancel` when a `std.os.uefi.tables.TimerDelay` value is expected.
    cancel,

    /// Use `.periodic` when a `std.os.uefi.tables.TimerDelay` value is expected.
    periodic,

    /// Use `.relative` when a `std.os.uefi.tables.TimerDelay` value is expected.
    relative,
  };

  /// The `std.os.uefi.tables.MemoryType` enum in `std.os.uefi.tables`.
  pub const MemoryType = enum {

    /// Use `std.os.uefi.tables.MemoryType.Oem` from `std.os.uefi.tables.MemoryType`. See `tables.zig` for the target-specific definition.
    pub const Oem = undefined;

    /// Use `std.os.uefi.tables.MemoryType.Vendor` from `std.os.uefi.tables.MemoryType`. See `tables.zig` for the target-specific definition.
    pub const Vendor = undefined;

    /// can only be allocated using .allocate_any_pages mode unless you are explicitly targeting an interface that states otherwise
    reserved_memory_type,

    /// Use `.loader_code` when a `std.os.uefi.tables.MemoryType` value is expected.
    loader_code,

    /// Use `.loader_data` when a `std.os.uefi.tables.MemoryType` value is expected.
    loader_data,

    /// Use `.boot_services_code` when a `std.os.uefi.tables.MemoryType` value is expected.
    boot_services_code,

    /// Use `.boot_services_data` when a `std.os.uefi.tables.MemoryType` value is expected.
    boot_services_data,

    /// can only be allocated using .allocate_any_pages mode unless you are explicitly targeting an interface that states otherwise
    runtime_services_code,

    /// can only be allocated using .allocate_any_pages mode unless you are explicitly targeting an interface that states otherwise
    runtime_services_data,

    /// Use `.conventional_memory` when a `std.os.uefi.tables.MemoryType` value is expected.
    conventional_memory,

    /// Use `.unusable_memory` when a `std.os.uefi.tables.MemoryType` value is expected.
    unusable_memory,

    /// can only be allocated using .allocate_any_pages mode unless you are explicitly targeting an interface that states otherwise
    acpi_reclaim_memory,

    /// can only be allocated using .allocate_any_pages mode unless you are explicitly targeting an interface that states otherwise
    acpi_memory_nvs,

    /// Use `.memory_mapped_io` when a `std.os.uefi.tables.MemoryType` value is expected.
    memory_mapped_io,

    /// Use `.memory_mapped_io_port_space` when a `std.os.uefi.tables.MemoryType` value is expected.
    memory_mapped_io_port_space,

    /// Use `.pal_code` when a `std.os.uefi.tables.MemoryType` value is expected.
    pal_code,

    /// Use `.persistent_memory` when a `std.os.uefi.tables.MemoryType` value is expected.
    persistent_memory,

    /// Use `.unaccepted_memory` when a `std.os.uefi.tables.MemoryType` value is expected.
    unaccepted_memory,

    /// Use `.max_memory_type` when a `std.os.uefi.tables.MemoryType` value is expected.
    max_memory_type,

    /// Use `.invalid_start` when a `std.os.uefi.tables.MemoryType` value is expected.
    invalid_start,

    /// Use `.invalid_end` when a `std.os.uefi.tables.MemoryType` value is expected.
    invalid_end,

    /// MemoryType values in the range 0x70000000..0x7FFFFFFF are reserved for OEM use.
    oem_start,

    /// Use `.oem_end` when a `std.os.uefi.tables.MemoryType` value is expected.
    oem_end,

    /// MemoryType values in the range 0x80000000..0xFFFFFFFF are reserved for use by UEFI
    /// OS loaders that are provided by operating system vendors.
    vendor_start,

    /// Use `.vendor_end` when a `std.os.uefi.tables.MemoryType` value is expected.
    vendor_end,

    /// Call `std.os.uefi.tables.MemoryType.fromOem(value: Oem)`. The result type is `MemoryType`.
    pub fn fromOem(value: Oem) MemoryType { unreachable; }

    /// Call `std.os.uefi.tables.MemoryType.toOem(memtype: MemoryType)`. The result type is `?Oem`.
    pub fn toOem(memtype: MemoryType) ?Oem { unreachable; }

    /// Call `std.os.uefi.tables.MemoryType.fromVendor(value: Vendor)`. The result type is `MemoryType`.
    pub fn fromVendor(value: Vendor) MemoryType { unreachable; }

    /// Call `std.os.uefi.tables.MemoryType.toVendor(memtype: MemoryType)`. The result type is `?Vendor`.
    pub fn toVendor(memtype: MemoryType) ?Vendor { unreachable; }

    /// Call `std.os.uefi.tables.MemoryType.format(self: MemoryType, w: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
    pub fn format(self: MemoryType, w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
  };

  /// The `std.os.uefi.tables.MemoryDescriptorAttribute` struct in `std.os.uefi.tables`.
  pub const MemoryDescriptorAttribute = struct {

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    uc: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    wc: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    wt: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    wb: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    uce: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `u7`. Defaults to `0`.
    _pad1: u7,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    wp: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    rp: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    xp: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    nv: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    more_reliable: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    ro: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    sp: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    cpu_crypto: bool,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `u43`. Defaults to `0`.
    _pad2: u43,

    /// Field of `std.os.uefi.tables.MemoryDescriptorAttribute` with type `bool`.
    memory_runtime: bool,
  };

  /// Use `std.os.uefi.tables.MemoryMapKey` from `std.os.uefi.tables`. Defined as `enum(usize) { _ }`.
  pub const MemoryMapKey = enum(usize) { _ };

  /// The `std.os.uefi.tables.MemoryDescriptor` struct in `std.os.uefi.tables`.
  pub const MemoryDescriptor = struct {

    /// Field of `std.os.uefi.tables.MemoryDescriptor` with type `MemoryType`.
    type: MemoryType,

    /// Field of `std.os.uefi.tables.MemoryDescriptor` with type `u64`.
    physical_start: u64,

    /// Field of `std.os.uefi.tables.MemoryDescriptor` with type `u64`.
    virtual_start: u64,

    /// Field of `std.os.uefi.tables.MemoryDescriptor` with type `u64`.
    number_of_pages: u64,

    /// Field of `std.os.uefi.tables.MemoryDescriptor` with type `MemoryDescriptorAttribute`.
    attribute: MemoryDescriptorAttribute,
  };

  /// The `std.os.uefi.tables.MemoryMapInfo` struct in `std.os.uefi.tables`.
  pub const MemoryMapInfo = struct {

    /// Field of `std.os.uefi.tables.MemoryMapInfo` with type `MemoryMapKey`.
    key: MemoryMapKey,

    /// Field of `std.os.uefi.tables.MemoryMapInfo` with type `usize`.
    descriptor_size: usize,

    /// Field of `std.os.uefi.tables.MemoryMapInfo` with type `u32`.
    descriptor_version: u32,

    /// The number of descriptors in the map.
    len: usize,
  };

  /// The `std.os.uefi.tables.MemoryMapSlice` struct in `std.os.uefi.tables`.
  pub const MemoryMapSlice = struct {

    /// Field of `std.os.uefi.tables.MemoryMapSlice` with type `MemoryMapInfo`.
    info: MemoryMapInfo,

    /// Field of `std.os.uefi.tables.MemoryMapSlice` with type `[*]align(@alignOf(MemoryDescriptor)) u8`.
    ptr: [*]align(@alignOf(MemoryDescriptor)) u8,

    /// Call `std.os.uefi.tables.MemoryMapSlice.iterator(self: MemoryMapSlice)`. The result type is `MemoryDescriptorIterator`.
    pub fn iterator(self: MemoryMapSlice) MemoryDescriptorIterator { unreachable; }

    /// Call `std.os.uefi.tables.MemoryMapSlice.get(self: MemoryMapSlice, index: usize)`. The result type is `?*MemoryDescriptor`.
    pub fn get(self: MemoryMapSlice, index: usize) ?*MemoryDescriptor { unreachable; }

    /// Call `std.os.uefi.tables.MemoryMapSlice.getUnchecked(self: MemoryMapSlice, index: usize)`. The result type is `*MemoryDescriptor`.
    pub fn getUnchecked(self: MemoryMapSlice, index: usize) *MemoryDescriptor { unreachable; }
  };

  /// The `std.os.uefi.tables.MemoryDescriptorIterator` struct in `std.os.uefi.tables`.
  pub const MemoryDescriptorIterator = struct {

    /// Field of `std.os.uefi.tables.MemoryDescriptorIterator` with type `MemoryMapSlice`.
    ctx: MemoryMapSlice,

    /// Field of `std.os.uefi.tables.MemoryDescriptorIterator` with type `usize`. Defaults to `0`.
    index: usize,

    /// Call `std.os.uefi.tables.MemoryDescriptorIterator.next(self: *MemoryDescriptorIterator)`. The result type is `?*MemoryDescriptor`.
    pub fn next(self: *MemoryDescriptorIterator) ?*MemoryDescriptor { unreachable; }
  };

  /// The `std.os.uefi.tables.LocateSearchType` enum in `std.os.uefi.tables`.
  pub const LocateSearchType = enum {

    /// Use `.all_handles` when a `std.os.uefi.tables.LocateSearchType` value is expected.
    all_handles,

    /// Use `.by_register_notify` when a `std.os.uefi.tables.LocateSearchType` value is expected.
    by_register_notify,

    /// Use `.by_protocol` when a `std.os.uefi.tables.LocateSearchType` value is expected.
    by_protocol,
  };

  /// The `std.os.uefi.tables.LocateSearch` union in `std.os.uefi.tables`.
  pub const LocateSearch = union {

    /// Use `.all_handles` when a `std.os.uefi.tables.LocateSearch` value is expected.
    all_handles,

    /// Use `.by_register_notify` when a `std.os.uefi.tables.LocateSearch` value is expected.
    by_register_notify,

    /// Use `.by_protocol` when a `std.os.uefi.tables.LocateSearch` value is expected.
    by_protocol,
  };

  /// The `std.os.uefi.tables.OpenProtocolAttributes` enum in `std.os.uefi.tables`.
  pub const OpenProtocolAttributes = enum {

    /// The `std.os.uefi.tables.OpenProtocolAttributes.Bits` struct in `std.os.uefi.tables.OpenProtocolAttributes`.
    pub const Bits = struct {

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      by_handle_protocol: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      get_protocol: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      test_protocol: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      by_child_controller: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      by_driver: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `bool`. Defaults to `false`.
      exclusive: bool,

      /// Field of `std.os.uefi.tables.OpenProtocolAttributes.Bits` with type `u26`. Defaults to `0`.
      reserved: u26,
    };

    /// Use `.by_handle_protocol` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    by_handle_protocol,

    /// Use `.get_protocol` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    get_protocol,

    /// Use `.test_protocol` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    test_protocol,

    /// Use `.by_child_controller` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    by_child_controller,

    /// Use `.by_driver` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    by_driver,

    /// Use `.by_driver_exclusive` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    by_driver_exclusive,

    /// Use `.exclusive` when a `std.os.uefi.tables.OpenProtocolAttributes` value is expected.
    exclusive,

    /// Call `std.os.uefi.tables.OpenProtocolAttributes.fromBits(bits: Bits)`. The result type is `OpenProtocolAttributes`.
    pub fn fromBits(bits: Bits) OpenProtocolAttributes { unreachable; }

    /// Call `std.os.uefi.tables.OpenProtocolAttributes.toBits(self: OpenProtocolAttributes)`. The result type is `Bits`.
    pub fn toBits(self: OpenProtocolAttributes) Bits { unreachable; }
  };

  /// The `std.os.uefi.tables.OpenProtocolArgs` union in `std.os.uefi.tables`.
  pub const OpenProtocolArgs = union {

    /// Used in the implementation of `handleProtocol`.
    by_handle_protocol,

    /// Used by a driver to get a protocol interface from a handle. Care must be
    /// taken when using this open mode because the driver that opens a protocol
    /// interface in this manner will not be informed if the protocol interface
    /// is uninstalled or reinstalled. The caller is also not required to close
    /// the protocol interface with `closeProtocol`.
    get_protocol,

    /// Used by a driver to test for the existence of a protocol interface on a
    /// handle. The caller only use the return status code. The caller is also
    /// not required to close the protocol interface with `closeProtocol`.
    test_protocol,

    /// Used by bus drivers to show that a protocol interface is being used by one
    /// of the child controllers of a bus. This information is used by
    /// `BootServices.connectController` to recursively connect all child controllers
    /// and by `BootServices.disconnectController` to get the list of child
    /// controllers that a bus driver created.
    by_child_controller,

    /// Used by a driver to gain access to a protocol interface. When this mode
    /// is used, the driver’s Stop() function will be called by
    /// `BootServices.disconnectController` if the protocol interface is reinstalled
    /// or uninstalled. Once a protocol interface is opened by a driver with this
    /// attribute, no other drivers will be allowed to open the same protocol interface
    /// with the `.by_driver` attribute.
    by_driver,

    /// Used by a driver to gain exclusive access to a protocol interface. If any
    /// other drivers have the protocol interface opened with an attribute of
    /// `.by_driver`, then an attempt will be made to remove them with
    /// `BootServices.disconnectController`.
    by_driver_exclusive,

    /// Used by applications to gain exclusive access to a protocol interface. If
    /// any drivers have the protocol interface opened with an attribute of
    /// `.by_driver`, then an attempt will be made to remove them by calling the
    /// driver’s Stop() function.
    exclusive,
  };

  /// The `std.os.uefi.tables.ProtocolInformationEntry` struct in `std.os.uefi.tables`.
  pub const ProtocolInformationEntry = struct {

    /// Field of `std.os.uefi.tables.ProtocolInformationEntry` with type `?Handle`.
    agent_handle: ?Handle,

    /// Field of `std.os.uefi.tables.ProtocolInformationEntry` with type `?Handle`.
    controller_handle: ?Handle,

    /// Field of `std.os.uefi.tables.ProtocolInformationEntry` with type `OpenProtocolAttributes`.
    attributes: OpenProtocolAttributes,

    /// Field of `std.os.uefi.tables.ProtocolInformationEntry` with type `u32`.
    open_count: u32,
  };

  /// The `std.os.uefi.tables.InterfaceType` enum in `std.os.uefi.tables`.
  pub const InterfaceType = enum {

    /// Use `.native` when a `std.os.uefi.tables.InterfaceType` value is expected.
    native,
  };

  /// The `std.os.uefi.tables.AllocateLocation` union in `std.os.uefi.tables`.
  pub const AllocateLocation = union {

    /// Use `.any` when a `std.os.uefi.tables.AllocateLocation` value is expected.
    any,

    /// Use `.max_address` when a `std.os.uefi.tables.AllocateLocation` value is expected.
    max_address,

    /// Use `.address` when a `std.os.uefi.tables.AllocateLocation` value is expected.
    address,
  };

  /// The `std.os.uefi.tables.AllocateType` enum in `std.os.uefi.tables`.
  pub const AllocateType = enum {

    /// Use `.any` when a `std.os.uefi.tables.AllocateType` value is expected.
    any,

    /// Use `.max_address` when a `std.os.uefi.tables.AllocateType` value is expected.
    max_address,

    /// Use `.address` when a `std.os.uefi.tables.AllocateType` value is expected.
    address,
  };

  /// Use `std.os.uefi.tables.PhysicalAddress` from `std.os.uefi.tables`. Defined as `u64`.
  pub const PhysicalAddress = u64;

  /// The `std.os.uefi.tables.CapsuleHeader` struct in `std.os.uefi.tables`.
  pub const CapsuleHeader = struct {

    /// Field of `std.os.uefi.tables.CapsuleHeader` with type `Guid`.
    capsule_guid: Guid,

    /// Field of `std.os.uefi.tables.CapsuleHeader` with type `u32`.
    header_size: u32,

    /// Field of `std.os.uefi.tables.CapsuleHeader` with type `u32`.
    flags: u32,

    /// Field of `std.os.uefi.tables.CapsuleHeader` with type `u32`.
    capsule_image_size: u32,
  };

  /// The `std.os.uefi.tables.UefiCapsuleBlockDescriptor` struct in `std.os.uefi.tables`.
  pub const UefiCapsuleBlockDescriptor = struct {

    /// Field of `std.os.uefi.tables.UefiCapsuleBlockDescriptor` with type `u64`.
    length: u64,
  };

  /// The `std.os.uefi.tables.ResetType` enum in `std.os.uefi.tables`.
  pub const ResetType = enum {

    /// Use `.cold` when a `std.os.uefi.tables.ResetType` value is expected.
    cold,

    /// Use `.warm` when a `std.os.uefi.tables.ResetType` value is expected.
    warm,

    /// Use `.shutdown` when a `std.os.uefi.tables.ResetType` value is expected.
    shutdown,

    /// Use `.platform_specific` when a `std.os.uefi.tables.ResetType` value is expected.
    platform_specific,
  };

  /// Use `std.os.uefi.tables.global_variable` from `std.os.uefi.tables`. See `tables.zig` for the target-specific definition.
  pub const global_variable = undefined;
};
