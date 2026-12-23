const std = @import("std");

/// This file contains thin wrappers around Windows-specific APIs, with these
/// specific goals in mind:
/// * Convert "errno"-style error codes into Zig errors.
/// * When null-terminated or WTF16LE byte buffers are required, provide APIs which accept
///   slices as well as APIs which accept null-terminated WTF16LE byte buffers.
pub const windows = struct {

  /// Use `std.os.windows.current_process` from `std.os.windows`. Defined as `@ptrFromInt(@as(usize, @bitCast(@as(isize, -1))))`.
  pub const current_process: HANDLE = @ptrFromInt(@as(usize, @bitCast(@as(isize, -1))));

  /// The `std.os.windows.PS` struct in `std.os.windows`.
  pub const PS = struct {

    /// The `std.os.windows.PS.ATTRIBUTE` struct in `std.os.windows.PS`.
    pub const ATTRIBUTE = struct {

      /// Field of `std.os.windows.PS.ATTRIBUTE` with type `Type`.
      Attribute: Type,

      /// Field of `std.os.windows.PS.ATTRIBUTE` with type `SIZE_T`.
      Size: SIZE_T,

      /// Field of `std.os.windows.PS.ATTRIBUTE` with type `?*SIZE_T`.
      ReturnLength: ?*SIZE_T,

      /// https://ntdoc.m417z.com/ps_attribute_num
      /// Tag type is `u16` based on PS_ATTRIBUTE_NUMBER_MASK being 0xFFFF
      pub const NUM = enum {

        /// Use `.ParentProcess` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ParentProcess,

        /// Use `.DebugObject` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        DebugObject,

        /// Use `.Token` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        Token,

        /// Use `.ClientId` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ClientId,

        /// Use `.TebAddress` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        TebAddress,

        /// Use `.ImageName` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ImageName,

        /// Use `.ImageInfo` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ImageInfo,

        /// Use `.MemoryReserve` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        MemoryReserve,

        /// Use `.PriorityClass` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        PriorityClass,

        /// Use `.ErrorMode` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ErrorMode,

        /// Use `.StdHandleInfo` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        StdHandleInfo,

        /// Use `.HandleList` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        HandleList,

        /// Use `.GroupAffinity` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        GroupAffinity,

        /// Use `.PreferredNode` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        PreferredNode,

        /// Use `.IdealProcessor` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        IdealProcessor,

        /// Use `.UmsThread` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        UmsThread,

        /// Use `.MitigationOptions` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        MitigationOptions,

        /// Use `.ProtectionLevel` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ProtectionLevel,

        /// Use `.SecureProcess` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        SecureProcess,

        /// Use `.JobList` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        JobList,

        /// Use `.ChildProcessPolicy` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ChildProcessPolicy,

        /// Use `.AllApplicationPackagesPolicy` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        AllApplicationPackagesPolicy,

        /// Use `.Win32kFilter` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        Win32kFilter,

        /// Use `.SafeOpenPromptOriginClaim` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        SafeOpenPromptOriginClaim,

        /// Use `.BnoIsolation` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        BnoIsolation,

        /// Use `.DesktopAppPolicy` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        DesktopAppPolicy,

        /// Use `.Chpe` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        Chpe,

        /// Use `.MitigationAuditOptions` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        MitigationAuditOptions,

        /// Use `.MachineType` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        MachineType,

        /// Use `.ComponentFilter` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        ComponentFilter,

        /// Use `.EnableOptionalXStateFeatures` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        EnableOptionalXStateFeatures,

        /// Use `.SupportedMachines` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        SupportedMachines,

        /// Use `.SveVectorLength` when a `std.os.windows.PS.ATTRIBUTE.NUM` value is expected.
        SveVectorLength,
      };

      /// https://ntdoc.m417z.com/psattributevalue
      pub const Type = enum {

        /// Use `.TEB_ADDRESS` when a `std.os.windows.PS.ATTRIBUTE.Type` value is expected.
        TEB_ADDRESS,

        /// Call `std.os.windows.PS.ATTRIBUTE.Type.construct(num: NUM, thread: bool, input: bool, additive: bool)`. The result type is `ULONG_PTR`.
        pub fn construct(num: NUM, thread: bool, input: bool, additive: bool) ULONG_PTR { unreachable; }
      };

      /// The `std.os.windows.PS.ATTRIBUTE.LIST` struct in `std.os.windows.PS.ATTRIBUTE`.
      pub const LIST = struct {

        /// Field of `std.os.windows.PS.ATTRIBUTE.LIST` with type `SIZE_T`.
        TotalLength: SIZE_T,

        /// Field of `std.os.windows.PS.ATTRIBUTE.LIST` with type `[1]ATTRIBUTE`.
        Attributes: [1]ATTRIBUTE,
      };
    };
  };

  /// The `std.os.windows.OBJECT` struct in `std.os.windows`.
  pub const OBJECT = struct {

    /// The `std.os.windows.OBJECT.ATTRIBUTES` struct in `std.os.windows.OBJECT`.
    pub const ATTRIBUTES = struct {

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `ULONG`. Defaults to `@sizeOf(ATTRIBUTES)`.
      Length: ULONG,

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `?HANDLE`. Defaults to `null`.
      RootDirectory: ?HANDLE,

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `?*UNICODE_STRING`. Defaults to `@constCast(&UNICODE_STRING.empty)`.
      ObjectName: ?*UNICODE_STRING,

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `Flags`. Defaults to `.{}`.
      Attributes: Flags,

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `?*anyopaque`. Defaults to `null`.
      SecurityDescriptor: ?*anyopaque,

      /// Field of `std.os.windows.OBJECT.ATTRIBUTES` with type `?*anyopaque`. Defaults to `null`.
      SecurityQualityOfService: ?*anyopaque,

      /// The `std.os.windows.OBJECT.ATTRIBUTES.Flags` struct in `std.os.windows.OBJECT.ATTRIBUTES`.
      pub const Flags = struct {

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `u1`. Defaults to `0`.
        Reserved0: u1,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        INHERIT: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `u2`. Defaults to `0`.
        Reserved2: u2,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        PERMANENT: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        EXCLUSIVE: bool,

        /// If name-lookup code should ignore the case of the ObjectName member rather than performing an exact-match search.
        CASE_INSENSITIVE: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        OPENIF: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        OPENLINK: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        KERNEL_HANDLE: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        FORCE_ACCESS_CHECK: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        IGNORE_IMPERSONATED_DEVICEMAP: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `bool`. Defaults to `false`.
        DONT_REPARSE: bool,

        /// Field of `std.os.windows.OBJECT.ATTRIBUTES.Flags` with type `u19`. Defaults to `0`.
        Reserved13: u19,

        /// Use `std.os.windows.OBJECT.ATTRIBUTES.Flags.VALID_ATTRIBUTES` from `std.os.windows.OBJECT.ATTRIBUTES.Flags`. See `windows.zig` for the target-specific definition.
        pub const VALID_ATTRIBUTES: ATTRIBUTES = undefined;
      };
    };

    /// The `std.os.windows.OBJECT.INFORMATION_CLASS` enum in `std.os.windows.OBJECT`.
    pub const INFORMATION_CLASS = enum {

      /// Use `.Basic` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      Basic,

      /// Use `.Name` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      Name,

      /// Use `.Type` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      Type,

      /// Use `.Types` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      Types,

      /// Use `.HandleFlag` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      HandleFlag,

      /// Use `.Session` when a `std.os.windows.OBJECT.INFORMATION_CLASS` value is expected.
      Session,

      /// Use `std.os.windows.OBJECT.INFORMATION_CLASS.Max` from `std.os.windows.OBJECT.INFORMATION_CLASS`. Defined as `@typeInfo(@This()).@"enum".field_names.len`.
      pub const Max: @typeInfo(@This()).@"enum".tag_type = @typeInfo(@This()).@"enum".field_names.len;
    };

    /// The `std.os.windows.OBJECT.BASIC_INFORMATION` struct in `std.os.windows.OBJECT`.
    pub const BASIC_INFORMATION = struct {

      /// Field of `std.os.windows.OBJECT.BASIC_INFORMATION` with type `ATTRIBUTES.Flags`.
      Attributes: ATTRIBUTES.Flags,

      /// Field of `std.os.windows.OBJECT.BASIC_INFORMATION` with type `ACCESS_MASK`.
      GrantedAccess: ACCESS_MASK,

      /// Field of `std.os.windows.OBJECT.BASIC_INFORMATION` with type `ULONG`.
      HandleCount: ULONG,

      /// Field of `std.os.windows.OBJECT.BASIC_INFORMATION` with type `ULONG`.
      PointerCount: ULONG,

      /// Field of `std.os.windows.OBJECT.BASIC_INFORMATION` with type `[10]ULONG`.
      Reserved: [10]ULONG,
    };

    /// The `std.os.windows.OBJECT.NAME_INFORMATION` struct in `std.os.windows.OBJECT`.
    pub const NAME_INFORMATION = struct {

      /// Field of `std.os.windows.OBJECT.NAME_INFORMATION` with type `UNICODE_STRING`.
      Name: UNICODE_STRING,
    };

    /// The `std.os.windows.OBJECT.HANDLE_FLAG` struct in `std.os.windows.OBJECT`.
    pub const HANDLE_FLAG = struct {

      /// Field of `std.os.windows.OBJECT.HANDLE_FLAG` with type `bool`. Defaults to `false`.
      INHERIT: bool,

      /// Field of `std.os.windows.OBJECT.HANDLE_FLAG` with type `bool`. Defaults to `false`.
      PROTECT_FROM_CLOSE: bool,

      /// Field of `std.os.windows.OBJECT.HANDLE_FLAG` with type `u14`. Defaults to `0`.
      Reserved1: u14,
    };
  };

  /// The `std.os.windows.FILE` struct in `std.os.windows`.
  pub const FILE = struct {

    /// The `std.os.windows.FILE.END_OF_FILE_INFORMATION` struct in `std.os.windows.FILE`.
    pub const END_OF_FILE_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.END_OF_FILE_INFORMATION` with type `LARGE_INTEGER`.
      EndOfFile: LARGE_INTEGER,
    };

    /// The `std.os.windows.FILE.ALIGNMENT_INFORMATION` struct in `std.os.windows.FILE`.
    pub const ALIGNMENT_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.ALIGNMENT_INFORMATION` with type `ULONG`.
      AlignmentRequirement: ULONG,
    };

    /// The `std.os.windows.FILE.NAME_INFORMATION` struct in `std.os.windows.FILE`.
    pub const NAME_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.NAME_INFORMATION` with type `ULONG`.
      FileNameLength: ULONG,

      /// Field of `std.os.windows.FILE.NAME_INFORMATION` with type `[1]WCHAR`.
      FileName: [1]WCHAR,
    };

    /// The `std.os.windows.FILE.DISPOSITION` struct in `std.os.windows.FILE`.
    pub const DISPOSITION = struct {

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `bool`. Defaults to `false`.
      DELETE: bool,

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `bool`. Defaults to `false`.
      POSIX_SEMANTICS: bool,

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `bool`. Defaults to `false`.
      FORCE_IMAGE_SECTION_CHECK: bool,

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `bool`. Defaults to `false`.
      ON_CLOSE: bool,

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `bool`. Defaults to `false`.
      IGNORE_READONLY_ATTRIBUTE: bool,

      /// Field of `std.os.windows.FILE.DISPOSITION` with type `u27`. Defaults to `0`.
      Reserved5: u27,

      /// Use `std.os.windows.FILE.DISPOSITION.DO_NOT_DELETE` from `std.os.windows.FILE.DISPOSITION`. Defined as `.{}`.
      pub const DO_NOT_DELETE: DISPOSITION = .{};

      /// The `std.os.windows.FILE.DISPOSITION.INFORMATION` struct in `std.os.windows.FILE.DISPOSITION`.
      pub const INFORMATION = struct {

        /// Field of `std.os.windows.FILE.DISPOSITION.INFORMATION` with type `BOOLEAN`.
        DeleteFile: BOOLEAN,

        /// The `std.os.windows.FILE.DISPOSITION.INFORMATION.EX` struct in `std.os.windows.FILE.DISPOSITION.INFORMATION`.
        pub const EX = struct {

          /// Field of `std.os.windows.FILE.DISPOSITION.INFORMATION.EX` with type `DISPOSITION`.
          Flags: DISPOSITION,
        };
      };
    };

    /// The `std.os.windows.FILE.FS_VOLUME_INFORMATION` struct in `std.os.windows.FILE`.
    pub const FS_VOLUME_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.FS_VOLUME_INFORMATION` with type `LARGE_INTEGER`.
      VolumeCreationTime: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.FS_VOLUME_INFORMATION` with type `ULONG`.
      VolumeSerialNumber: ULONG,

      /// Field of `std.os.windows.FILE.FS_VOLUME_INFORMATION` with type `ULONG`.
      VolumeLabelLength: ULONG,

      /// Field of `std.os.windows.FILE.FS_VOLUME_INFORMATION` with type `BOOLEAN`.
      SupportsObjects: BOOLEAN,

      /// Field of `std.os.windows.FILE.FS_VOLUME_INFORMATION` with type `[0]WCHAR`.
      VolumeLabel: [0]WCHAR,

      /// Call `std.os.windows.FILE.FS_VOLUME_INFORMATION.getVolumeLabel(fvi: *const FS_VOLUME_INFORMATION)`. The result type is `[]const WCHAR`.
      pub fn getVolumeLabel(fvi: *const FS_VOLUME_INFORMATION) []const WCHAR { unreachable; }
    };

    /// The `std.os.windows.FILE.NAME_FLAGS` struct in `std.os.windows.FILE`.
    pub const NAME_FLAGS = struct {

      /// Field of `std.os.windows.FILE.NAME_FLAGS` with type `bool`. Defaults to `false`.
      NTFS: bool,

      /// Field of `std.os.windows.FILE.NAME_FLAGS` with type `bool`. Defaults to `false`.
      DOS: bool,

      /// Field of `std.os.windows.FILE.NAME_FLAGS` with type `u5`. Defaults to `0`.
      Reserved2: u5,

      /// Field of `std.os.windows.FILE.NAME_FLAGS` with type `bool`. Defaults to `false`.
      UNSPECIFIED: bool,
    };

    /// The `std.os.windows.FILE.NOTIFY` struct in `std.os.windows.FILE`.
    pub const NOTIFY = struct {

      /// The `std.os.windows.FILE.NOTIFY.CHANGE` struct in `std.os.windows.FILE.NOTIFY`.
      pub const CHANGE = struct {

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        FILE_NAME: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        DIR_NAME: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        ATTRIBUTES: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        SIZE: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        LAST_WRITE: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        LAST_ACCESS: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        CREATION: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        EA: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        SECURITY: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        STREAM_NAME: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        STREAM_SIZE: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `bool`. Defaults to `false`.
        STREAM_WRITE: bool,

        /// Field of `std.os.windows.FILE.NOTIFY.CHANGE` with type `u20`. Defaults to `0`.
        Reserved12: u20,
      };

      /// The `std.os.windows.FILE.NOTIFY.INFORMATION` struct in `std.os.windows.FILE.NOTIFY`.
      pub const INFORMATION = struct {

        /// Field of `std.os.windows.FILE.NOTIFY.INFORMATION` with type `ULONG`.
        NextEntryOffset: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.INFORMATION` with type `ULONG`.
        Action: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.INFORMATION` with type `ULONG`.
        FileNameLength: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.INFORMATION` with type `[0]WCHAR`.
        FileName: [0]WCHAR,

        /// Call `std.os.windows.FILE.NOTIFY.INFORMATION.fileName(info: *INFORMATION)`. The result type is `[]WCHAR`.
        pub fn fileName(info: *INFORMATION) []WCHAR { unreachable; }
      };

      /// The `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` struct in `std.os.windows.FILE.NOTIFY`.
      pub const EXTENDED_INFORMATION = struct {

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `ULONG`.
        NextEntryOffset: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `ULONG`.
        Action: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        CreationTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        LastModificationTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        LastChangeTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        LastAccessTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        AllocatedLength: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        FileSize: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `ATTRIBUTE`.
        FileAttributes: ATTRIBUTE,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        FileId: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `LARGE_INTEGER`.
        ParentFileId: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `ULONG`.
        FileNameLength: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION` with type `[0]WCHAR`.
        FileName: [0]WCHAR,

        /// Call `std.os.windows.FILE.NOTIFY.EXTENDED_INFORMATION.fileName(info: *INFORMATION)`. The result type is `[]WCHAR`.
        pub fn fileName(info: *INFORMATION) []WCHAR { unreachable; }
      };

      /// The `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` struct in `std.os.windows.FILE.NOTIFY`.
      pub const FULL_INFORMATION = struct {

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `ULONG`.
        NextEntryOffset: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `ULONG`.
        Action: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        CreationTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        LastModificationTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        LastChangeTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        LastAccessTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        AllocatedLength: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        FileSize: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `ATTRIBUTE`.
        FileAttributes: ATTRIBUTE,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        FileId: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `LARGE_INTEGER`.
        ParentFileId: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `ULONG`.
        FileNameLength: ULONG,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `NAME_FLAGS`.
        FileNameFlags: NAME_FLAGS,

        /// Field of `std.os.windows.FILE.NOTIFY.FULL_INFORMATION` with type `[0]WCHAR`.
        FileName: [0]WCHAR,

        /// Call `std.os.windows.FILE.NOTIFY.FULL_INFORMATION.fileName(info: *INFORMATION)`. The result type is `[]WCHAR`.
        pub fn fileName(info: *INFORMATION) []WCHAR { unreachable; }
      };
    };

    /// The `std.os.windows.FILE.PIPE` struct in `std.os.windows.FILE`.
    pub const PIPE = struct {

      /// Define the `NamedPipeType` flags for `NtCreateNamedPipeFile`
      pub const TYPE = struct {

        /// Field of `std.os.windows.FILE.PIPE.TYPE` with type `u30`. Defaults to `0`.
        Reserved2: u30,

        /// Use `std.os.windows.FILE.PIPE.TYPE.VALID_MASK` from `std.os.windows.FILE.PIPE.TYPE`. See `windows.zig` for the target-specific definition.
        pub const VALID_MASK: TYPE = undefined;
      };

      /// Define the `CompletionMode` flags for `NtCreateNamedPipeFile`
      pub const COMPLETION_MODE = struct {

        /// Field of `std.os.windows.FILE.PIPE.COMPLETION_MODE` with type `u31`. Defaults to `0`.
        Reserved1: u31,
      };

      /// Define the `ReadMode` flags for `NtCreateNamedPipeFile`
      pub const READ_MODE = struct {

        /// Field of `std.os.windows.FILE.PIPE.READ_MODE` with type `u31`. Defaults to `0`.
        Reserved1: u31,
      };

      /// Define the `NamedPipeConfiguration` flags for `NtQueryInformationFile`
      pub const CONFIGURATION = enum {

        /// Use `.INBOUND` when a `std.os.windows.FILE.PIPE.CONFIGURATION` value is expected.
        INBOUND,

        /// Use `.OUTBOUND` when a `std.os.windows.FILE.PIPE.CONFIGURATION` value is expected.
        OUTBOUND,

        /// Use `.FULL_DUPLEX` when a `std.os.windows.FILE.PIPE.CONFIGURATION` value is expected.
        FULL_DUPLEX,
      };

      /// Define the `NamedPipeState` flags for `NtQueryInformationFile`
      pub const STATE = enum {

        /// Use `.DISCONNECTED` when a `std.os.windows.FILE.PIPE.STATE` value is expected.
        DISCONNECTED,

        /// Use `.LISTENING` when a `std.os.windows.FILE.PIPE.STATE` value is expected.
        LISTENING,

        /// Use `.CONNECTED` when a `std.os.windows.FILE.PIPE.STATE` value is expected.
        CONNECTED,

        /// Use `.CLOSING` when a `std.os.windows.FILE.PIPE.STATE` value is expected.
        CLOSING,
      };

      /// Define the `NamedPipeEnd` flags for `NtQueryInformationFile`
      pub const END = enum {

        /// Use `.CLIENT` when a `std.os.windows.FILE.PIPE.END` value is expected.
        CLIENT,

        /// Use `.SERVER` when a `std.os.windows.FILE.PIPE.END` value is expected.
        SERVER,
      };

      /// The `std.os.windows.FILE.PIPE.INFORMATION` struct in `std.os.windows.FILE.PIPE`.
      pub const INFORMATION = struct {

        /// Field of `std.os.windows.FILE.PIPE.INFORMATION` with type `READ_MODE`.
        ReadMode: READ_MODE,

        /// Field of `std.os.windows.FILE.PIPE.INFORMATION` with type `COMPLETION_MODE`.
        CompletionMode: COMPLETION_MODE,
      };

      /// The `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` struct in `std.os.windows.FILE.PIPE`.
      pub const LOCAL_INFORMATION = struct {

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `TYPE`.
        NamedPipeType: TYPE,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `CONFIGURATION`.
        NamedPipeConfiguration: CONFIGURATION,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        MaximumInstances: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        CurrentInstances: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        InboundQuota: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        ReadDataAvailable: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        OutboundQuota: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `ULONG`.
        WriteQuotaAvailable: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `STATE`.
        NamedPipeState: STATE,

        /// Field of `std.os.windows.FILE.PIPE.LOCAL_INFORMATION` with type `END`.
        NamedPipeEnd: END,
      };

      /// The `std.os.windows.FILE.PIPE.REMOTE_INFORMATION` struct in `std.os.windows.FILE.PIPE`.
      pub const REMOTE_INFORMATION = struct {

        /// Field of `std.os.windows.FILE.PIPE.REMOTE_INFORMATION` with type `LARGE_INTEGER`.
        CollectDataTime: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.PIPE.REMOTE_INFORMATION` with type `ULONG`.
        MaximumCollectionCount: ULONG,
      };

      /// The `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER` struct in `std.os.windows.FILE.PIPE`.
      pub const WAIT_FOR_BUFFER = struct {

        /// Field of `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER` with type `LARGE_INTEGER`.
        Timeout: LARGE_INTEGER,

        /// Field of `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER` with type `ULONG`.
        NameLength: ULONG,

        /// Field of `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER` with type `BOOLEAN`.
        TimeoutSpecified: BOOLEAN,

        /// Field of `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER` with type `[PATH_MAX_WIDE]WCHAR`.
        Name: [PATH_MAX_WIDE]WCHAR,

        /// Use `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER.WAIT_FOREVER` from `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER`. Defined as `std.math.minInt(LARGE_INTEGER)`.
        pub const WAIT_FOREVER: LARGE_INTEGER = std.math.minInt(LARGE_INTEGER);

        /// Call `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER.init(opts: struct { Timeout: ?LARGE_INTEGER = null, Name: []const WCHAR, })`. The result type is `WAIT_FOR_BUFFER`.
        pub fn init(opts: struct { Timeout: ?LARGE_INTEGER = null, Name: []const WCHAR, }) WAIT_FOR_BUFFER { unreachable; }

        /// Call `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER.getName(fpwfb: *const WAIT_FOR_BUFFER)`. The result type is `[]const WCHAR`.
        pub fn getName(fpwfb: *const WAIT_FOR_BUFFER) []const WCHAR { unreachable; }

        /// Call `std.os.windows.FILE.PIPE.WAIT_FOR_BUFFER.toBuffer(fpwfb: *const WAIT_FOR_BUFFER)`. The result type is `[]const u8`.
        pub fn toBuffer(fpwfb: *const WAIT_FOR_BUFFER) []const u8 { unreachable; }
      };
    };

    /// The `std.os.windows.FILE.ALL_INFORMATION` struct in `std.os.windows.FILE`.
    pub const ALL_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `BASIC_INFORMATION`.
      BasicInformation: BASIC_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `STANDARD_INFORMATION`.
      StandardInformation: STANDARD_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `INTERNAL_INFORMATION`.
      InternalInformation: INTERNAL_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `EA_INFORMATION`.
      EaInformation: EA_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `ACCESS_INFORMATION`.
      AccessInformation: ACCESS_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `POSITION_INFORMATION`.
      PositionInformation: POSITION_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `MODE.INFORMATION`.
      ModeInformation: MODE.INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `ALIGNMENT_INFORMATION`.
      AlignmentInformation: ALIGNMENT_INFORMATION,

      /// Field of `std.os.windows.FILE.ALL_INFORMATION` with type `NAME_INFORMATION`.
      NameInformation: NAME_INFORMATION,
    };

    /// The `std.os.windows.FILE.INTERNAL_INFORMATION` struct in `std.os.windows.FILE`.
    pub const INTERNAL_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.INTERNAL_INFORMATION` with type `LARGE_INTEGER`.
      IndexNumber: LARGE_INTEGER,
    };

    /// The `std.os.windows.FILE.EA_INFORMATION` struct in `std.os.windows.FILE`.
    pub const EA_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.EA_INFORMATION` with type `ULONG`.
      EaSize: ULONG,
    };

    /// The `std.os.windows.FILE.ACCESS_INFORMATION` struct in `std.os.windows.FILE`.
    pub const ACCESS_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.ACCESS_INFORMATION` with type `ACCESS_MASK`.
      AccessFlags: ACCESS_MASK,
    };

    /// This is not separated into RENAME_INFORMATION and RENAME_INFORMATION_EX because
    /// the only difference is the `Flags` type (BOOLEAN before _EX, ULONG in the _EX),
    /// which doesn't affect the struct layout--the offset of RootDirectory is the same
    /// regardless.
    pub const RENAME_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.RENAME_INFORMATION` with type `FLAGS`.
      Flags: FLAGS,

      /// Field of `std.os.windows.FILE.RENAME_INFORMATION` with type `?HANDLE`.
      RootDirectory: ?HANDLE,

      /// Field of `std.os.windows.FILE.RENAME_INFORMATION` with type `ULONG`.
      FileNameLength: ULONG,

      /// Field of `std.os.windows.FILE.RENAME_INFORMATION` with type `[PATH_MAX_WIDE]WCHAR`.
      FileName: [PATH_MAX_WIDE]WCHAR,

      /// Call `std.os.windows.FILE.RENAME_INFORMATION.init(opts: struct { Flags: FLAGS = .{}, RootDirectory: ?HANDLE = null, FileName: []const WCHAR, })`. The result type is `RENAME_INFORMATION`.
      pub fn init(opts: struct { Flags: FLAGS = .{}, RootDirectory: ?HANDLE = null, FileName: []const WCHAR, }) RENAME_INFORMATION { unreachable; }

      /// The `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` struct in `std.os.windows.FILE.RENAME_INFORMATION`.
      pub const FLAGS = struct {

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `bool`. Defaults to `false`.
        REPLACE_IF_EXISTS: bool,

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `bool`. Defaults to `false`.
        POSIX_SEMANTICS: bool,

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `bool`. Defaults to `false`.
        SUPPRESS_PIN_STATE_INHERITANCE: bool,

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `bool`. Defaults to `false`.
        SUPPRESS_STORAGE_RESERVE_INHERITANCE: bool,

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `bool`. Defaults to `false`.
        IGNORE_READONLY_ATTRIBUTE: bool,

        /// Field of `std.os.windows.FILE.RENAME_INFORMATION.FLAGS` with type `u23`. Defaults to `0`.
        Reserved9: u23,
      };

      /// Call `std.os.windows.FILE.RENAME_INFORMATION.getFileName(ri: *const RENAME_INFORMATION)`. The result type is `[]const WCHAR`.
      pub fn getFileName(ri: *const RENAME_INFORMATION) []const WCHAR { unreachable; }

      /// Call `std.os.windows.FILE.RENAME_INFORMATION.toBuffer(fri: *RENAME_INFORMATION)`. The result type is `[]u8`.
      pub fn toBuffer(fri: *RENAME_INFORMATION) []u8 { unreachable; }
    };

    /// The `std.os.windows.FILE.INFORMATION_CLASS` enum in `std.os.windows.FILE`.
    pub const INFORMATION_CLASS = enum {

      /// Use `.Directory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Directory,

      /// Use `.FullDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      FullDirectory,

      /// Use `.BothDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      BothDirectory,

      /// Use `.Basic` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Basic,

      /// Use `.Standard` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Standard,

      /// Use `.Internal` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Internal,

      /// Use `.Ea` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Ea,

      /// Use `.Access` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Access,

      /// Use `.Name` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Name,

      /// Use `.Rename` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Rename,

      /// Use `.Link` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Link,

      /// Use `.Names` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Names,

      /// Use `.Disposition` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Disposition,

      /// Use `.Position` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Position,

      /// Use `.FullEa` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      FullEa,

      /// Use `.Mode` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Mode,

      /// Use `.Alignment` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Alignment,

      /// Use `.All` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      All,

      /// Use `.Allocation` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Allocation,

      /// Use `.EndOfFile` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      EndOfFile,

      /// Use `.AlternateName` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      AlternateName,

      /// Use `.Stream` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Stream,

      /// Use `.Pipe` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Pipe,

      /// Use `.PipeLocal` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      PipeLocal,

      /// Use `.PipeRemote` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      PipeRemote,

      /// Use `.MailslotQuery` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      MailslotQuery,

      /// Use `.MailslotSet` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      MailslotSet,

      /// Use `.Compression` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Compression,

      /// Use `.ObjectId` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ObjectId,

      /// Use `.Completion` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Completion,

      /// Use `.MoveCluster` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      MoveCluster,

      /// Use `.Quota` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Quota,

      /// Use `.ReparsePoint` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ReparsePoint,

      /// Use `.NetworkOpen` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      NetworkOpen,

      /// Use `.AttributeTag` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      AttributeTag,

      /// Use `.Tracking` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Tracking,

      /// Use `.IdBothDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdBothDirectory,

      /// Use `.IdFullDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdFullDirectory,

      /// Use `.ValidDataLength` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ValidDataLength,

      /// Use `.ShortName` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ShortName,

      /// Use `.IoCompletionNotification` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IoCompletionNotification,

      /// Use `.IoStatusBlockRange` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IoStatusBlockRange,

      /// Use `.IoPriorityHint` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IoPriorityHint,

      /// Use `.SfioReserve` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      SfioReserve,

      /// Use `.SfioVolume` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      SfioVolume,

      /// Use `.HardLink` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      HardLink,

      /// Use `.ProcessIdsUsingFile` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ProcessIdsUsingFile,

      /// Use `.NormalizedName` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      NormalizedName,

      /// Use `.NetworkPhysicalName` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      NetworkPhysicalName,

      /// Use `.IdGlobalTxDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdGlobalTxDirectory,

      /// Use `.IsRemoteDevice` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IsRemoteDevice,

      /// Use `.Unused` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Unused,

      /// Use `.NumaNode` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      NumaNode,

      /// Use `.StandardLink` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      StandardLink,

      /// Use `.RemoteProtocol` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      RemoteProtocol,

      /// Use `.RenameBypassAccessCheck` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      RenameBypassAccessCheck,

      /// Use `.LinkBypassAccessCheck` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      LinkBypassAccessCheck,

      /// Use `.VolumeName` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      VolumeName,

      /// Use `.Id` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Id,

      /// Use `.IdExtdDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdExtdDirectory,

      /// Use `.ReplaceCompletion` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      ReplaceCompletion,

      /// Use `.HardLinkFullId` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      HardLinkFullId,

      /// Use `.IdExtdBothDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdExtdBothDirectory,

      /// Use `.DispositionEx` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      DispositionEx,

      /// Use `.RenameEx` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      RenameEx,

      /// Use `.RenameExBypassAccessCheck` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      RenameExBypassAccessCheck,

      /// Use `.DesiredStorageClass` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      DesiredStorageClass,

      /// Use `.Stat` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Stat,

      /// Use `.MemoryPartition` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      MemoryPartition,

      /// Use `.StatLx` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      StatLx,

      /// Use `.CaseSensitive` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      CaseSensitive,

      /// Use `.LinkEx` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      LinkEx,

      /// Use `.LinkExBypassAccessCheck` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      LinkExBypassAccessCheck,

      /// Use `.StorageReserveId` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      StorageReserveId,

      /// Use `.CaseSensitiveForceAccessCheck` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      CaseSensitiveForceAccessCheck,

      /// Use `.KnownFolder` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      KnownFolder,

      /// Use `.StatBasic` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      StatBasic,

      /// Use `.Id64ExtdDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Id64ExtdDirectory,

      /// Use `.Id64ExtdBothDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      Id64ExtdBothDirectory,

      /// Use `.IdAllExtdDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdAllExtdDirectory,

      /// Use `.IdAllExtdBothDirectory` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      IdAllExtdBothDirectory,

      /// Use `.StreamReservation` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      StreamReservation,

      /// Use `.MupProvider` when a `std.os.windows.FILE.INFORMATION_CLASS` value is expected.
      MupProvider,

      /// Use `std.os.windows.FILE.INFORMATION_CLASS.Maximum` from `std.os.windows.FILE.INFORMATION_CLASS`. Defined as `1 + @typeInfo(@This()).@"enum".field_names.len`.
      pub const Maximum: @typeInfo(@This()).@"enum".tag_type = 1 + @typeInfo(@This()).@"enum".field_names.len;
    };

    /// The `std.os.windows.FILE.BASIC_INFORMATION` struct in `std.os.windows.FILE`.
    pub const BASIC_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.BASIC_INFORMATION` with type `LARGE_INTEGER`.
      CreationTime: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.BASIC_INFORMATION` with type `LARGE_INTEGER`.
      LastAccessTime: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.BASIC_INFORMATION` with type `LARGE_INTEGER`.
      LastWriteTime: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.BASIC_INFORMATION` with type `LARGE_INTEGER`.
      ChangeTime: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.BASIC_INFORMATION` with type `ATTRIBUTE`.
      FileAttributes: ATTRIBUTE,
    };

    /// The `std.os.windows.FILE.STANDARD_INFORMATION` struct in `std.os.windows.FILE`.
    pub const STANDARD_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.STANDARD_INFORMATION` with type `LARGE_INTEGER`.
      AllocationSize: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.STANDARD_INFORMATION` with type `LARGE_INTEGER`.
      EndOfFile: LARGE_INTEGER,

      /// Field of `std.os.windows.FILE.STANDARD_INFORMATION` with type `ULONG`.
      NumberOfLinks: ULONG,

      /// Field of `std.os.windows.FILE.STANDARD_INFORMATION` with type `BOOLEAN`.
      DeletePending: BOOLEAN,

      /// Field of `std.os.windows.FILE.STANDARD_INFORMATION` with type `BOOLEAN`.
      Directory: BOOLEAN,
    };

    /// The `std.os.windows.FILE.POSITION_INFORMATION` struct in `std.os.windows.FILE`.
    pub const POSITION_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.POSITION_INFORMATION` with type `LARGE_INTEGER`.
      CurrentByteOffset: LARGE_INTEGER,
    };

    /// The `std.os.windows.FILE.FULL_EA_INFORMATION` struct in `std.os.windows.FILE`.
    pub const FULL_EA_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.FULL_EA_INFORMATION` with type `ULONG`.
      NextEntryOffset: ULONG,

      /// Field of `std.os.windows.FILE.FULL_EA_INFORMATION` with type `UCHAR`.
      Flags: UCHAR,

      /// Field of `std.os.windows.FILE.FULL_EA_INFORMATION` with type `UCHAR`.
      EaNameLength: UCHAR,

      /// Field of `std.os.windows.FILE.FULL_EA_INFORMATION` with type `USHORT`.
      EaValueLength: USHORT,

      /// Field of `std.os.windows.FILE.FULL_EA_INFORMATION` with type `[0]CHAR`.
      EaName: [0]CHAR,
    };

    /// The `std.os.windows.FILE.FS_DEVICE_INFORMATION` struct in `std.os.windows.FILE`.
    pub const FS_DEVICE_INFORMATION = struct {

      /// Field of `std.os.windows.FILE.FS_DEVICE_INFORMATION` with type `DEVICE_TYPE`.
      DeviceType: DEVICE_TYPE,

      /// Field of `std.os.windows.FILE.FS_DEVICE_INFORMATION` with type `ULONG`.
      Characteristics: ULONG,
    };

    /// Use `std.os.windows.FILE.USE_FILE_POINTER_POSITION` from `std.os.windows.FILE`. Defined as `-2`.
    pub const USE_FILE_POINTER_POSITION = -2;

    /// The `std.os.windows.FILE.ATTRIBUTE_TAG_INFO` struct in `std.os.windows.FILE`.
    pub const ATTRIBUTE_TAG_INFO = struct {

      /// Field of `std.os.windows.FILE.ATTRIBUTE_TAG_INFO` with type `DWORD`.
      FileAttributes: DWORD,

      /// Field of `std.os.windows.FILE.ATTRIBUTE_TAG_INFO` with type `IO_REPARSE_TAG`.
      ReparseTag: IO_REPARSE_TAG,
    };

    /// The `std.os.windows.FILE.SHARE` struct in `std.os.windows.FILE`.
    pub const SHARE = struct {

      /// The file can be opened for read access by other threads.
      READ: bool,

      /// The file can be opened for write access by other threads.
      WRITE: bool,

      /// The file can be opened for delete access by other threads.
      DELETE: bool,

      /// Field of `std.os.windows.FILE.SHARE` with type `u29`. Defaults to `0`.
      Reserved3: u29,

      /// Use `std.os.windows.FILE.SHARE.VALID_FLAGS` from `std.os.windows.FILE.SHARE`. See `windows.zig` for the target-specific definition.
      pub const VALID_FLAGS: SHARE = undefined;
    };

    /// The `std.os.windows.FILE.ATTRIBUTE` struct in `std.os.windows.FILE`.
    pub const ATTRIBUTE = struct {

      /// The file is read only. Applications can read the file, but cannot write to or delete it.
      READONLY: bool,

      /// The file is hidden. Do not include it in an ordinary directory listing.
      HIDDEN: bool,

      /// The file is part of or used exclusively by an operating system.
      SYSTEM: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `u1`. Defaults to `0`.
      Reserved3: u1,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      DIRECTORY: bool,

      /// The file should be archived. Applications use this attribute to mark files for backup or removal.
      ARCHIVE: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      DEVICE: bool,

      /// The file does not have other attributes set. This attribute is valid only if used alone.
      NORMAL: bool,

      /// The file is being used for temporary storage.
      TEMPORARY: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      SPARSE_FILE: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      REPARSE_POINT: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      COMPRESSED: bool,

      /// The data of a file is not immediately available. This attribute indicates that file data is physically moved to offline storage.
      /// This attribute is used by Remote Storage, the hierarchical storage management software. Applications should not arbitrarily change this attribute.
      OFFLINE: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      NOT_CONTENT_INDEXED: bool,

      /// The file or directory is encrypted. For a file, this means that all data in the file is encrypted. For a directory, this means that encryption is
      /// the default for newly created files and subdirectories. For more information, see File Encryption.
      ///
      /// This flag has no effect if `SYSTEM` is also specified.
      ///
      /// This flag is not supported on Home, Home Premium, Starter, or ARM editions of Windows.
      ENCRYPTED: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      INTEGRITY_STREAM: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      VIRTUAL: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      NO_SCRUB_DATA: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      EA_or_RECALL_ON_OPEN: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      PINNED: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      UNPINNED: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `u1`. Defaults to `0`.
      Reserved21: u1,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      RECALL_ON_DATA_ACCESS: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `u6`. Defaults to `0`.
      Reserved23: u6,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `bool`. Defaults to `false`.
      STRICTLY_SEQUENTIAL: bool,

      /// Field of `std.os.windows.FILE.ATTRIBUTE` with type `u2`. Defaults to `0`.
      Reserved30: u2,
    };

    /// Define the create disposition values
    pub const CREATE_DISPOSITION = enum {

      /// If the file already exists, replace it with the given file. If it does not, create the given file.
      SUPERSEDE,

      /// If the file already exists, open it instead of creating a new file.
      /// If it does not, fail the request and do not create a new file.
      OPEN,

      /// If the file already exists, fail the request and do not create or
      /// open the given file. If it does not, create the given file.
      CREATE,

      /// If the file already exists, open it. If it does not, create the given file.
      OPEN_IF,

      /// If the file already exists, open it and overwrite it. If it does not, fail the request.
      OVERWRITE,

      /// If the file already exists, open it and overwrite it. If it does not, create the given file.
      OVERWRITE_IF,

      /// Use `std.os.windows.FILE.CREATE_DISPOSITION.MAXIMUM_DISPOSITION` from `std.os.windows.FILE.CREATE_DISPOSITION`. Defined as `.OVERWRITE_IF`.
      pub const MAXIMUM_DISPOSITION: CREATE_DISPOSITION = .OVERWRITE_IF;
    };

    /// Define the create/open option flags
    pub const MODE = struct {

      /// The file being created or opened is a directory file. With this
      /// flag, the CreateDisposition parameter must be set to `.CREATE`,
      /// `.FILE_OPEN`, or `.OPEN_IF`. With this flag, other compatible
      /// CreateOptions flags include only the following: `SYNCHRONOUS_IO`,
      /// `WRITE_THROUGH`, `OPEN_FOR_BACKUP_INTENT`, and `OPEN_BY_FILE_ID`.
      DIRECTORY_FILE: bool,

      /// Applications that write data to the file must actually transfer the
      /// data into the file before any requested write operation is
      /// considered complete. This flag is automatically set if the
      /// CreateOptions flag `NO_INTERMEDIATE_BUFFERING` is set.
      WRITE_THROUGH: bool,

      /// All accesses to the file are sequential.
      SEQUENTIAL_ONLY: bool,

      /// The file cannot be cached or buffered in a driver's internal
      /// buffers. This flag is incompatible with the DesiredAccess
      /// `FILE_APPEND_DATA` flag.
      NO_INTERMEDIATE_BUFFERING: bool,

      /// The file being opened must not be a directory file or this call
      /// fails. The file object being opened can represent a data file, a
      /// logical, virtual, or physical device, or a volume.
      NON_DIRECTORY_FILE: bool,

      /// Create a tree connection for this file in order to open it over the
      /// network. This flag is not used by device and intermediate drivers.
      CREATE_TREE_CONNECTION: bool,

      /// Complete this operation immediately with an alternate success code
      /// of `STATUS_OPLOCK_BREAK_IN_PROGRESS` if the target file is
      /// oplocked, rather than blocking the caller's thread. If the file is
      /// oplocked, another caller already has access to the file. This flag
      /// is not used by device and intermediate drivers.
      COMPLETE_IF_OPLOCKED: bool,

      /// If the extended attributes on an existing file being opened
      /// indicate that the caller must understand EAs to properly interpret
      /// the file, fail this request because the caller does not understand
      /// how to deal with EAs. This flag is irrelevant for device and
      /// intermediate drivers.
      NO_EA_KNOWLEDGE: bool,

      /// Field of `std.os.windows.FILE.MODE` with type `bool`. Defaults to `false`.
      OPEN_REMOTE_INSTANCE: bool,

      /// Accesses to the file can be random, so no sequential read-ahead
      /// operations should be performed on the file by FSDs or the system.
      RANDOM_ACCESS: bool,

      /// Delete the file when the last handle to it is passed to `NtClose`.
      /// If this flag is set, the `DELETE` flag must be set in the
      /// DesiredAccess parameter.
      DELETE_ON_CLOSE: bool,

      /// The file name that is specified by the `ObjectAttributes` parameter
      /// includes the 8-byte file reference number for the file. This number
      /// is assigned by and specific to the particular file system. If the
      /// file is a reparse point, the file name will also include the name
      /// of a device. Note that the FAT file system does not support this
      /// flag. This flag is not used by device and intermediate drivers.
      OPEN_BY_FILE_ID: bool,

      /// The file is being opened for backup intent. Therefore, the system
      /// should check for certain access rights and grant the caller the
      /// appropriate access to the file before checking the DesiredAccess
      /// parameter against the file's security descriptor. This flag not
      /// used by device and intermediate drivers.
      OPEN_FOR_BACKUP_INTENT: bool,

      /// Suppress inheritance of `FILE_ATTRIBUTE.COMPRESSED` from the parent
      /// directory. This allows creation of a non-compressed file in a
      /// directory that is marked compressed.
      NO_COMPRESSION: bool,

      /// The file is being opened and an opportunistic lock on the file is
      /// being requested as a single atomic operation. The file system
      /// checks for oplocks before it performs the create operation and will
      /// fail the create with a return code of STATUS_CANNOT_BREAK_OPLOCK if
      /// the result would be to break an existing oplock. For more
      /// information, see the Remarks section.
      ///
      /// Windows Server 2008, Windows Vista, Windows Server 2003 and Windows
      /// XP:  This flag is not supported.
      ///
      /// This flag is supported on the following file systems: NTFS, FAT,
      /// and exFAT.
      OPEN_REQUIRING_OPLOCK: bool,

      /// Field of `std.os.windows.FILE.MODE` with type `u3`. Defaults to `0`.
      Reserved17: u3,

      /// This flag allows an application to request a filter opportunistic
      /// lock to prevent other applications from getting share violations.
      /// If there are already open handles, the create request will fail
      /// with STATUS_OPLOCK_NOT_GRANTED. For more information, see the
      /// Remarks section.
      RESERVE_OPFILTER: bool,

      /// Open a file with a reparse point and bypass normal reparse point
      /// processing for the file. For more information, see the Remarks
      /// section.
      OPEN_REPARSE_POINT: bool,

      /// Instructs any filters that perform offline storage or
      /// virtualization to not recall the contents of the file as a result
      /// of this open.
      OPEN_NO_RECALL: bool,

      /// This flag instructs the file system to capture the user associated
      /// with the calling thread. Any subsequent calls to
      /// `FltQueryVolumeInformation` or `ZwQueryVolumeInformationFile` using
      /// the returned handle will assume the captured user, rather than the
      /// calling user at the time, for purposes of computing the free space
      /// available to the caller. This applies to the following
      /// FsInformationClass values: `FileFsSizeInformation`,
      /// `FileFsFullSizeInformation`, and `FileFsFullSizeInformationEx`.
      OPEN_FOR_FREE_SPACE_QUERY: bool,

      /// Field of `std.os.windows.FILE.MODE` with type `u8`. Defaults to `0`.
      Reserved24: u8,

      /// Use `std.os.windows.FILE.MODE.VALID_OPTION_FLAGS` from `std.os.windows.FILE.MODE`. See `windows.zig` for the target-specific definition.
      pub const VALID_OPTION_FLAGS: MODE = undefined;

      /// Use `std.os.windows.FILE.MODE.VALID_PIPE_OPTION_FLAGS` from `std.os.windows.FILE.MODE`. See `windows.zig` for the target-specific definition.
      pub const VALID_PIPE_OPTION_FLAGS: MODE = undefined;

      /// Use `std.os.windows.FILE.MODE.VALID_MAILSLOT_OPTION_FLAGS` from `std.os.windows.FILE.MODE`. See `windows.zig` for the target-specific definition.
      pub const VALID_MAILSLOT_OPTION_FLAGS: MODE = undefined;

      /// Use `std.os.windows.FILE.MODE.VALID_SET_OPTION_FLAGS` from `std.os.windows.FILE.MODE`. See `windows.zig` for the target-specific definition.
      pub const VALID_SET_OPTION_FLAGS: MODE = undefined;

      /// The `std.os.windows.FILE.MODE.INFORMATION` struct in `std.os.windows.FILE.MODE`.
      pub const INFORMATION = struct {

        /// The set of flags that specify the mode in which the file can be
        /// accessed. These flags are a subset of `MODE`.
        Mode: MODE,
      };
    };
  };

  /// The `std.os.windows.DIRECTORY` struct in `std.os.windows`.
  pub const DIRECTORY = struct {

    /// The `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS` enum in `std.os.windows.DIRECTORY`.
    pub const NOTIFY_INFORMATION_CLASS = enum {

      /// Use `.Notify` when a `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS` value is expected.
      Notify,

      /// Use `.NotifyExtended` when a `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS` value is expected.
      NotifyExtended,

      /// Use `.NotifyFull` when a `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS` value is expected.
      NotifyFull,

      /// Use `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS.Maximum` from `std.os.windows.DIRECTORY.NOTIFY_INFORMATION_CLASS`. Defined as `1 + @typeInfo(@This()).@"enum".field_names.len`.
      pub const Maximum: @typeInfo(@This()).@"enum".tag_type = 1 + @typeInfo(@This()).@"enum".field_names.len;
    };
  };

  /// The `std.os.windows.CONSOLE` struct in `std.os.windows`.
  pub const CONSOLE = struct {

    /// The `std.os.windows.CONSOLE.USER_IO` struct in `std.os.windows.CONSOLE`.
    pub const USER_IO = struct {

      /// The `std.os.windows.CONSOLE.USER_IO.INFO` struct in `std.os.windows.CONSOLE.USER_IO`.
      pub const INFO = struct {

        /// The `std.os.windows.CONSOLE.USER_IO.INFO.CP` struct in `std.os.windows.CONSOLE.USER_IO.INFO`.
        pub const CP = struct {

          /// GetCP: output
          /// SetCP: input
          CodePage: UINT,

          /// input
          Mode: MODE,

          /// The `std.os.windows.CONSOLE.USER_IO.INFO.CP.MODE` enum in `std.os.windows.CONSOLE.USER_IO.INFO.CP`.
          pub const MODE = enum {

            /// Use `.Input` when a `std.os.windows.CONSOLE.USER_IO.INFO.CP.MODE` value is expected.
            Input,

            /// Use `.Output` when a `std.os.windows.CONSOLE.USER_IO.INFO.CP.MODE` value is expected.
            Output,
          };
        };

        /// The `std.os.windows.CONSOLE.USER_IO.INFO.WRITE` struct in `std.os.windows.CONSOLE.USER_IO.INFO`.
        pub const WRITE = struct {

          /// output, in bytes
          Size: DWORD,

          /// input
          Mode: MODE,

          /// The `std.os.windows.CONSOLE.USER_IO.INFO.WRITE.MODE` enum in `std.os.windows.CONSOLE.USER_IO.INFO.WRITE`.
          pub const MODE = enum {

            /// Use `.Character` when a `std.os.windows.CONSOLE.USER_IO.INFO.WRITE.MODE` value is expected.
            Character,

            /// Use `.WideCharacter` when a `std.os.windows.CONSOLE.USER_IO.INFO.WRITE.MODE` value is expected.
            WideCharacter,
          };
        };

        /// The `std.os.windows.CONSOLE.USER_IO.INFO.FILL` struct in `std.os.windows.CONSOLE.USER_IO.INFO`.
        pub const FILL = struct {

          /// input
          dwWriteCoord: COORD,

          /// input
          Tag: WITH.Tag,

          /// input
          With: WITH.Payload,

          /// input/output, in characters
          nLength: DWORD,

          /// The `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH` union in `std.os.windows.CONSOLE.USER_IO.INFO.FILL`.
          pub const WITH = union {

            /// Use `.Character` when a `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH` value is expected.
            Character,

            /// Use `.WideCharacter` when a `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH` value is expected.
            WideCharacter,

            /// Use `.Attribute` when a `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH` value is expected.
            Attribute,

            /// Use `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH.Tag` from `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH`. Defined as `@typeInfo(WITH).@"union".tag_type.?`.
            pub const Tag = @typeInfo(WITH).@"union".tag_type.?;

            /// Use `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH.Payload` from `std.os.windows.CONSOLE.USER_IO.INFO.FILL.WITH`. See `windows.zig` for the target-specific definition.
            pub const Payload = undefined;
          };
        };

        /// all output
        pub const SCREEN_BUFFER = struct {

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `COORD`.
          dwSize: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `COORD`.
          dwCursorPosition: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `COORD`.
          dwWindowPosition: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `WORD`.
          wAttributes: WORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `COORD`.
          dwWindowSize: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `COORD`.
          dwMaximumWindowSize: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `WORD`.
          wPopupAttributes: WORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `BOOL`.
          bFullscreenSupported: BOOL,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.SCREEN_BUFFER` with type `[16]COLORREF`.
          ColorTable: [16]COLORREF,
        };

        /// The `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER` struct in `std.os.windows.CONSOLE.USER_IO.INFO`.
        pub const READ_OUTPUT_CHARACTER = struct {

          /// input
          dwReadCoord: COORD,

          /// Field of `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER` with type `MODE`.
          Mode: MODE,

          /// output, in characters
          nLength: DWORD,

          /// The `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER.MODE` enum in `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER`.
          pub const MODE = enum {

            /// Use `.Character` when a `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER.MODE` value is expected.
            Character,

            /// Use `.WideCharacter` when a `std.os.windows.CONSOLE.USER_IO.INFO.READ_OUTPUT_CHARACTER.MODE` value is expected.
            WideCharacter,
          };
        };
      };

      /// Call `std.os.windows.CONSOLE.USER_IO.GET_CP(mode: INFO.CP.MODE)`. The result type is `Header.With(INFO.CP)`.
      pub fn GET_CP(mode: INFO.CP.MODE) Header.With(INFO.CP) { unreachable; }

      /// Use `std.os.windows.CONSOLE.USER_IO.GET_MODE` from `std.os.windows.CONSOLE.USER_IO`. Defined as `.init(.GetMode, undefined)`.
      pub const GET_MODE: Header.With(DWORD) = .init(.GetMode, undefined);

      /// Call `std.os.windows.CONSOLE.USER_IO.SET_MODE(mode: DWORD)`. The result type is `Header.With(DWORD)`.
      pub fn SET_MODE(mode: DWORD) Header.With(DWORD) { unreachable; }

      /// Call `std.os.windows.CONSOLE.USER_IO.WRITE(mode: INFO.WRITE.MODE)`. The result type is `Header.With(INFO.WRITE)`.
      pub fn WRITE(mode: INFO.WRITE.MODE) Header.With(INFO.WRITE) { unreachable; }

      /// Call `std.os.windows.CONSOLE.USER_IO.FILL(with: INFO.FILL.WITH, len: DWORD, coord: COORD)`. The result type is `Header.With(INFO.FILL)`.
      pub fn FILL(with: INFO.FILL.WITH, len: DWORD, coord: COORD) Header.With(INFO.FILL) { unreachable; }

      /// Call `std.os.windows.CONSOLE.USER_IO.SET_CP(mode: INFO.CP.MODE, cp: UINT)`. The result type is `Header.With(INFO.CP)`.
      pub fn SET_CP(mode: INFO.CP.MODE, cp: UINT) Header.With(INFO.CP) { unreachable; }

      /// Use `std.os.windows.CONSOLE.USER_IO.GET_SCREEN_BUFFER_INFO` from `std.os.windows.CONSOLE.USER_IO`. See `windows.zig` for the target-specific definition.
      pub const GET_SCREEN_BUFFER_INFO: Header.With(INFO.SCREEN_BUFFER) = undefined;

      /// Call `std.os.windows.CONSOLE.USER_IO.SET_CURSOR_POSITION(coord: COORD)`. The result type is `Header.With(COORD)`.
      pub fn SET_CURSOR_POSITION(coord: COORD) Header.With(COORD) { unreachable; }

      /// Call `std.os.windows.CONSOLE.USER_IO.SET_TEXT_ATTRIBUTE(attribute: WORD)`. The result type is `Header.With(WORD)`.
      pub fn SET_TEXT_ATTRIBUTE(attribute: WORD) Header.With(WORD) { unreachable; }

      /// Call `std.os.windows.CONSOLE.USER_IO.READ_OUTPUT_CHARACTER(coord: COORD, mode: INFO.READ_OUTPUT_CHARACTER.MODE)`. The result type is `Header.With(INFO.READ_OUTPUT_CHARACTER)`.
      pub fn READ_OUTPUT_CHARACTER(coord: COORD, mode: INFO.READ_OUTPUT_CHARACTER.MODE) Header.With(INFO.READ_OUTPUT_CHARACTER) { unreachable; }

      /// The `std.os.windows.CONSOLE.USER_IO.InputBuffer` struct in `std.os.windows.CONSOLE.USER_IO`.
      pub const InputBuffer = struct {

        /// Field of `std.os.windows.CONSOLE.USER_IO.InputBuffer` with type `u32`.
        Size: u32,

        /// Field of `std.os.windows.CONSOLE.USER_IO.InputBuffer` with type `*const anyopaque`.
        Pointer: *const anyopaque,
      };

      /// The `std.os.windows.CONSOLE.USER_IO.OutputBuffer` struct in `std.os.windows.CONSOLE.USER_IO`.
      pub const OutputBuffer = struct {

        /// Field of `std.os.windows.CONSOLE.USER_IO.OutputBuffer` with type `u32`.
        Size: u32,

        /// Field of `std.os.windows.CONSOLE.USER_IO.OutputBuffer` with type `*anyopaque`.
        Pointer: *anyopaque,
      };

      /// Call `std.os.windows.CONSOLE.USER_IO.Request(comptime in_len: u32, comptime out_len: u32)`. The result type is `type`.
      pub fn Request(comptime in_len: u32, comptime out_len: u32) type { unreachable; }

      /// The `std.os.windows.CONSOLE.USER_IO.Header` struct in `std.os.windows.CONSOLE.USER_IO`.
      pub const Header = struct {

        /// Field of `std.os.windows.CONSOLE.USER_IO.Header` with type `Operation`.
        Operation: Operation,

        /// Field of `std.os.windows.CONSOLE.USER_IO.Header` with type `u32`.
        Size: u32,

        /// Call `std.os.windows.CONSOLE.USER_IO.Header.With(comptime Data: type)`. The result type is `type`.
        pub fn With(comptime Data: type) type { unreachable; }
      };

      /// The `std.os.windows.CONSOLE.USER_IO.Operation` enum in `std.os.windows.CONSOLE.USER_IO`.
      pub const Operation = enum {

        /// Use `.GetCP` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        GetCP,

        /// Use `.GetMode` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        GetMode,

        /// Use `.SetMode` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        SetMode,

        /// Use `.Read` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        Read,

        /// Use `.Write` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        Write,

        /// Use `.Fill` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        Fill,

        /// Use `.SetCP` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        SetCP,

        /// Use `.GetScreenBufferInfo` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        GetScreenBufferInfo,

        /// Use `.SetCursorPosition` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        SetCursorPosition,

        /// Use `.SetTextAttribute` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        SetTextAttribute,

        /// Use `.ReadOutputCharacter` when a `std.os.windows.CONSOLE.USER_IO.Operation` value is expected.
        ReadOutputCharacter,
      };
    };
  };

  /// The `std.os.windows.AFD` struct in `std.os.windows`.
  pub const AFD = struct {

    /// Field of `std.os.windows.AFD` with type `bool`. Defaults to `false`.
    NO_FAST_IO: bool,

    /// Field of `std.os.windows.AFD` with type `bool`. Defaults to `false`.
    OVERLAPPED: bool,

    /// Field of `std.os.windows.AFD` with type `u30`. Defaults to `0`.
    Reserved0: u30,

    /// Use `std.os.windows.AFD.Mutability` from `std.os.windows.AFD`. Defined as `enum { @"const", @"var" }`.
    pub const Mutability = enum { @"const", @"var" };

    /// Call `std.os.windows.AFD.WSABUF(comptime mutability: Mutability)`. The result type is `type`.
    pub fn WSABUF(comptime mutability: Mutability) type { unreachable; }

    /// The `std.os.windows.AFD.GUARANTEE` enum in `std.os.windows.AFD`.
    pub const GUARANTEE = enum {

      /// Use `.BestEffort` when a `std.os.windows.AFD.GUARANTEE` value is expected.
      BestEffort,

      /// Use `.ControlledLoad` when a `std.os.windows.AFD.GUARANTEE` value is expected.
      ControlledLoad,

      /// Use `.Predictive` when a `std.os.windows.AFD.GUARANTEE` value is expected.
      Predictive,

      /// Use `.GuaranteedDelay` when a `std.os.windows.AFD.GUARANTEE` value is expected.
      GuaranteedDelay,

      /// Use `.Guaranteed` when a `std.os.windows.AFD.GUARANTEE` value is expected.
      Guaranteed,
    };

    /// Use `std.os.windows.AFD.DEVICE_NAME` from `std.os.windows.AFD`. Defined as `&.{ '\\', 'D', 'e', 'v', 'i', 'c', 'e', '\\', 'A', 'f', 'd' }`.
    pub const DEVICE_NAME: []const u16 = &.{ '\\', 'D', 'e', 'v', 'i', 'c', 'e', '\\', 'A', 'f', 'd' };

    /// The `std.os.windows.AFD.ENDPOINT_TYPE` struct in `std.os.windows.AFD`.
    pub const ENDPOINT_TYPE = struct {

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `bool`. Defaults to `false`.
      CONNECTIONLESS: bool,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `u3`. Defaults to `0`.
      Reserved1: u3,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `bool`. Defaults to `false`.
      MESSAGEMODE: bool,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `u3`. Defaults to `0`.
      Reserved5: u3,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `bool`. Defaults to `false`.
      RAW: bool,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `u22`. Defaults to `0`.
      Reserved9: u22,

      /// Field of `std.os.windows.AFD.ENDPOINT_TYPE` with type `bool`. Defaults to `false`.
      REGISTERED_IO: bool,
    };

    /// The `std.os.windows.AFD.OPEN_PACKET` struct in `std.os.windows.AFD`.
    pub const OPEN_PACKET = struct {

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `ENDPOINT_TYPE`.
      EndpointType: ENDPOINT_TYPE,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `LONG`.
      GroupID: LONG,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `LONG`.
      AddressFamily: LONG,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `LONG`.
      SocketType: LONG,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `LONG`.
      Protocol: LONG,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `ULONG`.
      TransportDeviceNameLength: ULONG,

      /// Field of `std.os.windows.AFD.OPEN_PACKET` with type `[1]WCHAR`.
      TransportDeviceName: [1]WCHAR,

      /// Use `std.os.windows.AFD.OPEN_PACKET.NAME` from `std.os.windows.AFD.OPEN_PACKET`. Defined as `"AfdOpenPacketXX"`.
      pub const NAME = "AfdOpenPacketXX";

      /// The `std.os.windows.AFD.OPEN_PACKET.FULL_EA_INFORMATION` struct in `std.os.windows.AFD.OPEN_PACKET`.
      pub const FULL_EA_INFORMATION = struct {

        /// Field of `std.os.windows.AFD.OPEN_PACKET.FULL_EA_INFORMATION` with type `[NAME.len:0]u8`. Defaults to `NAME.*`.
        Name: [NAME.len:0]u8,

        /// Field of `std.os.windows.AFD.OPEN_PACKET.FULL_EA_INFORMATION` with type `OPEN_PACKET`.
        Value: OPEN_PACKET,
      };
    };

    /// The `std.os.windows.AFD.BIND_INFO` struct in `std.os.windows.AFD`.
    pub const BIND_INFO = struct {

      /// Field of `std.os.windows.AFD.BIND_INFO` with type `MODE`.
      Mode: MODE,

      /// The `std.os.windows.AFD.BIND_INFO.MODE` enum in `std.os.windows.AFD.BIND_INFO`.
      pub const MODE = enum {

        /// Use `.Unix` when a `std.os.windows.AFD.BIND_INFO.MODE` value is expected.
        Unix,

        /// Use `.Passive` when a `std.os.windows.AFD.BIND_INFO.MODE` value is expected.
        Passive,

        /// Use `.Active` when a `std.os.windows.AFD.BIND_INFO.MODE` value is expected.
        Active,
      };
    };

    /// The `std.os.windows.AFD.LISTEN_INFO` struct in `std.os.windows.AFD`.
    pub const LISTEN_INFO = struct {

      /// Field of `std.os.windows.AFD.LISTEN_INFO` with type `BOOLEAN`.
      UseSAN: BOOLEAN,

      /// Field of `std.os.windows.AFD.LISTEN_INFO` with type `ULONG`.
      MaximumConnectionQueue: ULONG,

      /// Field of `std.os.windows.AFD.LISTEN_INFO` with type `BOOLEAN`.
      UseDelayedAcceptance: BOOLEAN,
    };

    /// The `std.os.windows.AFD.LISTEN_RESPONSE_INFO` struct in `std.os.windows.AFD`.
    pub const LISTEN_RESPONSE_INFO = struct {

      /// Field of `std.os.windows.AFD.LISTEN_RESPONSE_INFO` with type `ULONG`.
      Sequence: ULONG,
    };

    /// The `std.os.windows.AFD.ACCEPT_INFO` struct in `std.os.windows.AFD`.
    pub const ACCEPT_INFO = struct {

      /// Field of `std.os.windows.AFD.ACCEPT_INFO` with type `BOOLEAN`.
      UseSAN: BOOLEAN,

      /// Field of `std.os.windows.AFD.ACCEPT_INFO` with type `ULONG`.
      Sequence: ULONG,

      /// Field of `std.os.windows.AFD.ACCEPT_INFO` with type `HANDLE`.
      AcceptHandle: HANDLE,
    };

    /// The `std.os.windows.AFD.SUPER_ACCEPT_INFO` struct in `std.os.windows.AFD`.
    pub const SUPER_ACCEPT_INFO = struct {

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `BOOLEAN`.
      UseSAN: BOOLEAN,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `HANDLE`.
      AcceptHandle: HANDLE,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `PVOID`.
      AcceptEndpoint: PVOID,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `PVOID`.
      AcceptFileObject: PVOID,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `ULONG`.
      ReceiveDataLength: ULONG,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `ULONG`.
      LocalAddressLength: ULONG,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `ULONG`.
      RemoteAddressLength: ULONG,

      /// Field of `std.os.windows.AFD.SUPER_ACCEPT_INFO` with type `LISTEN_RESPONSE_INFO`.
      ListenResponseInfo: LISTEN_RESPONSE_INFO,
    };

    /// The `std.os.windows.AFD.DEFER_ACCEPT_INFO` struct in `std.os.windows.AFD`.
    pub const DEFER_ACCEPT_INFO = struct {

      /// Field of `std.os.windows.AFD.DEFER_ACCEPT_INFO` with type `ULONG`.
      Sequence: ULONG,

      /// Field of `std.os.windows.AFD.DEFER_ACCEPT_INFO` with type `BOOLEAN`.
      Reject: BOOLEAN,
    };

    /// The `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO` struct in `std.os.windows.AFD`.
    pub const PARTIAL_DISCONNECT_INFO = struct {

      /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO` with type `MODE`.
      DisconnectMode: MODE,

      /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO` with type `LARGE_INTEGER`.
      Timeout: LARGE_INTEGER,

      /// The `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` struct in `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO`.
      pub const MODE = struct {

        /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` with type `bool`. Defaults to `false`.
        SEND: bool,

        /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` with type `bool`. Defaults to `false`.
        RECEIVE: bool,

        /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` with type `bool`. Defaults to `false`.
        ABORTIVE: bool,

        /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` with type `bool`. Defaults to `false`.
        UNCONNECT_DATAGRAM: bool,

        /// Field of `std.os.windows.AFD.PARTIAL_DISCONNECT_INFO.MODE` with type `u28`. Defaults to `0`.
        Reserved4: u28,
      };
    };

    /// The `std.os.windows.AFD.RECEIVE_INFORMATION` struct in `std.os.windows.AFD`.
    pub const RECEIVE_INFORMATION = struct {

      /// Field of `std.os.windows.AFD.RECEIVE_INFORMATION` with type `ULONG`.
      BytesAvailable: ULONG,

      /// Field of `std.os.windows.AFD.RECEIVE_INFORMATION` with type `ULONG`.
      ExpeditedBytesAvailable: ULONG,
    };

    /// The `std.os.windows.AFD.HANDLE_INFO` struct in `std.os.windows.AFD`.
    pub const HANDLE_INFO = struct {

      /// Field of `std.os.windows.AFD.HANDLE_INFO` with type `HANDLE`.
      TdiAddressHandle: HANDLE,

      /// Field of `std.os.windows.AFD.HANDLE_INFO` with type `HANDLE`.
      TdiConnectionHandle: HANDLE,
    };

    /// The `std.os.windows.AFD.INFORMATION` struct in `std.os.windows.AFD`.
    pub const INFORMATION = struct {

      /// Field of `std.os.windows.AFD.INFORMATION` with type `TYPE`.
      InformationType: TYPE,

      /// The `std.os.windows.AFD.INFORMATION.TYPE` enum in `std.os.windows.AFD.INFORMATION`.
      pub const TYPE = enum {

        /// Use `.INLINE_MODE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        INLINE_MODE,

        /// Use `.NONBLOCKING_MODE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        NONBLOCKING_MODE,

        /// Use `.MAX_SEND_SIZE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        MAX_SEND_SIZE,

        /// Use `.SENDS_PENDING` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        SENDS_PENDING,

        /// Use `.MAX_PATH_SEND_SIZE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        MAX_PATH_SEND_SIZE,

        /// Use `.RECEIVE_WINDOW_SIZE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        RECEIVE_WINDOW_SIZE,

        /// Use `.SEND_WINDOW_SIZE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        SEND_WINDOW_SIZE,

        /// Use `.CONNECT_TIME` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        CONNECT_TIME,

        /// Use `.CIRCULAR_QUEUEING` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        CIRCULAR_QUEUEING,

        /// Use `.GROUP_ID_AND_TYPE` when a `std.os.windows.AFD.INFORMATION.TYPE` value is expected.
        GROUP_ID_AND_TYPE,
      };
    };

    /// The `std.os.windows.AFD.TRANSMIT_FILE_INFO` struct in `std.os.windows.AFD`.
    pub const TRANSMIT_FILE_INFO = struct {

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `LARGE_INTEGER`.
      Offset: LARGE_INTEGER,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `LARGE_INTEGER`.
      WriteLength: LARGE_INTEGER,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `ULONG`.
      SendPacketLength: ULONG,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `HANDLE`.
      FileHandle: HANDLE,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `PVOID`.
      Head: PVOID,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `ULONG`.
      HeadLength: ULONG,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `PVOID`.
      Tail: PVOID,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `ULONG`.
      TailLength: ULONG,

      /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO` with type `FLAGS`.
      Flags: FLAGS,

      /// The `std.os.windows.AFD.TRANSMIT_FILE_INFO.FLAGS` struct in `std.os.windows.AFD.TRANSMIT_FILE_INFO`.
      pub const FLAGS = struct {

        /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO.FLAGS` with type `bool`. Defaults to `false`.
        DISCONNECT: bool,

        /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO.FLAGS` with type `bool`. Defaults to `false`.
        REUSE_SOCKET: bool,

        /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO.FLAGS` with type `bool`. Defaults to `false`.
        WRITE_BEHIND: bool,

        /// Field of `std.os.windows.AFD.TRANSMIT_FILE_INFO.FLAGS` with type `u25`. Defaults to `0`.
        Reserved3: u25,
      };
    };

    /// The `std.os.windows.AFD.QUEUE_APC_INFO` struct in `std.os.windows.AFD`.
    pub const QUEUE_APC_INFO = struct {

      /// Field of `std.os.windows.AFD.QUEUE_APC_INFO` with type `HANDLE`.
      Thread: HANDLE,

      /// Field of `std.os.windows.AFD.QUEUE_APC_INFO` with type `PVOID`.
      ApcRoutine: PVOID,

      /// Field of `std.os.windows.AFD.QUEUE_APC_INFO` with type `PVOID`.
      ApcContext: PVOID,

      /// Field of `std.os.windows.AFD.QUEUE_APC_INFO` with type `PVOID`.
      SystemArgument1: PVOID,

      /// Field of `std.os.windows.AFD.QUEUE_APC_INFO` with type `PVOID`.
      SystemArgument2: PVOID,
    };

    /// The `std.os.windows.AFD.SEND_INFO` struct in `std.os.windows.AFD`.
    pub const SEND_INFO = struct {

      /// Field of `std.os.windows.AFD.SEND_INFO` with type `[*]const WSABUF(.@"const")`.
      BufferArray: [*]const WSABUF(.@"const"),

      /// Field of `std.os.windows.AFD.SEND_INFO` with type `ULONG`.
      BufferCount: ULONG,

      /// Field of `std.os.windows.AFD.SEND_INFO` with type `AFD`.
      AfdFlags: AFD,

      /// Field of `std.os.windows.AFD.SEND_INFO` with type `TDI.SEND`.
      TdiFlags: TDI.SEND,
    };

    /// The `std.os.windows.AFD.SEND_DATAGRAM_INFO` struct in `std.os.windows.AFD`.
    pub const SEND_DATAGRAM_INFO = struct {

      /// Field of `std.os.windows.AFD.SEND_DATAGRAM_INFO` with type `[*]const WSABUF(.@"const")`.
      BufferArray: [*]const WSABUF(.@"const"),

      /// Field of `std.os.windows.AFD.SEND_DATAGRAM_INFO` with type `ULONG`.
      BufferCount: ULONG,

      /// Field of `std.os.windows.AFD.SEND_DATAGRAM_INFO` with type `AFD`.
      AfdFlags: AFD,

      /// Field of `std.os.windows.AFD.SEND_DATAGRAM_INFO` with type `TDI.REQUEST.SEND_DATAGRAM`.
      TdiRequest: TDI.REQUEST.SEND_DATAGRAM,

      /// Field of `std.os.windows.AFD.SEND_DATAGRAM_INFO` with type `TDI.CONNECTION.INFORMATION`.
      TdiConnInfo: TDI.CONNECTION.INFORMATION,
    };

    /// The `std.os.windows.AFD.RECV_INFO` struct in `std.os.windows.AFD`.
    pub const RECV_INFO = struct {

      /// Field of `std.os.windows.AFD.RECV_INFO` with type `[*]const WSABUF(.@"var")`.
      BufferArray: [*]const WSABUF(.@"var"),

      /// Field of `std.os.windows.AFD.RECV_INFO` with type `ULONG`.
      BufferCount: ULONG,

      /// Field of `std.os.windows.AFD.RECV_INFO` with type `AFD`.
      AfdFlags: AFD,

      /// Field of `std.os.windows.AFD.RECV_INFO` with type `TDI.RECEIVE`.
      TdiFlags: TDI.RECEIVE,
    };

    /// The `std.os.windows.AFD.RECV_DATAGRAM_INFO` struct in `std.os.windows.AFD`.
    pub const RECV_DATAGRAM_INFO = struct {

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `[*]const WSABUF(.@"var")`.
      BufferArray: [*]const WSABUF(.@"var"),

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `ULONG`.
      BufferCount: ULONG,

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `AFD`.
      AfdFlags: AFD,

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `TDI.RECEIVE`.
      TdiFlags: TDI.RECEIVE,

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `PVOID`.
      Address: PVOID,

      /// Field of `std.os.windows.AFD.RECV_DATAGRAM_INFO` with type `*ULONG`.
      AddressLength: *ULONG,
    };

    /// The `std.os.windows.AFD.SOCKOPT_INFO` struct in `std.os.windows.AFD`.
    pub const SOCKOPT_INFO = struct {

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `Mode`.
      mode: Mode,

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `i32`.
      level: i32,

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `u32`.
      optname: u32,

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `u32`. Defaults to `1`.
      ding: u32,

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `*const anyopaque`.
      optval: *const anyopaque,

      /// Field of `std.os.windows.AFD.SOCKOPT_INFO` with type `usize`.
      optlen: usize,

      /// Use `std.os.windows.AFD.SOCKOPT_INFO.Mode` from `std.os.windows.AFD.SOCKOPT_INFO`. Defined as `enum(u32) { set = 1, get = 2, special = 3, _ }`.
      pub const Mode = enum(u32) { set = 1, get = 2, special = 3, _ };

      /// Use `std.os.windows.AFD.SOCKOPT_INFO.UNIX_PATH` from `std.os.windows.AFD.SOCKOPT_INFO`. Defined as `extern struct { Unknown0: usize = 0, Path: [PATH_MAX_WIDE:0]u16 }`.
      pub const UNIX_PATH = extern struct { Unknown0: usize = 0, Path: [PATH_MAX_WIDE:0]u16 };
    };
  };

  /// The `std.os.windows.TDI` struct in `std.os.windows`.
  pub const TDI = struct {

    /// Use `std.os.windows.TDI.STATUS` from `std.os.windows.TDI`. Defined as `NTSTATUS`.
    pub const STATUS = NTSTATUS;

    /// The `std.os.windows.TDI.CONNECTION` struct in `std.os.windows.TDI`.
    pub const CONNECTION = struct {

      /// Use `std.os.windows.TDI.CONNECTION.CONTEXT` from `std.os.windows.TDI.CONNECTION`. Defined as `PVOID`.
      pub const CONTEXT = PVOID;

      /// The `std.os.windows.TDI.CONNECTION.INFORMATION` struct in `std.os.windows.TDI.CONNECTION`.
      pub const INFORMATION = struct {

        /// length of user data buffer
        UserDataLength: LONG,

        /// pointer to user data buffer
        UserData: PVOID,

        /// length of following buffer
        OptionsLength: LONG,

        /// pointer to buffer containing options
        Options: PVOID,

        /// length of following buffer
        RemoteAddressLength: LONG,

        /// buffer containing the remote address
        RemoteAddress: PVOID,
      };
    };

    /// The `std.os.windows.TDI.ADDRESS` struct in `std.os.windows.TDI`.
    pub const ADDRESS = struct {

      /// The `std.os.windows.TDI.ADDRESS.TYPE` enum in `std.os.windows.TDI.ADDRESS`.
      pub const TYPE = enum {

        /// unspecified
        UNSPEC,

        /// local to host (pipes, portals,
        UNIX,

        /// internetwork: UDP, TCP, etc.
        IP,

        /// arpanet imp addresses
        IMPLINK,

        /// pup protocols: e.g. BSP
        PUP,

        /// mit CHAOS protocols
        CHAOS,

        /// XEROX NS protocols
        NS,

        /// Netware IPX
        IPX,

        /// nbs protocols
        NBS,

        /// european computer manufacturers
        ECMA,

        /// datakit protocols
        DATAKIT,

        /// CCITT protocols, X.25 etc
        CCITT,

        /// IBM SNA
        SNA,

        /// DECnet
        DECnet,

        /// Direct data link interface
        DLI,

        /// LAT
        LAT,

        /// NSC Hyperchannel
        HYLINK,

        /// AppleTalk
        APPLETALK,

        /// Netbios Addresses
        NETBIOS,

        /// Use `.OSI_TSAP` when a `std.os.windows.TDI.ADDRESS.TYPE` value is expected.
        OSI_TSAP,

        /// for WzMail
        NETONE,

        /// Banyan VINES IP
        VNS,

        /// NETBIOS address extensions
        NETBIOS_EX,

        /// IP version 6
        IP6,

        /// WCHAR Netbios address
        NETBIOS_UNICODE_EX,
      };

      /// The `std.os.windows.TDI.ADDRESS.IP` struct in `std.os.windows.TDI.ADDRESS`.
      pub const IP = struct {

        /// Field of `std.os.windows.TDI.ADDRESS.IP` with type `USHORT`.
        sin_port: USHORT,

        /// Field of `std.os.windows.TDI.ADDRESS.IP` with type `ULONG`.
        in_addr: ULONG,

        /// Field of `std.os.windows.TDI.ADDRESS.IP` with type `[8]UCHAR`.
        sin_zero: [8]UCHAR,
      };

      /// The `std.os.windows.TDI.ADDRESS.IP6` struct in `std.os.windows.TDI.ADDRESS`.
      pub const IP6 = struct {

        /// Field of `std.os.windows.TDI.ADDRESS.IP6` with type `USHORT`.
        sin_port: USHORT,

        /// Field of `std.os.windows.TDI.ADDRESS.IP6` with type `ULONG`.
        flowinfo: ULONG,

        /// Field of `std.os.windows.TDI.ADDRESS.IP6` with type `[8]USHORT`.
        addr: [8]USHORT,

        /// Field of `std.os.windows.TDI.ADDRESS.IP6` with type `ULONG`.
        scope_id: ULONG,
      };
    };

    /// The `std.os.windows.TDI.REQUEST` struct in `std.os.windows.TDI`.
    pub const REQUEST = struct {

      /// Field of `std.os.windows.TDI.REQUEST` with type `PVOID`.
      RequestNotifyObject: PVOID,

      /// Field of `std.os.windows.TDI.REQUEST` with type `PVOID`.
      RequestContext: PVOID,

      /// Field of `std.os.windows.TDI.REQUEST` with type `TDI.STATUS`.
      TdiStatus: TDI.STATUS,

      /// The `std.os.windows.TDI.REQUEST.STATUS` struct in `std.os.windows.TDI.REQUEST`.
      pub const STATUS = struct {

        /// status of request completion
        Status: TDI.STATUS,

        /// the request context
        RequestContext: PVOID,

        /// number of bytes transferred in the request
        BytesTransferred: ULONG,
      };

      /// The `std.os.windows.TDI.REQUEST.ASSOCIATE` struct in `std.os.windows.TDI.REQUEST`.
      pub const ASSOCIATE = struct {

        /// Field of `std.os.windows.TDI.REQUEST.ASSOCIATE` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.ASSOCIATE` with type `HANDLE`.
        AddressHandle: HANDLE,
      };

      /// The `std.os.windows.TDI.REQUEST.CONNECT` struct in `std.os.windows.TDI.REQUEST`.
      pub const CONNECT = struct {

        /// Field of `std.os.windows.TDI.REQUEST.CONNECT` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.CONNECT` with type `*CONNECTION.INFORMATION`.
        RequestConnectionInformation: *CONNECTION.INFORMATION,

        /// Field of `std.os.windows.TDI.REQUEST.CONNECT` with type `*CONNECTION.INFORMATION`.
        ReturnConnectionInformation: *CONNECTION.INFORMATION,

        /// Field of `std.os.windows.TDI.REQUEST.CONNECT` with type `LARGE_INTEGER`.
        Timeout: LARGE_INTEGER,
      };

      /// The `std.os.windows.TDI.REQUEST.ACCEPT` struct in `std.os.windows.TDI.REQUEST`.
      pub const ACCEPT = struct {

        /// Field of `std.os.windows.TDI.REQUEST.ACCEPT` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.ACCEPT` with type `*CONNECTION.INFORMATION`.
        RequestConnectionInformation: *CONNECTION.INFORMATION,

        /// Field of `std.os.windows.TDI.REQUEST.ACCEPT` with type `*CONNECTION.INFORMATION`.
        ReturnConnectionInformation: *CONNECTION.INFORMATION,
      };

      /// The `std.os.windows.TDI.REQUEST.LISTEN` struct in `std.os.windows.TDI.REQUEST`.
      pub const LISTEN = struct {

        /// Field of `std.os.windows.TDI.REQUEST.LISTEN` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.LISTEN` with type `*CONNECTION.INFORMATION`.
        RequestConnectionInformation: *CONNECTION.INFORMATION,

        /// Field of `std.os.windows.TDI.REQUEST.LISTEN` with type `*CONNECTION.INFORMATION`.
        ReturnConnectionInformation: *CONNECTION.INFORMATION,

        /// Field of `std.os.windows.TDI.REQUEST.LISTEN` with type `USHORT`.
        ListenFlags: USHORT,
      };

      /// The `std.os.windows.TDI.REQUEST.DISCONNECT` struct in `std.os.windows.TDI.REQUEST`.
      pub const DISCONNECT = struct {

        /// Field of `std.os.windows.TDI.REQUEST.DISCONNECT` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.DISCONNECT` with type `LARGE_INTEGER`.
        Timeout: LARGE_INTEGER,
      };

      /// The `std.os.windows.TDI.REQUEST.SEND` struct in `std.os.windows.TDI.REQUEST`.
      pub const SEND = struct {

        /// Field of `std.os.windows.TDI.REQUEST.SEND` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.SEND` with type `USHORT`.
        SendFlags: USHORT,
      };

      /// The `std.os.windows.TDI.REQUEST.RECEIVE` struct in `std.os.windows.TDI.REQUEST`.
      pub const RECEIVE = struct {

        /// Field of `std.os.windows.TDI.REQUEST.RECEIVE` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.RECEIVE` with type `USHORT`.
        ReceiveFlags: USHORT,
      };

      /// The `std.os.windows.TDI.REQUEST.SEND_DATAGRAM` struct in `std.os.windows.TDI.REQUEST`.
      pub const SEND_DATAGRAM = struct {

        /// Field of `std.os.windows.TDI.REQUEST.SEND_DATAGRAM` with type `REQUEST`.
        Request: REQUEST,

        /// Field of `std.os.windows.TDI.REQUEST.SEND_DATAGRAM` with type `*CONNECTION.INFORMATION`.
        SendDatagramInformation: *CONNECTION.INFORMATION,
      };
    };

    /// The `std.os.windows.TDI.RECEIVE` struct in `std.os.windows.TDI`.
    pub const RECEIVE = struct {

      /// Field of `std.os.windows.TDI.RECEIVE` with type `u2`. Defaults to `0`.
      Reserved0: u2,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      BROADCAST: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      MULTICAST: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      PARTIAL: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      NORMAL: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      EXPEDITED: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      PEEK: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      NO_RESPONSE_EXP: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      COPY_LOOKAHEAD: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      ENTIRE_MESSAGE: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      AT_DISPATCH_LEVEL: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      CONTROL_INFO: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      FORCE_INDICATION: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `bool`. Defaults to `false`.
      NO_PUSH: bool,

      /// Field of `std.os.windows.TDI.RECEIVE` with type `u17`. Defaults to `0`.
      Reserved12: u17,
    };

    /// The `std.os.windows.TDI.SEND` struct in `std.os.windows.TDI`.
    pub const SEND = struct {

      /// Field of `std.os.windows.TDI.SEND` with type `u5`. Defaults to `0`.
      Reserved0: u5,

      /// Field of `std.os.windows.TDI.SEND` with type `bool`. Defaults to `false`.
      EXPEDITED: bool,

      /// Field of `std.os.windows.TDI.SEND` with type `bool`. Defaults to `false`.
      PARTIAL: bool,

      /// Field of `std.os.windows.TDI.SEND` with type `bool`. Defaults to `false`.
      NO_RESPONSE_EXPECTED: bool,

      /// Field of `std.os.windows.TDI.SEND` with type `bool`. Defaults to `false`.
      NON_BLOCKING: bool,

      /// Field of `std.os.windows.TDI.SEND` with type `bool`. Defaults to `false`.
      AND_DISCONNECT: bool,

      /// Field of `std.os.windows.TDI.SEND` with type `u22`. Defaults to `0`.
      Reserved10: u22,
    };
  };

  /// The `std.os.windows.NET` struct in `std.os.windows`.
  pub const NET = struct {

    /// Use `std.os.windows.NET.LUID` from `std.os.windows.NET`. Defined as `packed struct(ULONG64) { Reserved: u24 = 0, Index: u24, IfType: u16 }`.
    pub const LUID = packed struct(ULONG64) { Reserved: u24 = 0, Index: u24, IfType: u16 };

    /// Use `std.os.windows.NET.IFINDEX` from `std.os.windows.NET`. Defined as `enum(ULONG) { _ }`.
    pub const IFINDEX = enum(ULONG) { _ };
  };

  /// The `std.os.windows.DNS` struct in `std.os.windows`.
  pub const DNS = struct {

    /// The `std.os.windows.DNS.INTERFACE_SETTINGS` struct in `std.os.windows.DNS`.
    pub const INTERFACE_SETTINGS = struct {

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG`.
      Version: ULONG,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG64`.
      Flags: ULONG64,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `PWSTR`.
      Domain: PWSTR,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `PWSTR`.
      NameServer: PWSTR,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `PWSTR`.
      SearchList: PWSTR,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG`.
      RegistrationEnabled: ULONG,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG`.
      RegisterAdapterName: ULONG,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG`.
      EnableLLMNR: ULONG,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `ULONG`.
      QueryAdapterName: ULONG,

      /// Field of `std.os.windows.DNS.INTERFACE_SETTINGS` with type `PWSTR`.
      ProfileNameServer: PWSTR,
    };

    /// Use `std.os.windows.DNS.ADDR_MAX_SOCKADDR_LENGTH` from `std.os.windows.DNS`. Defined as `32`.
    pub const ADDR_MAX_SOCKADDR_LENGTH = 32;

    /// The `std.os.windows.DNS.ADDR` struct in `std.os.windows.DNS`.
    pub const ADDR = struct {

      /// Field of `std.os.windows.DNS.ADDR` with type `[ADDR_MAX_SOCKADDR_LENGTH]CHAR`.
      MaxSa: [ADDR_MAX_SOCKADDR_LENGTH]CHAR,

      /// Field of `std.os.windows.DNS.ADDR` with type `[8]DWORD`.
      DnsAddrUserDword: [8]DWORD,

      /// The `std.os.windows.DNS.ADDR.ARRAY` struct in `std.os.windows.DNS.ADDR`.
      pub const ARRAY = struct {

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        MaxCount: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        AddrCount: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        Tag: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `WORD`.
        Family: WORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `WORD`.
        WordReserved: WORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        Flags: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        MatchFlag: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        Reserved1: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `DWORD`.
        Reserved2: DWORD,

        /// Field of `std.os.windows.DNS.ADDR.ARRAY` with type `[0]ADDR`.
        AddrArray: [0]ADDR,
      };
    };

    /// The `std.os.windows.DNS.CUSTOM_SERVER` struct in `std.os.windows.DNS`.
    pub const CUSTOM_SERVER = struct {

      /// Field of `std.os.windows.DNS.CUSTOM_SERVER` with type `CUSTOM_SERVER.TYPE`.
      ServerType: CUSTOM_SERVER.TYPE,

      /// Field of `std.os.windows.DNS.CUSTOM_SERVER` with type `FLAGS`.
      Flags: FLAGS,

      /// Field of `std.os.windows.DNS.CUSTOM_SERVER` with type `[ADDR_MAX_SOCKADDR_LENGTH]CHAR`.
      MaxSa: [ADDR_MAX_SOCKADDR_LENGTH]CHAR,

      /// Use `std.os.windows.DNS.CUSTOM_SERVER.TYPE` from `std.os.windows.DNS.CUSTOM_SERVER`. Defined as `enum(DWORD) { UDP = 0x1, DOH = 0x2, DOT = 0x3, _ }`.
      pub const TYPE = enum(DWORD) { UDP = 0x1, DOH = 0x2, DOT = 0x3, _ };

      /// The `std.os.windows.DNS.CUSTOM_SERVER.FLAGS` struct in `std.os.windows.DNS.CUSTOM_SERVER`.
      pub const FLAGS = struct {

        /// Field of `std.os.windows.DNS.CUSTOM_SERVER.FLAGS` with type `bool`. Defaults to `false`.
        UDP_FALLBACK: bool,

        /// Field of `std.os.windows.DNS.CUSTOM_SERVER.FLAGS` with type `bool`. Defaults to `false`.
        UPGRADE_FROM_WELL_KNOWN_SERVERS: bool,

        /// Field of `std.os.windows.DNS.CUSTOM_SERVER.FLAGS` with type `u62`. Defaults to `0`.
        Reserved2: u62,
      };
    };

    /// Use `std.os.windows.DNS.STATUS` from `std.os.windows.DNS`. Defined as `Win32Error`.
    pub const STATUS = Win32Error;

    /// The `std.os.windows.DNS.TYPE` enum in `std.os.windows.DNS`.
    pub const TYPE = enum {

      /// Use `.A` when a `std.os.windows.DNS.TYPE` value is expected.
      A,

      /// Use `.NS` when a `std.os.windows.DNS.TYPE` value is expected.
      NS,

      /// Use `.MD` when a `std.os.windows.DNS.TYPE` value is expected.
      MD,

      /// Use `.MF` when a `std.os.windows.DNS.TYPE` value is expected.
      MF,

      /// Use `.CNAME` when a `std.os.windows.DNS.TYPE` value is expected.
      CNAME,

      /// Use `.SOA` when a `std.os.windows.DNS.TYPE` value is expected.
      SOA,

      /// Use `.MB` when a `std.os.windows.DNS.TYPE` value is expected.
      MB,

      /// Use `.MG` when a `std.os.windows.DNS.TYPE` value is expected.
      MG,

      /// Use `.MR` when a `std.os.windows.DNS.TYPE` value is expected.
      MR,

      /// Use `.NULL` when a `std.os.windows.DNS.TYPE` value is expected.
      NULL,

      /// Use `.WKS` when a `std.os.windows.DNS.TYPE` value is expected.
      WKS,

      /// Use `.PTR` when a `std.os.windows.DNS.TYPE` value is expected.
      PTR,

      /// Use `.HINFO` when a `std.os.windows.DNS.TYPE` value is expected.
      HINFO,

      /// Use `.MINFO` when a `std.os.windows.DNS.TYPE` value is expected.
      MINFO,

      /// Use `.MX` when a `std.os.windows.DNS.TYPE` value is expected.
      MX,

      /// Use `.TEXT` when a `std.os.windows.DNS.TYPE` value is expected.
      TEXT,

      /// Use `.RP` when a `std.os.windows.DNS.TYPE` value is expected.
      RP,

      /// Use `.AFSDB` when a `std.os.windows.DNS.TYPE` value is expected.
      AFSDB,

      /// Use `.X25` when a `std.os.windows.DNS.TYPE` value is expected.
      X25,

      /// Use `.ISDN` when a `std.os.windows.DNS.TYPE` value is expected.
      ISDN,

      /// Use `.RT` when a `std.os.windows.DNS.TYPE` value is expected.
      RT,

      /// Use `.NSAP` when a `std.os.windows.DNS.TYPE` value is expected.
      NSAP,

      /// Use `.NSAPPTR` when a `std.os.windows.DNS.TYPE` value is expected.
      NSAPPTR,

      /// Use `.SIG` when a `std.os.windows.DNS.TYPE` value is expected.
      SIG,

      /// Use `.KEY` when a `std.os.windows.DNS.TYPE` value is expected.
      KEY,

      /// Use `.PX` when a `std.os.windows.DNS.TYPE` value is expected.
      PX,

      /// Use `.GPOS` when a `std.os.windows.DNS.TYPE` value is expected.
      GPOS,

      /// Use `.AAAA` when a `std.os.windows.DNS.TYPE` value is expected.
      AAAA,

      /// Use `.LOC` when a `std.os.windows.DNS.TYPE` value is expected.
      LOC,

      /// Use `.NXT` when a `std.os.windows.DNS.TYPE` value is expected.
      NXT,

      /// Use `.EID` when a `std.os.windows.DNS.TYPE` value is expected.
      EID,

      /// Use `.NIMLOC` when a `std.os.windows.DNS.TYPE` value is expected.
      NIMLOC,

      /// Use `.SRV` when a `std.os.windows.DNS.TYPE` value is expected.
      SRV,

      /// Use `.ATMA` when a `std.os.windows.DNS.TYPE` value is expected.
      ATMA,

      /// Use `.NAPTR` when a `std.os.windows.DNS.TYPE` value is expected.
      NAPTR,

      /// Use `.KX` when a `std.os.windows.DNS.TYPE` value is expected.
      KX,

      /// Use `.CERT` when a `std.os.windows.DNS.TYPE` value is expected.
      CERT,

      /// Use `.A6` when a `std.os.windows.DNS.TYPE` value is expected.
      A6,

      /// Use `.DNAME` when a `std.os.windows.DNS.TYPE` value is expected.
      DNAME,

      /// Use `.SINK` when a `std.os.windows.DNS.TYPE` value is expected.
      SINK,

      /// Use `.OPT` when a `std.os.windows.DNS.TYPE` value is expected.
      OPT,

      /// Use `.DS` when a `std.os.windows.DNS.TYPE` value is expected.
      DS,

      /// Use `.RRSIG` when a `std.os.windows.DNS.TYPE` value is expected.
      RRSIG,

      /// Use `.NSEC` when a `std.os.windows.DNS.TYPE` value is expected.
      NSEC,

      /// Use `.DNSKEY` when a `std.os.windows.DNS.TYPE` value is expected.
      DNSKEY,

      /// Use `.DHCID` when a `std.os.windows.DNS.TYPE` value is expected.
      DHCID,

      /// Use `.UINFO` when a `std.os.windows.DNS.TYPE` value is expected.
      UINFO,

      /// Use `.UID` when a `std.os.windows.DNS.TYPE` value is expected.
      UID,

      /// Use `.GID` when a `std.os.windows.DNS.TYPE` value is expected.
      GID,

      /// Use `.UNSPEC` when a `std.os.windows.DNS.TYPE` value is expected.
      UNSPEC,

      /// Use `.ADDRS` when a `std.os.windows.DNS.TYPE` value is expected.
      ADDRS,

      /// Use `.TKEY` when a `std.os.windows.DNS.TYPE` value is expected.
      TKEY,

      /// Use `.TSIG` when a `std.os.windows.DNS.TYPE` value is expected.
      TSIG,

      /// Use `.IXFR` when a `std.os.windows.DNS.TYPE` value is expected.
      IXFR,

      /// Use `.AXFR` when a `std.os.windows.DNS.TYPE` value is expected.
      AXFR,

      /// Use `.MAILB` when a `std.os.windows.DNS.TYPE` value is expected.
      MAILB,

      /// Use `.MAILA` when a `std.os.windows.DNS.TYPE` value is expected.
      MAILA,

      /// Use `.ALL` when a `std.os.windows.DNS.TYPE` value is expected.
      ALL,

      /// Use `.WINS` when a `std.os.windows.DNS.TYPE` value is expected.
      WINS,

      /// Use `.WINSR` when a `std.os.windows.DNS.TYPE` value is expected.
      WINSR,

      /// Use `.TLSA` when a `std.os.windows.DNS.TYPE` value is expected.
      TLSA,

      /// Use `.SVCB` when a `std.os.windows.DNS.TYPE` value is expected.
      SVCB,

      /// Use `.HTTPS` when a `std.os.windows.DNS.TYPE` value is expected.
      HTTPS,

      /// Use `std.os.windows.DNS.TYPE.NBSTAT` from `std.os.windows.DNS.TYPE`. Defined as `.WINSR`.
      pub const NBSTAT: TYPE = .WINSR;

      /// Use `std.os.windows.DNS.TYPE.ANY` from `std.os.windows.DNS.TYPE`. Defined as `.ALL`.
      pub const ANY: TYPE = .ALL;
    };

    /// The `std.os.windows.DNS.QUERY` struct in `std.os.windows.DNS`.
    pub const QUERY = struct {

      /// Use `std.os.windows.DNS.QUERY.STANDARD` from `std.os.windows.DNS.QUERY`. Defined as `.{}`.
      pub const STANDARD: QUERY = .{};

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      ACCEPT_TRUNCATED_RESPONSE: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      USE_TCP_ONLY: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_RECURSION: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      BYPASS_CACHE: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_WIRE_QUERY: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_LOCAL_NAME: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_HOSTS_FILE: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_NETBT: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      WIRE_ONLY: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      RETURN_MESSAGE: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      MULTICAST_ONLY: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      NO_MULTICAST: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      TREAT_AS_FQDN: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      ADDRCONFIG: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      DUAL_ADDR: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `u2`. Defaults to `0`.
      Reserved15: u2,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      MULTICAST_WAIT: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      MULTICAST_VERIFY: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `u1`. Defaults to `0`.
      Reserved19: u1,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      DONT_RESET_TTL_VALUES: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      DISABLE_IDN_ENCODING: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `u1`. Defaults to `0`.
      Reserved22: u1,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      APPEND_MULTILABEL: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `u34`. Defaults to `0`.
      Reserved24: u34,

      /// Field of `std.os.windows.DNS.QUERY` with type `bool`. Defaults to `false`.
      PARSE_ALL_RECORDS: bool,

      /// Field of `std.os.windows.DNS.QUERY` with type `u5`. Defaults to `0`.
      Reserved59: u5,

      /// The `std.os.windows.DNS.QUERY.REQUEST` struct in `std.os.windows.DNS.QUERY`.
      pub const REQUEST = struct {

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `DWORD`.
        Version: DWORD,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `PCWSTR`.
        QueryName: PCWSTR,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `TYPE`.
        QueryType: TYPE,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `QUERY`. Defaults to `.STANDARD`.
        QueryOptions: QUERY,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `?*ADDR.ARRAY`. Defaults to `null`.
        pDnsServerList: ?*ADDR.ARRAY,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `ULONG`. Defaults to `0`.
        InterfaceIndex: ULONG,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `?*const COMPLETION_ROUTINE`. Defaults to `null`.
        pQueryCompletionCallback: ?*const COMPLETION_ROUTINE,

        /// Field of `std.os.windows.DNS.QUERY.REQUEST` with type `?*anyopaque`. Defaults to `null`.
        pQueryContext: ?*anyopaque,
      };

      /// The `std.os.windows.DNS.QUERY.RESULT` struct in `std.os.windows.DNS.QUERY`.
      pub const RESULT = struct {

        /// Field of `std.os.windows.DNS.QUERY.RESULT` with type `ULONG`.
        Version: ULONG,

        /// Field of `std.os.windows.DNS.QUERY.RESULT` with type `STATUS`.
        QueryStatus: STATUS,

        /// Field of `std.os.windows.DNS.QUERY.RESULT` with type `QUERY`.
        QueryOptions: QUERY,

        /// Field of `std.os.windows.DNS.QUERY.RESULT` with type `?*RECORD`.
        pQueryRecords: ?*RECORD,

        /// Field of `std.os.windows.DNS.QUERY.RESULT` with type `?*anyopaque`.
        Reserved: ?*anyopaque,
      };

      /// The `std.os.windows.DNS.QUERY.CANCEL` struct in `std.os.windows.DNS.QUERY`.
      pub const CANCEL = struct {

        /// Field of `std.os.windows.DNS.QUERY.CANCEL` with type `[32]CHAR align(8)`.
        Reserved: [32]CHAR align(8),
      };

      /// Use `std.os.windows.DNS.QUERY.COMPLETION_ROUTINE` from `std.os.windows.DNS.QUERY`. See `windows.zig` for the target-specific definition.
      pub const COMPLETION_ROUTINE = undefined;
    };

    /// Use `std.os.windows.DNS.FREE_TYPE` from `std.os.windows.DNS`. Defined as `enum(c_int) { Flat = 0, RecordList, ParsedMessageFields }`.
    pub const FREE_TYPE = enum(c_int) { Flat = 0, RecordList, ParsedMessageFields };

    /// The `std.os.windows.DNS.RECORD` struct in `std.os.windows.DNS`.
    pub const RECORD = struct {

      /// Field of `std.os.windows.DNS.RECORD` with type `?*RECORD`.
      pNext: ?*RECORD,

      /// Field of `std.os.windows.DNS.RECORD` with type `*anyopaque`.
      pName: *anyopaque,

      /// Field of `std.os.windows.DNS.RECORD` with type `TYPE`.
      wType: TYPE,

      /// Field of `std.os.windows.DNS.RECORD` with type `WORD`.
      wDataLength: WORD,

      /// Field of `std.os.windows.DNS.RECORD` with type `FLAGS`.
      Flags: FLAGS,

      /// Field of `std.os.windows.DNS.RECORD` with type `DWORD`.
      dwTtl: DWORD,

      /// Field of `std.os.windows.DNS.RECORD` with type `DWORD`.
      dwReserved: DWORD,

      /// Field of `std.os.windows.DNS.RECORD` with type `extern union { A: [4]u8, AAAA: [16]u8 }`.
      Data: extern union { A: [4]u8, AAAA: [16]u8 },

      /// The `std.os.windows.DNS.RECORD.FLAGS` struct in `std.os.windows.DNS.RECORD`.
      pub const FLAGS = struct {

        /// Field of `std.os.windows.DNS.RECORD.FLAGS` with type `SECTION`.
        Section: SECTION,

        /// Field of `std.os.windows.DNS.RECORD.FLAGS` with type `u1`.
        Delete: u1,

        /// Field of `std.os.windows.DNS.RECORD.FLAGS` with type `u2`.
        CharSet: u2,

        /// Field of `std.os.windows.DNS.RECORD.FLAGS` with type `u3`.
        Unused: u3,

        /// Field of `std.os.windows.DNS.RECORD.FLAGS` with type `u24`.
        Reserved: u24,
      };
    };

    /// Use `std.os.windows.DNS.SECTION` from `std.os.windows.DNS`. Defined as `enum(u2) { Question, Answer, Authority, Additional }`.
    pub const SECTION = enum(u2) { Question, Answer, Authority, Additional };
  };

  /// The `std.os.windows.SYSTEM` struct in `std.os.windows`.
  pub const SYSTEM = struct {

    /// The `std.os.windows.SYSTEM.INFORMATION_CLASS` enum in `std.os.windows.SYSTEM`.
    pub const INFORMATION_CLASS = enum {

      /// Use `.Basic` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Basic,

      /// Use `.Performance` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Performance,

      /// Use `.TimeOfDay` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      TimeOfDay,

      /// Use `.Process` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Process,

      /// Use `.ProcessorPerformance` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      ProcessorPerformance,

      /// Use `.Interrupt` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Interrupt,

      /// Use `.Exception` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Exception,

      /// Use `.RegistryQuota` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      RegistryQuota,

      /// Use `.Lookaside` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Lookaside,

      /// Use `.CodeIntegrity` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      CodeIntegrity,

      /// Use `.Policy` when a `std.os.windows.SYSTEM.INFORMATION_CLASS` value is expected.
      Policy,
    };

    /// The `std.os.windows.SYSTEM.BASIC_INFORMATION` struct in `std.os.windows.SYSTEM`.
    pub const BASIC_INFORMATION = struct {

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      Reserved: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      TimerResolution: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      PageSize: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      NumberOfPhysicalPages: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      LowestPhysicalPageNumber: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      HighestPhysicalPageNumber: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG`.
      AllocationGranularity: ULONG,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG_PTR`.
      MinimumUserModeAddress: ULONG_PTR,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `ULONG_PTR`.
      MaximumUserModeAddress: ULONG_PTR,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `KAFFINITY`.
      ActiveProcessorsAffinityMask: KAFFINITY,

      /// Field of `std.os.windows.SYSTEM.BASIC_INFORMATION` with type `UCHAR`.
      NumberOfProcessors: UCHAR,
    };
  };

  /// The `std.os.windows.PROCESS` struct in `std.os.windows`.
  pub const PROCESS = struct {

    /// The `std.os.windows.PROCESS.INFORMATION` struct in `std.os.windows.PROCESS`.
    pub const INFORMATION = struct {

      /// Field of `std.os.windows.PROCESS.INFORMATION` with type `HANDLE`.
      hProcess: HANDLE,

      /// Field of `std.os.windows.PROCESS.INFORMATION` with type `HANDLE`.
      hThread: HANDLE,

      /// Field of `std.os.windows.PROCESS.INFORMATION` with type `DWORD`.
      dwProcessId: DWORD,

      /// Field of `std.os.windows.PROCESS.INFORMATION` with type `DWORD`.
      dwThreadId: DWORD,
    };

    /// The `std.os.windows.PROCESS.INFOCLASS` enum in `std.os.windows.PROCESS`.
    pub const INFOCLASS = enum {

      /// Use `.BasicInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      BasicInformation,

      /// Use `.QuotaLimits` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      QuotaLimits,

      /// Use `.IoCounters` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      IoCounters,

      /// Use `.VmCounters` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      VmCounters,

      /// Use `.Times` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Times,

      /// Use `.BasePriority` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      BasePriority,

      /// Use `.RaisePriority` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      RaisePriority,

      /// Use `.DebugPort` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DebugPort,

      /// Use `.ExceptionPort` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ExceptionPort,

      /// Use `.AccessToken` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      AccessToken,

      /// Use `.LdtInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      LdtInformation,

      /// Use `.LdtSize` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      LdtSize,

      /// Use `.DefaultHardErrorMode` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DefaultHardErrorMode,

      /// Use `.IoPortHandlers` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      IoPortHandlers,

      /// Use `.PooledUsageAndLimits` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      PooledUsageAndLimits,

      /// Use `.WorkingSetWatch` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      WorkingSetWatch,

      /// Use `.UserModeIOPL` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      UserModeIOPL,

      /// Use `.EnableAlignmentFaultFixup` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      EnableAlignmentFaultFixup,

      /// Use `.PriorityClass` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      PriorityClass,

      /// Use `.Wx86Information` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Wx86Information,

      /// Use `.HandleCount` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      HandleCount,

      /// Use `.AffinityMask` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      AffinityMask,

      /// Use `.PriorityBoost` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      PriorityBoost,

      /// Use `.DeviceMap` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DeviceMap,

      /// Use `.SessionInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      SessionInformation,

      /// Use `.ForegroundInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ForegroundInformation,

      /// Use `.Wow64Information` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Wow64Information,

      /// Use `.ImageFileName` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ImageFileName,

      /// Use `.LUIDDeviceMapsEnabled` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      LUIDDeviceMapsEnabled,

      /// Use `.BreakOnTermination` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      BreakOnTermination,

      /// Use `.DebugObjectHandle` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DebugObjectHandle,

      /// Use `.DebugFlags` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DebugFlags,

      /// Use `.HandleTracing` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      HandleTracing,

      /// Use `.IoPriority` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      IoPriority,

      /// Use `.ExecuteFlags` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ExecuteFlags,

      /// Use `.TlsInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      TlsInformation,

      /// Use `.Cookie` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Cookie,

      /// Use `.ImageInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ImageInformation,

      /// Use `.CycleTime` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      CycleTime,

      /// Use `.PagePriority` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      PagePriority,

      /// Use `.InstrumentationCallback` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      InstrumentationCallback,

      /// Use `.ThreadStackAllocation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ThreadStackAllocation,

      /// Use `.WorkingSetWatchEx` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      WorkingSetWatchEx,

      /// Use `.ImageFileNameWin32` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ImageFileNameWin32,

      /// Use `.ImageFileMapping` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ImageFileMapping,

      /// Use `.AffinityUpdateMode` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      AffinityUpdateMode,

      /// Use `.MemoryAllocationMode` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      MemoryAllocationMode,

      /// Use `.GroupInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      GroupInformation,

      /// Use `.TokenVirtualizationEnabled` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      TokenVirtualizationEnabled,

      /// Use `.OwnerInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      OwnerInformation,

      /// Use `.WindowInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      WindowInformation,

      /// Use `.HandleInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      HandleInformation,

      /// Use `.MitigationPolicy` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      MitigationPolicy,

      /// Use `.DynamicFunctionTableInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      DynamicFunctionTableInformation,

      /// Use `.HandleCheckingMode` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      HandleCheckingMode,

      /// Use `.KeepAliveCount` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      KeepAliveCount,

      /// Use `.RevokeFileHandles` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      RevokeFileHandles,

      /// Use `.WorkingSetControl` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      WorkingSetControl,

      /// Use `.HandleTable` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      HandleTable,

      /// Use `.CheckStackExtentsMode` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      CheckStackExtentsMode,

      /// Use `.CommandLineInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      CommandLineInformation,

      /// Use `.ProtectionInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      ProtectionInformation,

      /// Use `.MemoryExhaustion` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      MemoryExhaustion,

      /// Use `.FaultInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      FaultInformation,

      /// Use `.TelemetryIdInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      TelemetryIdInformation,

      /// Use `.CommitReleaseInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      CommitReleaseInformation,

      /// Use `.Reserved1Information` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Reserved1Information,

      /// Use `.Reserved2Information` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Reserved2Information,

      /// Use `.SubsystemProcess` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      SubsystemProcess,

      /// Use `.InPrivate` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      InPrivate,

      /// Use `.RaiseUMExceptionOnInvalidHandleClose` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      RaiseUMExceptionOnInvalidHandleClose,

      /// Use `.SubsystemInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      SubsystemInformation,

      /// Use `.Win32kSyscallFilterInformation` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      Win32kSyscallFilterInformation,

      /// Use `.EnergyTrackingState` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      EnergyTrackingState,

      /// Use `.NetworkIoCounters` when a `std.os.windows.PROCESS.INFOCLASS` value is expected.
      NetworkIoCounters,

      /// Use `std.os.windows.PROCESS.INFOCLASS.Max` from `std.os.windows.PROCESS.INFOCLASS`. Defined as `117`.
      pub const Max: @typeInfo(@This()).@"enum".tag_type = 117;
    };

    /// The `std.os.windows.PROCESS.BASIC_INFORMATION` struct in `std.os.windows.PROCESS`.
    pub const BASIC_INFORMATION = struct {

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `NTSTATUS`.
      ExitStatus: NTSTATUS,

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `*PEB`.
      PebBaseAddress: *PEB,

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `ULONG_PTR`.
      AffinityMask: ULONG_PTR,

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `KPRIORITY`.
      BasePriority: KPRIORITY,

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `ULONG_PTR`.
      UniqueProcessId: ULONG_PTR,

      /// Field of `std.os.windows.PROCESS.BASIC_INFORMATION` with type `ULONG_PTR`.
      InheritedFromUniqueProcessId: ULONG_PTR,
    };

    /// The `std.os.windows.PROCESS.VM_COUNTERS` struct in `std.os.windows.PROCESS`.
    pub const VM_COUNTERS = struct {

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      PeakVirtualSize: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      VirtualSize: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `ULONG`.
      PageFaultCount: ULONG,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      PeakWorkingSetSize: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      WorkingSetSize: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      QuotaPeakPagedPoolUsage: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      QuotaPagedPoolUsage: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      QuotaPeakNonPagedPoolUsage: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      QuotaNonPagedPoolUsage: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      PagefileUsage: SIZE_T,

      /// Field of `std.os.windows.PROCESS.VM_COUNTERS` with type `SIZE_T`.
      PeakPagefileUsage: SIZE_T,
    };
  };

  /// The `std.os.windows.THREAD` struct in `std.os.windows`.
  pub const THREAD = struct {

    /// The `std.os.windows.THREAD.INFOCLASS` enum in `std.os.windows.THREAD`.
    pub const INFOCLASS = enum {

      /// Use `.BasicInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      BasicInformation,

      /// Use `.Times` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      Times,

      /// Use `.Priority` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      Priority,

      /// Use `.BasePriority` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      BasePriority,

      /// Use `.AffinityMask` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      AffinityMask,

      /// Use `.ImpersonationToken` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      ImpersonationToken,

      /// Use `.DescriptorTableEntry` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      DescriptorTableEntry,

      /// Use `.EnableAlignmentFaultFixup` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      EnableAlignmentFaultFixup,

      /// Use `.EventPair_Reusable` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      EventPair_Reusable,

      /// Use `.QuerySetWin32StartAddress` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      QuerySetWin32StartAddress,

      /// Use `.ZeroTlsCell` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      ZeroTlsCell,

      /// Use `.PerformanceCount` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      PerformanceCount,

      /// Use `.AmILastThread` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      AmILastThread,

      /// Use `.IdealProcessor` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      IdealProcessor,

      /// Use `.PriorityBoost` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      PriorityBoost,

      /// Use `.SetTlsArrayAddress` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SetTlsArrayAddress,

      /// Use `.IsIoPending` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      IsIoPending,

      /// Use `.HideFromDebugger` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      HideFromDebugger,

      /// Use `.BreakOnTermination` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      BreakOnTermination,

      /// Use `.SwitchLegacyState` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SwitchLegacyState,

      /// Use `.IsTerminated` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      IsTerminated,

      /// Use `.LastSystemCall` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      LastSystemCall,

      /// Use `.IoPriority` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      IoPriority,

      /// Use `.CycleTime` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      CycleTime,

      /// Use `.PagePriority` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      PagePriority,

      /// Use `.ActualBasePriority` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      ActualBasePriority,

      /// Use `.TebInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      TebInformation,

      /// Use `.CSwitchMon` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      CSwitchMon,

      /// Use `.CSwitchPmu` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      CSwitchPmu,

      /// Use `.Wow64Context` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      Wow64Context,

      /// Use `.GroupInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      GroupInformation,

      /// Use `.UmsInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      UmsInformation,

      /// Use `.CounterProfiling` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      CounterProfiling,

      /// Use `.IdealProcessorEx` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      IdealProcessorEx,

      /// Use `.CpuAccountingInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      CpuAccountingInformation,

      /// Use `.SuspendCount` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SuspendCount,

      /// Use `.HeterogeneousCpuPolicy` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      HeterogeneousCpuPolicy,

      /// Use `.ContainerId` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      ContainerId,

      /// Use `.NameInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      NameInformation,

      /// Use `.SelectedCpuSets` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SelectedCpuSets,

      /// Use `.SystemThreadInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SystemThreadInformation,

      /// Use `.ActualGroupAffinity` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      ActualGroupAffinity,

      /// Use `.DynamicCodePolicyInfo` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      DynamicCodePolicyInfo,

      /// Use `.SubsystemInformation` when a `std.os.windows.THREAD.INFOCLASS` value is expected.
      SubsystemInformation,

      /// Use `std.os.windows.THREAD.INFOCLASS.Max` from `std.os.windows.THREAD.INFOCLASS`. Defined as `60`.
      pub const Max: @typeInfo(@This()).@"enum".tag_type = 60;
    };

    /// The `std.os.windows.THREAD.BASIC_INFORMATION` struct in `std.os.windows.THREAD`.
    pub const BASIC_INFORMATION = struct {

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `NTSTATUS`.
      ExitStatus: NTSTATUS,

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `PVOID`.
      TebBaseAddress: PVOID,

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `CLIENT_ID`.
      ClientId: CLIENT_ID,

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `KAFFINITY`.
      AffinityMask: KAFFINITY,

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `KPRIORITY`.
      Priority: KPRIORITY,

      /// Field of `std.os.windows.THREAD.BASIC_INFORMATION` with type `KPRIORITY`.
      BasePriority: KPRIORITY,
    };

    /// The `std.os.windows.THREAD.CREATE_FLAGS` struct in `std.os.windows.THREAD`.
    pub const CREATE_FLAGS = struct {

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      CREATE_SUSPENDED: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      SKIP_THREAD_ATTACH: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      HIDE_FROM_DEBUGGER: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      LOADER_WORKER: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      SKIP_LOADER_INIT: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `bool`. Defaults to `false`.
      BYPASS_PROCESS_FREEZE: bool,

      /// Field of `std.os.windows.THREAD.CREATE_FLAGS` with type `u26`. Defaults to `0`.
      Reserved6: u26,

      /// Use `std.os.windows.THREAD.CREATE_FLAGS.NONE` from `std.os.windows.THREAD.CREATE_FLAGS`. Defined as `.{}`.
      pub const NONE: CREATE_FLAGS = .{};
    };

    /// The `std.os.windows.THREAD.StackSize` enum in `std.os.windows.THREAD`.
    pub const StackSize = enum {

      /// The default size specified in the executable header
      default,
    };
  };

  /// Use `std.os.windows.HEAP` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const HEAP = undefined;

  /// The `std.os.windows.CTL_CODE` struct in `std.os.windows`.
  pub const CTL_CODE = struct {

    /// Field of `std.os.windows.CTL_CODE` with type `METHOD`.
    Method: METHOD,

    /// Field of `std.os.windows.CTL_CODE` with type `u12`.
    Function: u12,

    /// Field of `std.os.windows.CTL_CODE` with type `FILE_ACCESS`.
    Access: FILE_ACCESS,

    /// Field of `std.os.windows.CTL_CODE` with type `FILE_DEVICE`.
    DeviceType: FILE_DEVICE,

    /// The `std.os.windows.CTL_CODE.METHOD` enum in `std.os.windows.CTL_CODE`.
    pub const METHOD = enum {

      /// Use `.BUFFERED` when a `std.os.windows.CTL_CODE.METHOD` value is expected.
      BUFFERED,

      /// Use `.IN_DIRECT` when a `std.os.windows.CTL_CODE.METHOD` value is expected.
      IN_DIRECT,

      /// Use `.OUT_DIRECT` when a `std.os.windows.CTL_CODE.METHOD` value is expected.
      OUT_DIRECT,

      /// Use `.NEITHER` when a `std.os.windows.CTL_CODE.METHOD` value is expected.
      NEITHER,
    };

    /// The `std.os.windows.CTL_CODE.FILE_ACCESS` struct in `std.os.windows.CTL_CODE`.
    pub const FILE_ACCESS = struct {

      /// Field of `std.os.windows.CTL_CODE.FILE_ACCESS` with type `bool`. Defaults to `false`.
      READ: bool,

      /// Field of `std.os.windows.CTL_CODE.FILE_ACCESS` with type `bool`. Defaults to `false`.
      WRITE: bool,

      /// Use `std.os.windows.CTL_CODE.FILE_ACCESS.ANY` from `std.os.windows.CTL_CODE.FILE_ACCESS`. Defined as `.{ .READ = false, .WRITE = false }`.
      pub const ANY: FILE_ACCESS = .{ .READ = false, .WRITE = false };

      /// Use `std.os.windows.CTL_CODE.FILE_ACCESS.SPECIAL` from `std.os.windows.CTL_CODE.FILE_ACCESS`. Defined as `ANY`.
      pub const SPECIAL = ANY;
    };

    /// The `std.os.windows.CTL_CODE.FILE_DEVICE` enum in `std.os.windows.CTL_CODE`.
    pub const FILE_DEVICE = enum {

      /// Use `.BEEP` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      BEEP,

      /// Use `.CD_ROM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CD_ROM,

      /// Use `.CD_ROM_FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CD_ROM_FILE_SYSTEM,

      /// Use `.CONTROLLER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CONTROLLER,

      /// Use `.DATALINK` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DATALINK,

      /// Use `.DFS` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DFS,

      /// Use `.DISK` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DISK,

      /// Use `.DISK_FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DISK_FILE_SYSTEM,

      /// Use `.FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      FILE_SYSTEM,

      /// Use `.INPORT_PORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      INPORT_PORT,

      /// Use `.KEYBOARD` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      KEYBOARD,

      /// Use `.MAILSLOT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MAILSLOT,

      /// Use `.MIDI_IN` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MIDI_IN,

      /// Use `.MIDI_OUT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MIDI_OUT,

      /// Use `.MOUSE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MOUSE,

      /// Use `.MULTI_UNC_PROVIDER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MULTI_UNC_PROVIDER,

      /// Use `.NAMED_PIPE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NAMED_PIPE,

      /// Use `.NETWORK` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NETWORK,

      /// Use `.NETWORK_BROWSER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NETWORK_BROWSER,

      /// Use `.NETWORK_FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NETWORK_FILE_SYSTEM,

      /// Use `.NULL` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NULL,

      /// Use `.PARALLEL_PORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PARALLEL_PORT,

      /// Use `.PHYSICAL_NETCARD` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PHYSICAL_NETCARD,

      /// Use `.PRINTER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PRINTER,

      /// Use `.SCANNER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SCANNER,

      /// Use `.SERIAL_MOUSE_PORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SERIAL_MOUSE_PORT,

      /// Use `.SERIAL_PORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SERIAL_PORT,

      /// Use `.SCREEN` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SCREEN,

      /// Use `.SOUND` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SOUND,

      /// Use `.STREAMS` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      STREAMS,

      /// Use `.TAPE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      TAPE,

      /// Use `.TAPE_FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      TAPE_FILE_SYSTEM,

      /// Use `.TRANSPORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      TRANSPORT,

      /// Use `.UNKNOWN` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      UNKNOWN,

      /// Use `.VIDEO` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      VIDEO,

      /// Use `.VIRTUAL_DISK` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      VIRTUAL_DISK,

      /// Use `.WAVE_IN` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      WAVE_IN,

      /// Use `.WAVE_OUT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      WAVE_OUT,

      /// Use `.NETWORK_REDIRECTOR` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NETWORK_REDIRECTOR,

      /// Use `.BATTERY` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      BATTERY,

      /// Use `.BUS_EXTENDER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      BUS_EXTENDER,

      /// Use `.MODEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MODEM,

      /// Use `.VDM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      VDM,

      /// Use `.MASS_STORAGE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MASS_STORAGE,

      /// Use `.SMB` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SMB,

      /// Use `.KS` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      KS,

      /// Use `.CHANGER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CHANGER,

      /// Use `.SMARTCARD` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SMARTCARD,

      /// Use `.ACPI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      ACPI,

      /// Use `.DVD` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DVD,

      /// Use `.FULLSCREEN_VIDEO` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      FULLSCREEN_VIDEO,

      /// Use `.DFS_FILE_SYSTEM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DFS_FILE_SYSTEM,

      /// Use `.DFS_VOLUME` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DFS_VOLUME,

      /// Use `.SERENUM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SERENUM,

      /// Use `.TERMSRV` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      TERMSRV,

      /// Use `.KSEC` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      KSEC,

      /// Use `.FIPS` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      FIPS,

      /// Use `.INFINIBAND` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      INFINIBAND,

      /// Use `.VMBUS` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      VMBUS,

      /// Use `.CRYPT_PROVIDER` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CRYPT_PROVIDER,

      /// Use `.WPD` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      WPD,

      /// Use `.BLUETOOTH` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      BLUETOOTH,

      /// Use `.MT_COMPOSITE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MT_COMPOSITE,

      /// Use `.MT_TRANSPORT` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MT_TRANSPORT,

      /// Use `.BIOMETRIC` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      BIOMETRIC,

      /// Use `.PMI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PMI,

      /// Use `.EHSTOR` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      EHSTOR,

      /// Use `.DEVAPI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      DEVAPI,

      /// Use `.GPIO` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      GPIO,

      /// Use `.USBEX` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      USBEX,

      /// Use `.CONSOLE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      CONSOLE,

      /// Use `.NFP` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NFP,

      /// Use `.SYSENV` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SYSENV,

      /// Use `.VIRTUAL_BLOCK` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      VIRTUAL_BLOCK,

      /// Use `.POINT_OF_SERVICE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      POINT_OF_SERVICE,

      /// Use `.STORAGE_REPLICATION` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      STORAGE_REPLICATION,

      /// Use `.TRUST_ENV` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      TRUST_ENV,

      /// Use `.UCM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      UCM,

      /// Use `.UCMTCPCI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      UCMTCPCI,

      /// Use `.PERSISTENT_MEMORY` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PERSISTENT_MEMORY,

      /// Use `.NVDIMM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      NVDIMM,

      /// Use `.HOLOGRAPHIC` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      HOLOGRAPHIC,

      /// Use `.SDFXHCI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SDFXHCI,

      /// Use `.UCMUCSI` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      UCMUCSI,

      /// Use `.PRM` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      PRM,

      /// Use `.EVENT_COLLECTOR` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      EVENT_COLLECTOR,

      /// Use `.USB4` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      USB4,

      /// Use `.SOUNDWIRE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      SOUNDWIRE,

      /// Use `.MOUNTMGRCONTROLTYPE` when a `std.os.windows.CTL_CODE.FILE_DEVICE` value is expected.
      MOUNTMGRCONTROLTYPE,
    };

    /// Use `std.os.windows.CTL_CODE.SET_REPARSE_POINT` from `std.os.windows.CTL_CODE`. Defined as `.{ .DeviceType = .FILE_SYSTEM, .Function = 41, .Method = .BUFFERED, .Access = .SPECIAL }`.
    pub const SET_REPARSE_POINT: CTL_CODE = .{ .DeviceType = .FILE_SYSTEM, .Function = 41, .Method = .BUFFERED, .Access = .SPECIAL };

    /// Use `std.os.windows.CTL_CODE.GET_REPARSE_POINT` from `std.os.windows.CTL_CODE`. Defined as `.{ .DeviceType = .FILE_SYSTEM, .Function = 42, .Method = .BUFFERED, .Access = .ANY }`.
    pub const GET_REPARSE_POINT: CTL_CODE = .{ .DeviceType = .FILE_SYSTEM, .Function = 42, .Method = .BUFFERED, .Access = .ANY };

    /// The `std.os.windows.CTL_CODE.PIPE` struct in `std.os.windows.CTL_CODE`.
    pub const PIPE = struct {

      /// Use `std.os.windows.CTL_CODE.PIPE.ASSIGN_EVENT` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 0, .Method = .BUFFERED, .Access = .ANY }`.
      pub const ASSIGN_EVENT: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 0, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.DISCONNECT` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 1, .Method = .BUFFERED, .Access = .ANY }`.
      pub const DISCONNECT: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 1, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.LISTEN` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 2, .Method = .BUFFERED, .Access = .ANY }`.
      pub const LISTEN: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 2, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.PEEK` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 3, .Method = .BUFFERED, .Access = .{ .READ = true } }`.
      pub const PEEK: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 3, .Method = .BUFFERED, .Access = .{ .READ = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.QUERY_EVENT` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 4, .Method = .BUFFERED, .Access = .ANY }`.
      pub const QUERY_EVENT: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 4, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.TRANSCEIVE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 5, .Method = .NEITHER, .Access = .{ .READ = true, .WRITE = true } }`.
      pub const TRANSCEIVE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 5, .Method = .NEITHER, .Access = .{ .READ = true, .WRITE = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.WAIT` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 6, .Method = .BUFFERED, .Access = .ANY }`.
      pub const WAIT: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 6, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.IMPERSONATE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 7, .Method = .BUFFERED, .Access = .ANY }`.
      pub const IMPERSONATE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 7, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.SET_CLIENT_PROCESS` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 8, .Method = .BUFFERED, .Access = .ANY }`.
      pub const SET_CLIENT_PROCESS: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 8, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.QUERY_CLIENT_PROCESS` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 9, .Method = .BUFFERED, .Access = .ANY }`.
      pub const QUERY_CLIENT_PROCESS: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 9, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.GET_PIPE_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 10, .Method = .BUFFERED, .Access = .ANY }`.
      pub const GET_PIPE_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 10, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.SET_PIPE_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 11, .Method = .BUFFERED, .Access = .ANY }`.
      pub const SET_PIPE_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 11, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.GET_CONNECTION_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 12, .Method = .BUFFERED, .Access = .ANY }`.
      pub const GET_CONNECTION_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 12, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.SET_CONNECTION_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 13, .Method = .BUFFERED, .Access = .ANY }`.
      pub const SET_CONNECTION_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 13, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.GET_HANDLE_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 14, .Method = .BUFFERED, .Access = .ANY }`.
      pub const GET_HANDLE_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 14, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.SET_HANDLE_ATTRIBUTE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 15, .Method = .BUFFERED, .Access = .ANY }`.
      pub const SET_HANDLE_ATTRIBUTE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 15, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.CTL_CODE.PIPE.FLUSH` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 16, .Method = .BUFFERED, .Access = .{ .WRITE = true } }`.
      pub const FLUSH: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 16, .Method = .BUFFERED, .Access = .{ .WRITE = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.INTERNAL_READ` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 2045, .Method = .BUFFERED, .Access = .{ .READ = true } }`.
      pub const INTERNAL_READ: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 2045, .Method = .BUFFERED, .Access = .{ .READ = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.INTERNAL_WRITE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 2046, .Method = .BUFFERED, .Access = .{ .WRITE = true } }`.
      pub const INTERNAL_WRITE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 2046, .Method = .BUFFERED, .Access = .{ .WRITE = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.INTERNAL_TRANSCEIVE` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 2047, .Method = .NEITHER, .Access = .{ .READ = true, .WRITE = true } }`.
      pub const INTERNAL_TRANSCEIVE: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 2047, .Method = .NEITHER, .Access = .{ .READ = true, .WRITE = true } };

      /// Use `std.os.windows.CTL_CODE.PIPE.INTERNAL_READ_OVFLOW` from `std.os.windows.CTL_CODE.PIPE`. Defined as `.{ .DeviceType = .NAMED_PIPE, .Function = 2048, .Method = .BUFFERED, .Access = .{ .READ = true } }`.
      pub const INTERNAL_READ_OVFLOW: CTL_CODE = .{ .DeviceType = .NAMED_PIPE, .Function = 2048, .Method = .BUFFERED, .Access = .{ .READ = true } };
    };
  };

  /// The `std.os.windows.IOCTL` struct in `std.os.windows`.
  pub const IOCTL = struct {

    /// The `std.os.windows.IOCTL.AFD` struct in `std.os.windows.IOCTL`.
    pub const AFD = struct {

      /// Use `std.os.windows.IOCTL.AFD.BIND` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 0, .Method = .NEITHER })`.
      pub const BIND: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 0, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.CONNECT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 1, .Method = .NEITHER })`.
      pub const CONNECT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 1, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.START_LISTEN` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 2, .Method = .NEITHER })`.
      pub const START_LISTEN: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 2, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.WAIT_FOR_LISTEN` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 3, .Method = .BUFFERED })`.
      pub const WAIT_FOR_LISTEN: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 3, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.ACCEPT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 4, .Method = .BUFFERED })`.
      pub const ACCEPT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 4, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.RECEIVE` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 5, .Method = .NEITHER })`.
      pub const RECEIVE: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 5, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.RECEIVE_DATAGRAM` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 6, .Method = .NEITHER })`.
      pub const RECEIVE_DATAGRAM: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 6, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SEND` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 7, .Method = .NEITHER })`.
      pub const SEND: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 7, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SEND_DATAGRAM` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 8, .Method = .NEITHER })`.
      pub const SEND_DATAGRAM: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 8, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.POLL` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 9, .Method = .BUFFERED })`.
      pub const POLL: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 9, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.PARTIAL_DISCONNECT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 10, .Method = .NEITHER })`.
      pub const PARTIAL_DISCONNECT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 10, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.GET_ADDRESS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 11, .Method = .NEITHER })`.
      pub const GET_ADDRESS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 11, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.QUERY_RECEIVE_INFO` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 12, .Method = .NEITHER })`.
      pub const QUERY_RECEIVE_INFO: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 12, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.QUERY_HANDLES` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 13, .Method = .NEITHER })`.
      pub const QUERY_HANDLES: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 13, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SET_INFORMATION` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 14, .Method = .NEITHER })`.
      pub const SET_INFORMATION: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 14, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.GET_CONTEXT_LENGTH` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 15, .Method = .NEITHER })`.
      pub const GET_CONTEXT_LENGTH: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 15, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.GET_CONTEXT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 16, .Method = .NEITHER })`.
      pub const GET_CONTEXT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 16, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SET_CONTEXT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 17, .Method = .NEITHER })`.
      pub const SET_CONTEXT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 17, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SET_CONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 18, .Method = .BUFFERED })`.
      pub const SET_CONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 18, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SET_CONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 19, .Method = .BUFFERED })`.
      pub const SET_CONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 19, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SET_DISCONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 20, .Method = .BUFFERED })`.
      pub const SET_DISCONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 20, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SET_DISCONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 21, .Method = .BUFFERED })`.
      pub const SET_DISCONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 21, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_CONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 22, .Method = .BUFFERED })`.
      pub const GET_CONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 22, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_CONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 23, .Method = .BUFFERED })`.
      pub const GET_CONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 23, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_DISCONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 24, .Method = .BUFFERED })`.
      pub const GET_DISCONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 24, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_DISCONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 25, .Method = .BUFFERED })`.
      pub const GET_DISCONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 25, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SIZE_CONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 26, .Method = .BUFFERED })`.
      pub const SIZE_CONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 26, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SIZE_CONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 27, .Method = .BUFFERED })`.
      pub const SIZE_CONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 27, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SIZE_DISCONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 28, .Method = .BUFFERED })`.
      pub const SIZE_DISCONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 28, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SIZE_DISCONNECT_OPTIONS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 29, .Method = .BUFFERED })`.
      pub const SIZE_DISCONNECT_OPTIONS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 29, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_INFORMATION` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 30, .Method = .NEITHER })`.
      pub const GET_INFORMATION: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 30, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.TRANSMIT_FILE` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 31, .Method = .NEITHER })`.
      pub const TRANSMIT_FILE: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 31, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SUPER_ACCEPT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 32, .Method = .NEITHER })`.
      pub const SUPER_ACCEPT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 32, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.EVENT_SELECT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 33, .Method = .BUFFERED })`.
      pub const EVENT_SELECT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 33, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.ENUM_NETWORK_EVENTS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 34, .Method = .BUFFERED })`.
      pub const ENUM_NETWORK_EVENTS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 34, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.DEFER_ACCEPT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 35, .Method = .BUFFERED })`.
      pub const DEFER_ACCEPT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 35, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.WAIT_FOR_LISTEN_LIFO` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 36, .Method = .BUFFERED })`.
      pub const WAIT_FOR_LISTEN_LIFO: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 36, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SET_QOS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 37, .Method = .BUFFERED })`.
      pub const SET_QOS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 37, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_QOS` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 38, .Method = .BUFFERED })`.
      pub const GET_QOS: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 38, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.NO_OPERATION` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 39, .Method = .NEITHER })`.
      pub const NO_OPERATION: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 39, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.VALIDATE_GROUP` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 40, .Method = .BUFFERED })`.
      pub const VALIDATE_GROUP: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 40, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.GET_UNACCEPTED_CONNECT_DATA` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 41, .Method = .BUFFERED })`.
      pub const GET_UNACCEPTED_CONNECT_DATA: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 41, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.QUEUE_APC` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 42, .Method = .BUFFERED })`.
      pub const QUEUE_APC: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 42, .Method = .BUFFERED });

      /// Use `std.os.windows.IOCTL.AFD.SOCKOPT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 47, .Method = .NEITHER })`.
      pub const SOCKOPT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 47, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.SUPER_CONNECT` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 49, .Method = .NEITHER })`.
      pub const SUPER_CONNECT: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 49, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.RECV_MSG` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 51, .Method = .NEITHER })`.
      pub const RECV_MSG: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 51, .Method = .NEITHER });

      /// Use `std.os.windows.IOCTL.AFD.RIO` from `std.os.windows.IOCTL.AFD`. Defined as `@bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 70, .Method = .NEITHER })`.
      pub const RIO: CTL_CODE = @bitCast(CONTROL_CODE{ .DeviceType = .NETWORK, .Function = 70, .Method = .NEITHER });
    };

    /// The `std.os.windows.IOCTL.CONDRV` struct in `std.os.windows.IOCTL`.
    pub const CONDRV = struct {

      /// Use `std.os.windows.IOCTL.CONDRV.READ_IO` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 1, .Method = .OUT_DIRECT, .Access = .ANY }`.
      pub const READ_IO: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 1, .Method = .OUT_DIRECT, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.COMPLETE_IO` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 2, .Method = .NEITHER, .Access = .ANY }`.
      pub const COMPLETE_IO: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 2, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.READ_INPUT` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 3, .Method = .NEITHER, .Access = .ANY }`.
      pub const READ_INPUT: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 3, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.WRITE_OUTPUT` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 4, .Method = .NEITHER, .Access = .ANY }`.
      pub const WRITE_OUTPUT: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 4, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.ISSUE_USER_IO` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 5, .Method = .OUT_DIRECT, .Access = .ANY }`.
      pub const ISSUE_USER_IO: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 5, .Method = .OUT_DIRECT, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.DISCONNECT_PIPE` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 6, .Method = .NEITHER, .Access = .ANY }`.
      pub const DISCONNECT_PIPE: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 6, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.SET_SERVER_INFORMATION` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 7, .Method = .NEITHER, .Access = .ANY }`.
      pub const SET_SERVER_INFORMATION: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 7, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.GET_SERVER_PID` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 8, .Method = .NEITHER, .Access = .ANY }`.
      pub const GET_SERVER_PID: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 8, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.GET_DISPLAY_SIZE` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 9, .Method = .NEITHER, .Access = .ANY }`.
      pub const GET_DISPLAY_SIZE: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 9, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.UPDATE_DISPLAY` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 10, .Method = .NEITHER, .Access = .ANY }`.
      pub const UPDATE_DISPLAY: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 10, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.SET_CURSOR` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 11, .Method = .NEITHER, .Access = .ANY }`.
      pub const SET_CURSOR: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 11, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.ALLOW_VIA_UIACCESS` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 12, .Method = .NEITHER, .Access = .ANY }`.
      pub const ALLOW_VIA_UIACCESS: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 12, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.LAUNCH_SERVER` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 13, .Method = .NEITHER, .Access = .ANY }`.
      pub const LAUNCH_SERVER: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 13, .Method = .NEITHER, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.CONDRV.GET_FONT_SIZE` from `std.os.windows.IOCTL.CONDRV`. Defined as `.{ .DeviceType = .CONSOLE, .Function = 14, .Method = .NEITHER, .Access = .ANY }`.
      pub const GET_FONT_SIZE: CTL_CODE = .{ .DeviceType = .CONSOLE, .Function = 14, .Method = .NEITHER, .Access = .ANY };
    };

    /// The `std.os.windows.IOCTL.KSEC` struct in `std.os.windows.IOCTL`.
    pub const KSEC = struct {

      /// Use `std.os.windows.IOCTL.KSEC.GEN_RANDOM` from `std.os.windows.IOCTL.KSEC`. Defined as `.{ .DeviceType = .KSEC, .Function = 2, .Method = .BUFFERED, .Access = .ANY }`.
      pub const GEN_RANDOM: CTL_CODE = .{ .DeviceType = .KSEC, .Function = 2, .Method = .BUFFERED, .Access = .ANY };
    };

    /// The `std.os.windows.IOCTL.MOUNTMGR` struct in `std.os.windows.IOCTL`.
    pub const MOUNTMGR = struct {

      /// Use `std.os.windows.IOCTL.MOUNTMGR.QUERY_POINTS` from `std.os.windows.IOCTL.MOUNTMGR`. Defined as `.{ .DeviceType = .MOUNTMGRCONTROLTYPE, .Function = 2, .Method = .BUFFERED, .Access = .ANY }`.
      pub const QUERY_POINTS: CTL_CODE = .{ .DeviceType = .MOUNTMGRCONTROLTYPE, .Function = 2, .Method = .BUFFERED, .Access = .ANY };

      /// Use `std.os.windows.IOCTL.MOUNTMGR.QUERY_DOS_VOLUME_PATH` from `std.os.windows.IOCTL.MOUNTMGR`. Defined as `.{ .DeviceType = .MOUNTMGRCONTROLTYPE, .Function = 12, .Method = .BUFFERED, .Access = .ANY }`.
      pub const QUERY_DOS_VOLUME_PATH: CTL_CODE = .{ .DeviceType = .MOUNTMGRCONTROLTYPE, .Function = 12, .Method = .BUFFERED, .Access = .ANY };
    };
  };

  /// Use `std.os.windows.MAXIMUM_REPARSE_DATA_BUFFER_SIZE` from `std.os.windows`. Defined as `16 * 1024`.
  pub const MAXIMUM_REPARSE_DATA_BUFFER_SIZE: ULONG = 16 * 1024;

  /// The `std.os.windows.IO_REPARSE_TAG` struct in `std.os.windows`.
  pub const IO_REPARSE_TAG = struct {

    /// Field of `std.os.windows.IO_REPARSE_TAG` with type `u12`.
    Value: u12,

    /// Field of `std.os.windows.IO_REPARSE_TAG` with type `u4`. Defaults to `0`.
    Index: u4,

    /// Field of `std.os.windows.IO_REPARSE_TAG` with type `u12`. Defaults to `0`.
    ReservedBits: u12,

    /// Can have children if a directory.
    IsDirectory: bool,

    /// Represents another named entity in the system.
    IsSurrogate: bool,

    /// Must be `false` for non-Microsoft tags.
    IsReserved: bool,

    /// Owned by Microsoft.
    IsMicrosoft: bool,

    /// Use `std.os.windows.IO_REPARSE_TAG.RESERVED_INVALID` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsReserved = true, .Index = 0x8, .Value = 0x000 }`.
    pub const RESERVED_INVALID: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsReserved = true, .Index = 0x8, .Value = 0x000 };

    /// Use `std.os.windows.IO_REPARSE_TAG.MOUNT_POINT` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x003 }`.
    pub const MOUNT_POINT: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x003 };

    /// Use `std.os.windows.IO_REPARSE_TAG.HSM` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsReserved = true, .Value = 0x004 }`.
    pub const HSM: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsReserved = true, .Value = 0x004 };

    /// Use `std.os.windows.IO_REPARSE_TAG.DRIVE_EXTENDER` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x005 }`.
    pub const DRIVE_EXTENDER: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x005 };

    /// Use `std.os.windows.IO_REPARSE_TAG.HSM2` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x006 }`.
    pub const HSM2: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x006 };

    /// Use `std.os.windows.IO_REPARSE_TAG.SIS` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x007 }`.
    pub const SIS: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x007 };

    /// Use `std.os.windows.IO_REPARSE_TAG.WIM` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x008 }`.
    pub const WIM: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x008 };

    /// Use `std.os.windows.IO_REPARSE_TAG.CSV` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x009 }`.
    pub const CSV: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x009 };

    /// Use `std.os.windows.IO_REPARSE_TAG.DFS` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x00A }`.
    pub const DFS: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x00A };

    /// Use `std.os.windows.IO_REPARSE_TAG.FILTER_MANAGER` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x00B }`.
    pub const FILTER_MANAGER: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x00B };

    /// Use `std.os.windows.IO_REPARSE_TAG.SYMLINK` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x00C }`.
    pub const SYMLINK: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x00C };

    /// Use `std.os.windows.IO_REPARSE_TAG.IIS_CACHE` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x010 }`.
    pub const IIS_CACHE: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x010 };

    /// Use `std.os.windows.IO_REPARSE_TAG.DFSR` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x012 }`.
    pub const DFSR: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x012 };

    /// Use `std.os.windows.IO_REPARSE_TAG.DEDUP` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x013 }`.
    pub const DEDUP: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x013 };

    /// Use `std.os.windows.IO_REPARSE_TAG.APPXSTRM` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsReserved = true, .Value = 0x014 }`.
    pub const APPXSTRM: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsReserved = true, .Value = 0x014 };

    /// Use `std.os.windows.IO_REPARSE_TAG.NFS` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x014 }`.
    pub const NFS: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x014 };

    /// Use `std.os.windows.IO_REPARSE_TAG.FILE_PLACEHOLDER` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x015 }`.
    pub const FILE_PLACEHOLDER: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x015 };

    /// Use `std.os.windows.IO_REPARSE_TAG.DFM` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x016 }`.
    pub const DFM: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x016 };

    /// Use `std.os.windows.IO_REPARSE_TAG.WOF` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x017 }`.
    pub const WOF: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x017 };

    /// Call `std.os.windows.IO_REPARSE_TAG.WCI(index: u1)`. The result type is `IO_REPARSE_TAG`.
    pub fn WCI(index: u1) IO_REPARSE_TAG { unreachable; }

    /// Use `std.os.windows.IO_REPARSE_TAG.GLOBAL_REPARSE` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x0019 }`.
    pub const GLOBAL_REPARSE: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x0019 };

    /// Call `std.os.windows.IO_REPARSE_TAG.CLOUD(index: u4)`. The result type is `IO_REPARSE_TAG`.
    pub fn CLOUD(index: u4) IO_REPARSE_TAG { unreachable; }

    /// Use `std.os.windows.IO_REPARSE_TAG.APPEXECLINK` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x01B }`.
    pub const APPEXECLINK: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x01B };

    /// Use `std.os.windows.IO_REPARSE_TAG.PROJFS` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsDirectory = true, .Value = 0x01C }`.
    pub const PROJFS: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsDirectory = true, .Value = 0x01C };

    /// Use `std.os.windows.IO_REPARSE_TAG.LX_SYMLINK` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x01D }`.
    pub const LX_SYMLINK: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x01D };

    /// Use `std.os.windows.IO_REPARSE_TAG.STORAGE_SYNC` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x01E }`.
    pub const STORAGE_SYNC: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x01E };

    /// Use `std.os.windows.IO_REPARSE_TAG.WCI_TOMBSTONE` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x01F }`.
    pub const WCI_TOMBSTONE: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x01F };

    /// Use `std.os.windows.IO_REPARSE_TAG.UNHANDLED` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x020 }`.
    pub const UNHANDLED: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x020 };

    /// Use `std.os.windows.IO_REPARSE_TAG.ONEDRIVE` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x021 }`.
    pub const ONEDRIVE: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x021 };

    /// Use `std.os.windows.IO_REPARSE_TAG.PROJFS_TOMBSTONE` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x022 }`.
    pub const PROJFS_TOMBSTONE: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x022 };

    /// Use `std.os.windows.IO_REPARSE_TAG.AF_UNIX` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x023 }`.
    pub const AF_UNIX: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x023 };

    /// Use `std.os.windows.IO_REPARSE_TAG.LX_FIFO` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x024 }`.
    pub const LX_FIFO: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x024 };

    /// Use `std.os.windows.IO_REPARSE_TAG.LX_CHR` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x025 }`.
    pub const LX_CHR: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x025 };

    /// Use `std.os.windows.IO_REPARSE_TAG.LX_BLK` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .Value = 0x026 }`.
    pub const LX_BLK: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .Value = 0x026 };

    /// Use `std.os.windows.IO_REPARSE_TAG.LX_STORAGE_SYNC_FOLDER` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsDirectory = true, .Value = 0x027 }`.
    pub const LX_STORAGE_SYNC_FOLDER: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsDirectory = true, .Value = 0x027 };

    /// Call `std.os.windows.IO_REPARSE_TAG.WCI_LINK(index: u1)`. The result type is `IO_REPARSE_TAG`.
    pub fn WCI_LINK(index: u1) IO_REPARSE_TAG { unreachable; }

    /// Use `std.os.windows.IO_REPARSE_TAG.DATALESS_CIM` from `std.os.windows.IO_REPARSE_TAG`. Defined as `.{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x28 }`.
    pub const DATALESS_CIM: IO_REPARSE_TAG = .{ .IsMicrosoft = true, .IsSurrogate = true, .Value = 0x28 };
  };

  /// The `std.os.windows.ACCESS_MASK` struct in `std.os.windows`.
  pub const ACCESS_MASK = struct {

    /// Field of `std.os.windows.ACCESS_MASK` with type `Specific`. Defaults to `.{ .bits = 0 }`.
    SPECIFIC: Specific,

    /// Field of `std.os.windows.ACCESS_MASK` with type `Standard`. Defaults to `.{}`.
    STANDARD: Standard,

    /// Field of `std.os.windows.ACCESS_MASK` with type `u3`. Defaults to `0`.
    Reserved21: u3,

    /// Field of `std.os.windows.ACCESS_MASK` with type `bool`. Defaults to `false`.
    ACCESS_SYSTEM_SECURITY: bool,

    /// Field of `std.os.windows.ACCESS_MASK` with type `bool`. Defaults to `false`.
    MAXIMUM_ALLOWED: bool,

    /// Field of `std.os.windows.ACCESS_MASK` with type `u2`. Defaults to `0`.
    Reserved26: u2,

    /// Field of `std.os.windows.ACCESS_MASK` with type `Generic`. Defaults to `.{}`.
    GENERIC: Generic,

    /// The `std.os.windows.ACCESS_MASK.Specific` union in `std.os.windows.ACCESS_MASK`.
    pub const Specific = union {

      /// Use `.bits` when a `std.os.windows.ACCESS_MASK.Specific` value is expected.
      bits,

      /// Define access rights to files and directories
      FILE,

      /// Use `.FILE_DIRECTORY` when a `std.os.windows.ACCESS_MASK.Specific` value is expected.
      FILE_DIRECTORY,

      /// Use `.FILE_PIPE` when a `std.os.windows.ACCESS_MASK.Specific` value is expected.
      FILE_PIPE,

      /// Registry Specific Access Rights.
      KEY,

      /// Object Manager Object Type Specific Access Rights.
      OBJECT_TYPE,

      /// Object Manager Directory Specific Access Rights.
      DIRECTORY,

      /// Object Manager Symbolic Link Specific Access Rights.
      SYMBOLIC_LINK,

      /// Section Access Rights.
      SECTION,

      /// Session Specific Access Rights.
      SESSION,

      /// Process Specific Access Rights.
      PROCESS,

      /// Thread Specific Access Rights.
      THREAD,

      /// Partition Specific Access Rights.
      MEMORY_PARTITION,

      /// Generic mappings for transaction manager rights.
      TRANSACTIONMANAGER,

      /// Generic mappings for transaction rights.
      TRANSACTION,

      /// Generic mappings for resource manager rights.
      RESOURCEMANAGER,

      /// Generic mappings for enlistment rights.
      ENLISTMENT,

      /// Event Specific Access Rights.
      EVENT,

      /// Semaphore Specific Access Rights.
      SEMAPHORE,

      /// Token Specific Access Rights.
      TOKEN,

      /// Job Object Specific Access Rights.
      JOB_OBJECT,

      /// Mutant Specific Access Rights.
      MUTANT,

      /// Timer Specific Access Rights.
      TIMER,

      /// I/O Completion Specific Access Rights.
      IO_COMPLETION,

      /// The `std.os.windows.ACCESS_MASK.Specific.File` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const File = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        READ_DATA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        WRITE_DATA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        APPEND_DATA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        READ_EA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        WRITE_EA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        EXECUTE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `u1`. Defaults to `0`.
        Reserved6: u1,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        READ_ATTRIBUTES: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `bool`. Defaults to `false`.
        WRITE_ATTRIBUTES: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.File` with type `u7`. Defaults to `0`.
        Reserved9: u7,

        /// Use `std.os.windows.ACCESS_MASK.Specific.File.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.File`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.File.GENERIC_READ` from `std.os.windows.ACCESS_MASK.Specific.File`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.File.GENERIC_WRITE` from `std.os.windows.ACCESS_MASK.Specific.File`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.File.GENERIC_EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.File`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_EXECUTE: ACCESS_MASK = undefined;

        /// The `std.os.windows.ACCESS_MASK.Specific.File.Directory` struct in `std.os.windows.ACCESS_MASK.Specific.File`.
        pub const Directory = struct {

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          LIST: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          ADD_FILE: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          ADD_SUBDIRECTORY: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          READ_EA: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          WRITE_EA: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          TRAVERSE: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          DELETE_CHILD: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          READ_ATTRIBUTES: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `bool`. Defaults to `false`.
          WRITE_ATTRIBUTES: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Directory` with type `u7`. Defaults to `0`.
          Reserved9: u7,
        };

        /// The `std.os.windows.ACCESS_MASK.Specific.File.Pipe` struct in `std.os.windows.ACCESS_MASK.Specific.File`.
        pub const Pipe = struct {

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `bool`. Defaults to `false`.
          READ_DATA: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `bool`. Defaults to `false`.
          WRITE_DATA: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `bool`. Defaults to `false`.
          CREATE_PIPE_INSTANCE: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `u4`. Defaults to `0`.
          Reserved3: u4,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `bool`. Defaults to `false`.
          READ_ATTRIBUTES: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `bool`. Defaults to `false`.
          WRITE_ATTRIBUTES: bool,

          /// Field of `std.os.windows.ACCESS_MASK.Specific.File.Pipe` with type `u7`. Defaults to `0`.
          Reserved9: u7,
        };
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Key` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Key = struct {

        /// Required to query the values of a registry key.
        QUERY_VALUE: bool,

        /// Required to create, delete, or set a registry value.
        SET_VALUE: bool,

        /// Required to create a subkey of a registry key.
        CREATE_SUB_KEY: bool,

        /// Required to enumerate the subkeys of a registry key.
        ENUMERATE_SUB_KEYS: bool,

        /// Required to request change notifications for a registry key or for subkeys of a registry key.
        NOTIFY: bool,

        /// Reserved for system use.
        CREATE_LINK: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Key` with type `u2`. Defaults to `0`.
        Reserved6: u2,

        /// Indicates that an application on 64-bit Windows should operate on the 64-bit registry view.
        /// This flag is ignored by 32-bit Windows.
        WOW64_64KEY: bool,

        /// Indicates that an application on 64-bit Windows should operate on the 32-bit registry view.
        /// This flag is ignored by 32-bit Windows.
        WOW64_32KEY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Key` with type `u6`. Defaults to `0`.
        Reserved10: u6,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Key.WOW64_RES` from `std.os.windows.ACCESS_MASK.Specific.Key`. See `windows.zig` for the target-specific definition.
        pub const WOW64_RES: ACCESS_MASK = undefined;

        /// Combines the STANDARD_RIGHTS_READ, KEY_QUERY_VALUE, KEY_ENUMERATE_SUB_KEYS, and KEY_NOTIFY values.
        pub const READ: ACCESS_MASK = undefined;

        /// Combines the STANDARD_RIGHTS_WRITE, KEY_SET_VALUE, and KEY_CREATE_SUB_KEY access rights.
        pub const WRITE: ACCESS_MASK = undefined;

        /// Equivalent to KEY_READ.
        pub const EXECUTE = READ;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Key.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Key`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.ObjectType` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const ObjectType = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ObjectType` with type `bool`. Defaults to `false`.
        CREATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ObjectType` with type `u15`. Defaults to `0`.
        Reserved1: u15,

        /// Use `std.os.windows.ACCESS_MASK.Specific.ObjectType.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.ObjectType`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Directory` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Directory = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Directory` with type `bool`. Defaults to `false`.
        QUERY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Directory` with type `bool`. Defaults to `false`.
        TRAVERSE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Directory` with type `bool`. Defaults to `false`.
        CREATE_OBJECT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Directory` with type `bool`. Defaults to `false`.
        CREATE_SUBDIRECTORY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Directory` with type `u12`. Defaults to `0`.
        Reserved3: u12,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Directory.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Directory`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.SymbolicLink` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const SymbolicLink = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.SymbolicLink` with type `bool`. Defaults to `false`.
        QUERY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.SymbolicLink` with type `bool`. Defaults to `false`.
        SET: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.SymbolicLink` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.SymbolicLink.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.SymbolicLink`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.SymbolicLink.ALL_ACCESS_EX` from `std.os.windows.ACCESS_MASK.Specific.SymbolicLink`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS_EX: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Section` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Section = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `bool`. Defaults to `false`.
        QUERY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `bool`. Defaults to `false`.
        MAP_WRITE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `bool`. Defaults to `false`.
        MAP_READ: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `bool`. Defaults to `false`.
        MAP_EXECUTE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `bool`. Defaults to `false`.
        EXTEND_SIZE: bool,

        /// not included in `ALL_ACCESS`
        MAP_EXECUTE_EXPLICIT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Section` with type `u10`. Defaults to `0`.
        Reserved6: u10,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Section.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Section`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Session` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Session = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Session` with type `bool`. Defaults to `false`.
        QUERY_ACCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Session` with type `bool`. Defaults to `false`.
        MODIFY_ACCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Session` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Session.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Session`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Process` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Process = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        TERMINATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        CREATE_THREAD: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        SET_SESSIONID: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        VM_OPERATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        VM_READ: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        VM_WRITE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        DUP_HANDLE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        CREATE_PROCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        SET_QUOTA: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        SUSPEND_RESUME: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        QUERY_LIMITED_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `bool`. Defaults to `false`.
        SET_LIMITED_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Process` with type `u2`. Defaults to `0`.
        Reserved14: u2,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Process.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Process`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Thread` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Thread = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        TERMINATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        SUSPEND_RESUME: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        ALERT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        GET_CONTEXT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        SET_CONTEXT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        SET_THREAD_TOKEN: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        IMPERSONATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        DIRECT_IMPERSONATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        SET_LIMITED_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        QUERY_LIMITED_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `bool`. Defaults to `false`.
        RESUME: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Thread` with type `u3`. Defaults to `0`.
        Reserved13: u3,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Thread.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Thread`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.MemoryPartition` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const MemoryPartition = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.MemoryPartition` with type `bool`. Defaults to `false`.
        QUERY_ACCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.MemoryPartition` with type `bool`. Defaults to `false`.
        MODIFY_ACCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.MemoryPartition` with type `u14`. Defaults to `0`.
        Required2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.MemoryPartition.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.MemoryPartition`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.TransactionManager` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const TransactionManager = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `bool`. Defaults to `false`.
        RECOVER: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `bool`. Defaults to `false`.
        RENAME: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `bool`. Defaults to `false`.
        CREATE_RM: bool,

        /// The following right is intended for DTC's use only; it will be deprecated, and no one else should take a dependency on it.
        BIND_TRANSACTION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.TransactionManager` with type `u10`. Defaults to `0`.
        Reserved6: u10,

        /// Use `std.os.windows.ACCESS_MASK.Specific.TransactionManager.GENERIC_READ` from `std.os.windows.ACCESS_MASK.Specific.TransactionManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.TransactionManager.GENERIC_WRITE` from `std.os.windows.ACCESS_MASK.Specific.TransactionManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.TransactionManager.GENERIC_EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.TransactionManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_EXECUTE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.TransactionManager.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.TransactionManager`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Transaction` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Transaction = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        ENLIST: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        COMMIT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        ROLLBACK: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        PROPAGATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `bool`. Defaults to `false`.
        RIGHT_RESERVED1: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Transaction` with type `u9`. Defaults to `0`.
        Reserved7: u9,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Transaction.GENERIC_READ` from `std.os.windows.ACCESS_MASK.Specific.Transaction`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Transaction.GENERIC_WRITE` from `std.os.windows.ACCESS_MASK.Specific.Transaction`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Transaction.GENERIC_EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.Transaction`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_EXECUTE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Transaction.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Transaction`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Transaction.RESOURCE_MANAGER_RIGHTS` from `std.os.windows.ACCESS_MASK.Specific.Transaction`. See `windows.zig` for the target-specific definition.
        pub const RESOURCE_MANAGER_RIGHTS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.ResourceManager` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const ResourceManager = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        RECOVER: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        ENLIST: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        GET_NOTIFICATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        REGISTER_PROTOCOL: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `bool`. Defaults to `false`.
        COMPLETE_PROPAGATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.ResourceManager` with type `u9`. Defaults to `0`.
        Reserved7: u9,

        /// Use `std.os.windows.ACCESS_MASK.Specific.ResourceManager.GENERIC_READ` from `std.os.windows.ACCESS_MASK.Specific.ResourceManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.ResourceManager.GENERIC_WRITE` from `std.os.windows.ACCESS_MASK.Specific.ResourceManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.ResourceManager.GENERIC_EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.ResourceManager`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_EXECUTE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.ResourceManager.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.ResourceManager`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Enlistment` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Enlistment = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `bool`. Defaults to `false`.
        QUERY_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `bool`. Defaults to `false`.
        SET_INFORMATION: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `bool`. Defaults to `false`.
        RECOVER: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `bool`. Defaults to `false`.
        SUBORDINATE_RIGHTS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `bool`. Defaults to `false`.
        SUPERIOR_RIGHTS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Enlistment` with type `u11`. Defaults to `0`.
        Reserved5: u11,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Enlistment.GENERIC_READ` from `std.os.windows.ACCESS_MASK.Specific.Enlistment`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Enlistment.GENERIC_WRITE` from `std.os.windows.ACCESS_MASK.Specific.Enlistment`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Enlistment.GENERIC_EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.Enlistment`. See `windows.zig` for the target-specific definition.
        pub const GENERIC_EXECUTE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Enlistment.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Enlistment`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Event` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Event = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Event` with type `bool`. Defaults to `false`.
        QUERY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Event` with type `bool`. Defaults to `false`.
        MODIFY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Event` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Event.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Event`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Semaphore` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Semaphore = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Semaphore` with type `bool`. Defaults to `false`.
        QUERY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Semaphore` with type `bool`. Defaults to `false`.
        MODIFY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Semaphore` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Semaphore.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Semaphore`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Token` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Token = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        ASSIGN_PRIMARY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        DUPLICATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        IMPERSONATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        QUERY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        QUERY_SOURCE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        ADJUST_PRIVILEGES: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        ADJUST_GROUPS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        ADJUST_DEFAULT: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `bool`. Defaults to `false`.
        ADJUST_SESSIONID: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Token` with type `u7`. Defaults to `0`.
        Reserved9: u7,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.ALL_ACCESS_P` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS_P: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.READ` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const READ: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.WRITE` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const WRITE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.EXECUTE` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const EXECUTE: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.TRUST_CONSTRAINT_MASK` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const TRUST_CONSTRAINT_MASK: ACCESS_MASK = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Specific.Token.TRUST_ALLOWED_MASK` from `std.os.windows.ACCESS_MASK.Specific.Token`. See `windows.zig` for the target-specific definition.
        pub const TRUST_ALLOWED_MASK: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.JobObject` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const JobObject = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        ASSIGN_PROCESS: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        SET_ATTRIBUTES: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        QUERY: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        TERMINATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        SET_SECURITY_ATTRIBUTES: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `bool`. Defaults to `false`.
        IMPERSONATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.JobObject` with type `u10`. Defaults to `0`.
        Reserved6: u10,

        /// Use `std.os.windows.ACCESS_MASK.Specific.JobObject.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.JobObject`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Mutant` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Mutant = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Mutant` with type `bool`. Defaults to `false`.
        QUERY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Mutant` with type `u15`. Defaults to `0`.
        Reserved1: u15,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Mutant.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Mutant`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.Timer` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const Timer = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Timer` with type `bool`. Defaults to `false`.
        QUERY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Timer` with type `bool`. Defaults to `false`.
        MODIFY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.Timer` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.Timer.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.Timer`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// The `std.os.windows.ACCESS_MASK.Specific.IoCompletion` struct in `std.os.windows.ACCESS_MASK.Specific`.
      pub const IoCompletion = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Specific.IoCompletion` with type `u1`. Defaults to `0`.
        Reserved0: u1,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.IoCompletion` with type `bool`. Defaults to `false`.
        MODIFY_STATE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Specific.IoCompletion` with type `u14`. Defaults to `0`.
        Reserved2: u14,

        /// Use `std.os.windows.ACCESS_MASK.Specific.IoCompletion.ALL_ACCESS` from `std.os.windows.ACCESS_MASK.Specific.IoCompletion`. See `windows.zig` for the target-specific definition.
        pub const ALL_ACCESS: ACCESS_MASK = undefined;
      };

      /// Use `std.os.windows.ACCESS_MASK.Specific.RIGHTS_ALL` from `std.os.windows.ACCESS_MASK.Specific`. Defined as `.{ .bits = maxInt(@FieldType(Specific, "bits")) }`.
      pub const RIGHTS_ALL: Specific = .{ .bits = maxInt(@FieldType(Specific, "bits")) };
    };

    /// The `std.os.windows.ACCESS_MASK.Standard` struct in `std.os.windows.ACCESS_MASK`.
    pub const Standard = struct {

      /// Field of `std.os.windows.ACCESS_MASK.Standard` with type `Rights`. Defaults to `.{}`.
      RIGHTS: Rights,

      /// Field of `std.os.windows.ACCESS_MASK.Standard` with type `bool`. Defaults to `false`.
      SYNCHRONIZE: bool,

      /// Use `std.os.windows.ACCESS_MASK.Standard.RIGHTS_ALL` from `std.os.windows.ACCESS_MASK.Standard`. See `windows.zig` for the target-specific definition.
      pub const RIGHTS_ALL: Standard = undefined;

      /// The `std.os.windows.ACCESS_MASK.Standard.Rights` struct in `std.os.windows.ACCESS_MASK.Standard`.
      pub const Rights = struct {

        /// Field of `std.os.windows.ACCESS_MASK.Standard.Rights` with type `bool`. Defaults to `false`.
        DELETE: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Standard.Rights` with type `bool`. Defaults to `false`.
        READ_CONTROL: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Standard.Rights` with type `bool`. Defaults to `false`.
        WRITE_DAC: bool,

        /// Field of `std.os.windows.ACCESS_MASK.Standard.Rights` with type `bool`. Defaults to `false`.
        WRITE_OWNER: bool,

        /// Use `std.os.windows.ACCESS_MASK.Standard.Rights.REQUIRED` from `std.os.windows.ACCESS_MASK.Standard.Rights`. See `windows.zig` for the target-specific definition.
        pub const REQUIRED: Rights = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Standard.Rights.READ` from `std.os.windows.ACCESS_MASK.Standard.Rights`. See `windows.zig` for the target-specific definition.
        pub const READ: Rights = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Standard.Rights.WRITE` from `std.os.windows.ACCESS_MASK.Standard.Rights`. See `windows.zig` for the target-specific definition.
        pub const WRITE: Rights = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Standard.Rights.EXECUTE` from `std.os.windows.ACCESS_MASK.Standard.Rights`. See `windows.zig` for the target-specific definition.
        pub const EXECUTE: Rights = undefined;

        /// Use `std.os.windows.ACCESS_MASK.Standard.Rights.ALL` from `std.os.windows.ACCESS_MASK.Standard.Rights`. Defined as `REQUIRED`.
        pub const ALL = REQUIRED;
      };
    };

    /// The `std.os.windows.ACCESS_MASK.Generic` struct in `std.os.windows.ACCESS_MASK`.
    pub const Generic = struct {

      /// Field of `std.os.windows.ACCESS_MASK.Generic` with type `bool`. Defaults to `false`.
      ALL: bool,

      /// Field of `std.os.windows.ACCESS_MASK.Generic` with type `bool`. Defaults to `false`.
      EXECUTE: bool,

      /// Field of `std.os.windows.ACCESS_MASK.Generic` with type `bool`. Defaults to `false`.
      WRITE: bool,

      /// Field of `std.os.windows.ACCESS_MASK.Generic` with type `bool`. Defaults to `false`.
      READ: bool,
    };
  };

  /// The `std.os.windows.DEVICE_TYPE` struct in `std.os.windows`.
  pub const DEVICE_TYPE = struct {

    /// Field of `std.os.windows.DEVICE_TYPE` with type `CTL_CODE.FILE_DEVICE`.
    FileDevice: CTL_CODE.FILE_DEVICE,

    /// Field of `std.os.windows.DEVICE_TYPE` with type `u16`. Defaults to `0`.
    Reserved16: u16,
  };

  /// The `std.os.windows.FS_INFORMATION_CLASS` enum in `std.os.windows`.
  pub const FS_INFORMATION_CLASS = enum {

    /// Use `.Volume` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Volume,

    /// Use `.Label` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Label,

    /// Use `.Size` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Size,

    /// Use `.Device` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Device,

    /// Use `.Attribute` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Attribute,

    /// Use `.Control` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Control,

    /// Use `.FullSize` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    FullSize,

    /// Use `.ObjectId` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    ObjectId,

    /// Use `.DriverPath` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    DriverPath,

    /// Use `.VolumeFlags` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    VolumeFlags,

    /// Use `.SectorSize` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    SectorSize,

    /// Use `.DataCopy` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    DataCopy,

    /// Use `.MetadataSize` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    MetadataSize,

    /// Use `.FullSizeEx` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    FullSizeEx,

    /// Use `.Guid` when a `std.os.windows.FS_INFORMATION_CLASS` value is expected.
    Guid,

    /// Use `std.os.windows.FS_INFORMATION_CLASS.Maximum` from `std.os.windows.FS_INFORMATION_CLASS`. Defined as `1 + @typeInfo(@This()).@"enum".field_names.len`.
    pub const Maximum: @typeInfo(@This()).@"enum".tag_type = 1 + @typeInfo(@This()).@"enum".field_names.len;
  };

  /// The `std.os.windows.SECTION_INHERIT` enum in `std.os.windows`.
  pub const SECTION_INHERIT = enum {

    /// Use `.Share` when a `std.os.windows.SECTION_INHERIT` value is expected.
    Share,

    /// Use `.Unmap` when a `std.os.windows.SECTION_INHERIT` value is expected.
    Unmap,
  };

  /// The `std.os.windows.PAGE` struct in `std.os.windows`.
  pub const PAGE = struct {

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    NOACCESS: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    READONLY: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    READWRITE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    WRITECOPY: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    EXECUTE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    EXECUTE_READ: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    EXECUTE_READWRITE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    EXECUTE_WRITECOPY: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GUARD: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    NOCACHE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    WRITECOMBINE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_NOACCESS: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_READONLY: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_READWRITE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_EXECUTE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_EXECUTE_READ: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_EXECUTE_READWRITE: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_COHERENT: bool,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    GRAPHICS_NOCACHE: bool,

    /// Field of `std.os.windows.PAGE` with type `u12`. Defaults to `0`.
    Reserved19: u12,

    /// Field of `std.os.windows.PAGE` with type `bool`. Defaults to `false`.
    REVERT_TO_FILE_MAP: bool,

    /// Call `std.os.windows.PAGE.fromProtection(protection: std.process.MemoryProtection)`. The result type is `?PAGE`.
    pub fn fromProtection(protection: std.process.MemoryProtection) ?PAGE { unreachable; }
  };

  /// The `std.os.windows.MEM` struct in `std.os.windows`.
  pub const MEM = struct {

    /// The `std.os.windows.MEM.ALLOCATE` struct in `std.os.windows.MEM`.
    pub const ALLOCATE = struct {

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `u12`. Defaults to `0`.
      Reserved0: u12,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      COMMIT: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      RESERVE: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      REPLACE_PLACEHOLDER: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `u3`. Defaults to `0`.
      Reserved15: u3,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      RESERVE_PLACEHOLDER: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      RESET: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      TOP_DOWN: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      WRITE_WATCH: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      PHYSICAL: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `u1`. Defaults to `0`.
      Reserved23: u1,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      RESET_UNDO: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `u4`. Defaults to `0`.
      Reserved25: u4,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `bool`. Defaults to `false`.
      LARGE_PAGES: bool,

      /// Field of `std.os.windows.MEM.ALLOCATE` with type `u1`. Defaults to `0`.
      Reserved30: u1,
    };

    /// The `std.os.windows.MEM.FREE` struct in `std.os.windows.MEM`.
    pub const FREE = struct {

      /// Field of `std.os.windows.MEM.FREE` with type `bool`. Defaults to `false`.
      COALESCE_PLACEHOLDERS: bool,

      /// Field of `std.os.windows.MEM.FREE` with type `bool`. Defaults to `false`.
      PRESERVE_PLACEHOLDER: bool,

      /// Field of `std.os.windows.MEM.FREE` with type `u12`. Defaults to `0`.
      Reserved2: u12,

      /// Field of `std.os.windows.MEM.FREE` with type `bool`. Defaults to `false`.
      DECOMMIT: bool,

      /// Field of `std.os.windows.MEM.FREE` with type `bool`. Defaults to `false`.
      RELEASE: bool,

      /// Field of `std.os.windows.MEM.FREE` with type `bool`. Defaults to `false`.
      FREE: bool,

      /// Field of `std.os.windows.MEM.FREE` with type `u15`. Defaults to `0`.
      Reserved17: u15,
    };

    /// The `std.os.windows.MEM.MAP` struct in `std.os.windows.MEM`.
    pub const MAP = struct {

      /// Field of `std.os.windows.MEM.MAP` with type `u13`. Defaults to `0`.
      Reserved0: u13,

      /// Field of `std.os.windows.MEM.MAP` with type `bool`. Defaults to `false`.
      RESERVE: bool,

      /// Field of `std.os.windows.MEM.MAP` with type `bool`. Defaults to `false`.
      REPLACE_PLACEHOLDER: bool,

      /// Field of `std.os.windows.MEM.MAP` with type `u14`. Defaults to `0`.
      Reserved15: u14,

      /// Field of `std.os.windows.MEM.MAP` with type `bool`. Defaults to `false`.
      LARGE_PAGES: bool,

      /// Field of `std.os.windows.MEM.MAP` with type `u2`. Defaults to `0`.
      Reserved30: u2,
    };

    /// The `std.os.windows.MEM.UNMAP` struct in `std.os.windows.MEM`.
    pub const UNMAP = struct {

      /// Field of `std.os.windows.MEM.UNMAP` with type `bool`. Defaults to `false`.
      WITH_TRANSIENT_BOOST: bool,

      /// Field of `std.os.windows.MEM.UNMAP` with type `bool`. Defaults to `false`.
      PRESERVE_PLACEHOLDER: bool,

      /// Field of `std.os.windows.MEM.UNMAP` with type `u30`. Defaults to `0`.
      Reserved2: u30,
    };

    /// The `std.os.windows.MEM.EXTENDED_PARAMETER` struct in `std.os.windows.MEM`.
    pub const EXTENDED_PARAMETER = struct {

      /// The `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` enum in `std.os.windows.MEM.EXTENDED_PARAMETER`.
      pub const TYPE = enum {

        /// Use `.InvalidType` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        InvalidType,

        /// Use `.AddressRequirements` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        AddressRequirements,

        /// Use `.NumaNode` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        NumaNode,

        /// Use `.PartitionHandle` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        PartitionHandle,

        /// Use `.UserPhysicalHandle` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        UserPhysicalHandle,

        /// Use `.AttributeFlags` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        AttributeFlags,

        /// Use `.ImageMachine` when a `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE` value is expected.
        ImageMachine,

        /// Use `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE.Max` from `std.os.windows.MEM.EXTENDED_PARAMETER.TYPE`. Defined as `@typeInfo(@This()).@"enum".field_names.len`.
        pub const Max: @typeInfo(@This()).@"enum".tag_type = @typeInfo(@This()).@"enum".field_names.len;
      };
    };
  };

  /// The `std.os.windows.SEC` struct in `std.os.windows`.
  pub const SEC = struct {

    /// Field of `std.os.windows.SEC` with type `u17`. Defaults to `0`.
    Reserved0: u17,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    HUGE_PAGES: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    PARTITION_OWNER_HANDLE: bool,

    /// Field of `std.os.windows.SEC` with type `u3`. Defaults to `0`.
    Reserved19: u3,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    FILE: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    IMAGE: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    PROTECTED_IMAGE: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    RESERVE: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    COMMIT: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    NOCACHE: bool,

    /// Field of `std.os.windows.SEC` with type `u1`. Defaults to `0`.
    Reserved29: u1,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    WRITECOMBINE: bool,

    /// Field of `std.os.windows.SEC` with type `bool`. Defaults to `false`.
    LARGE_PAGES: bool,

    /// Use `std.os.windows.SEC.IMAGE_NO_EXECUTE` from `std.os.windows.SEC`. See `windows.zig` for the target-specific definition.
    pub const IMAGE_NO_EXECUTE: SEC = undefined;
  };

  /// Use `std.os.windows.ERESOURCE` from `std.os.windows`. Defined as `opaque {}`.
  pub const ERESOURCE = opaque {};

  /// The `std.os.windows.VIRTUAL_MEMORY` struct in `std.os.windows`.
  pub const VIRTUAL_MEMORY = struct {

    /// The `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` enum in `std.os.windows.VIRTUAL_MEMORY`.
    pub const INFORMATION_CLASS = enum {

      /// Use `.Prefetch` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      Prefetch,

      /// Use `.PagePriority` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      PagePriority,

      /// Use `.CfgCallTarget` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      CfgCallTarget,

      /// Use `.PageDirtyState` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      PageDirtyState,

      /// Use `.ImageHotPatch` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      ImageHotPatch,

      /// Use `.PhysicalContiguity` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      PhysicalContiguity,

      /// Use `.VirtualMachinePrepopulate` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      VirtualMachinePrepopulate,

      /// Use `.RemoveFromWorkingSet` when a `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS` value is expected.
      RemoveFromWorkingSet,

      /// Use `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS.Max` from `std.os.windows.VIRTUAL_MEMORY.INFORMATION_CLASS`. Defined as `@typeInfo(@This()).@"enum".field_names.len`.
      pub const Max: @typeInfo(@This()).@"enum".tag_type = @typeInfo(@This()).@"enum".field_names.len;
    };

    /// The `std.os.windows.VIRTUAL_MEMORY.MEMORY_PREFETCH_INFORMATION` struct in `std.os.windows.VIRTUAL_MEMORY`.
    pub const MEMORY_PREFETCH_INFORMATION = struct {

      /// Field of `std.os.windows.VIRTUAL_MEMORY.MEMORY_PREFETCH_INFORMATION` with type `VM_PREFETCH`.
      Flags: VM_PREFETCH,

      /// The `std.os.windows.VIRTUAL_MEMORY.MEMORY_PREFETCH_INFORMATION.VM_PREFETCH` struct in `std.os.windows.VIRTUAL_MEMORY.MEMORY_PREFETCH_INFORMATION`.
      pub const VM_PREFETCH = struct {

        /// Introduced in Windows 11 24H4.
        /// Attempt to populate specified single or multiple address ranges
        /// into the process working set (bring pages into physical memory).
        TO_WORKING_SET: bool,

        /// Field of `std.os.windows.VIRTUAL_MEMORY.MEMORY_PREFETCH_INFORMATION.VM_PREFETCH` with type `u31`. Defaults to `0`.
        Reserved1: u31,
      };
    };
  };

  /// The `std.os.windows.MEMORY_RANGE_ENTRY` struct in `std.os.windows`.
  pub const MEMORY_RANGE_ENTRY = struct {

    /// Field of `std.os.windows.MEMORY_RANGE_ENTRY` with type `PVOID`.
    VirtualAddress: PVOID,

    /// Field of `std.os.windows.MEMORY_RANGE_ENTRY` with type `SIZE_T`.
    NumberOfBytes: SIZE_T,
  };

  /// The `std.os.windows.EVENT_TYPE` enum in `std.os.windows`.
  pub const EVENT_TYPE = enum {

    /// Use `.Notification` when a `std.os.windows.EVENT_TYPE` value is expected.
    Notification,

    /// Use `.Synchronization` when a `std.os.windows.EVENT_TYPE` value is expected.
    Synchronization,
  };

  /// The `std.os.windows.TIMER_TYPE` enum in `std.os.windows`.
  pub const TIMER_TYPE = enum {

    /// Use `.Notification` when a `std.os.windows.TIMER_TYPE` value is expected.
    Notification,

    /// Use `.Synchronization` when a `std.os.windows.TIMER_TYPE` value is expected.
    Synchronization,
  };

  /// The `std.os.windows.WAIT_TYPE` enum in `std.os.windows`.
  pub const WAIT_TYPE = enum {

    /// Use `.All` when a `std.os.windows.WAIT_TYPE` value is expected.
    All,

    /// Use `.Any` when a `std.os.windows.WAIT_TYPE` value is expected.
    Any,
  };

  /// Use `std.os.windows.LOGICAL` from `std.os.windows`. Defined as `ULONG`.
  pub const LOGICAL = ULONG;

  /// Use `std.os.windows.NTSTATUS` from `std.os.windows`. Defined as `@import("windows/ntstatus.zig").NTSTATUS`.
  pub const NTSTATUS = @import("windows/ntstatus.zig").NTSTATUS;

  /// Call `std.os.windows.GetProcessHeap()`. The result type is `?*HEAP`.
  pub fn GetProcessHeap() ?*HEAP { unreachable; }

  /// Call `std.os.windows.GetCurrentProcess()`. The result type is `HANDLE`.
  pub fn GetCurrentProcess() HANDLE { unreachable; }

  /// Call `std.os.windows.GetCurrentProcessId()`. The result type is `DWORD`.
  pub fn GetCurrentProcessId() DWORD { unreachable; }

  /// Call `std.os.windows.GetCurrentThread()`. The result type is `HANDLE`.
  pub fn GetCurrentThread() HANDLE { unreachable; }

  /// Call `std.os.windows.GetCurrentThreadId()`. The result type is `DWORD`.
  pub fn GetCurrentThreadId() DWORD { unreachable; }

  /// Call `std.os.windows.GetLastError()`. The result type is `Win32Error`.
  pub fn GetLastError() Win32Error { unreachable; }

  /// Call `std.os.windows.CloseHandle(hObject: HANDLE)`. The result type is `void`.
  pub fn CloseHandle(hObject: HANDLE) void { unreachable; }

  /// Use `std.os.windows.CreateProcessError` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const CreateProcessError = undefined;

  /// The `std.os.windows.CreateProcessFlags` struct in `std.os.windows`.
  pub const CreateProcessFlags = struct {

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    debug_process: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    debug_only_this_process: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_suspended: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    detached_process: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_new_console: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    normal_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    idle_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    high_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    realtime_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_new_process_group: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_unicode_environment: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_separate_wow_vdm: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_shared_wow_vdm: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_forcedos: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    below_normal_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    above_normal_priority_class: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    inherit_parent_affinity: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    inherit_caller_priority: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_protected_process: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    extended_startupinfo_present: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    process_mode_background_begin: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    process_mode_background_end: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_secure_process: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    _reserved: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_breakaway_from_job: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_preserve_code_authz_level: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_default_error_mode: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_no_window: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    profile_user: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    profile_kernel: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    profile_server: bool,

    /// Field of `std.os.windows.CreateProcessFlags` with type `bool`. Defaults to `false`.
    create_ignore_system_default: bool,
  };

  /// Call `std.os.windows.teb()`. The result type is `*TEB`.
  pub fn teb() *TEB { unreachable; }

  /// Call `std.os.windows.peb()`. The result type is `*PEB`.
  pub fn peb() *PEB { unreachable; }

  /// A file time is a 64-bit value that represents the number of 100-nanosecond
  /// intervals that have elapsed since 12:00 A.M. January 1, 1601 Coordinated
  /// Universal Time (UTC).
  /// This function returns the number of nanoseconds since the canonical epoch,
  /// which is the POSIX one (Jan 01, 1970 AD).
  pub fn fromSysTime(hns: i64) Io.Timestamp { unreachable; }

  /// Call `std.os.windows.toSysTime(ns: Io.Timestamp)`. The result type is `i64`.
  pub fn toSysTime(ns: Io.Timestamp) i64 { unreachable; }

  /// Use RtlUpcaseUnicodeChar on Windows when not in comptime to avoid including a
  /// redundant copy of the uppercase data.
  pub fn toUpperWtf16(c: u16) u16 { unreachable; }

  /// Compares two WTF16 strings using the equivalent functionality of
  /// `RtlEqualUnicodeString` (with case insensitive comparison enabled).
  /// This function can be called on any target.
  pub fn eqlIgnoreCaseWtf16(a: []const u16, b: []const u16) bool { unreachable; }

  /// Compares two WTF-8 strings using the equivalent functionality of
  /// `RtlEqualUnicodeString` (with case insensitive comparison enabled).
  /// This function can be called on any target.
  /// Assumes `a` and `b` are valid WTF-8.
  pub fn eqlIgnoreCaseWtf8(a: []const u8, b: []const u8) bool { unreachable; }

  /// The error type for `removeDotDirsSanitized`
  pub const RemoveDotDirsError = error{TooManyParentDirs};

  /// Removes '.' and '..' path components from a "sanitized relative path".
  /// A "sanitized path" is one where:
  ///    1) all forward slashes have been replaced with back slashes
  ///    2) all repeating back slashes have been collapsed
  ///    3) the path is a relative one (does not start with a back slash)
  pub fn removeDotDirsSanitized(comptime T: type, path: []T) RemoveDotDirsError!usize { unreachable; }

  /// Normalizes a Windows path with the following steps:
  ///     1) convert all forward slashes to back slashes
  ///     2) collapse duplicate back slashes
  ///     3) remove '.' and '..' directory parts
  /// Returns the length of the new path.
  pub fn normalizePath(comptime T: type, path: []T) RemoveDotDirsError!usize { unreachable; }

  /// Returns true if the path starts with `\??\`, which is indicative of an NT path
  /// but is not enough to fully distinguish between NT paths and Win32 paths, as
  /// `\??\` is not actually a distinct prefix but rather the path to a special virtual
  /// folder in the Object Manager.
  ///
  /// For example, `\Device\HarddiskVolume2` and `\DosDevices\C:` are also NT paths but
  /// cannot be distinguished as such by their prefix.
  ///
  /// So, inferring whether a path is an NT path or a Win32 path is usually a mistake;
  /// that information should instead be known ahead-of-time.
  ///
  /// If `T` is `u16`, then `path` should be encoded as WTF-16LE.
  pub fn hasCommonNtPrefix(comptime T: type, path: []const T) bool { unreachable; }

  /// Similar to `RtlNtPathNameToDosPathName` but does not do any heap allocation.
  /// The possible transformations are:
  ///   \??\C:\Some\Path -> C:\Some\Path
  ///   \??\UNC\server\share\foo -> \\server\share\foo
  /// If the path does not have the NT namespace prefix, then `error.NotNtPath` is returned.
  ///
  /// Functionality is based on the ReactOS test cases found here:
  /// https://github.com/reactos/reactos/blob/master/modules/rostests/apitests/ntdll/RtlNtPathNameToDosPathName.c
  ///
  /// `path` should be encoded as WTF-16LE.
  ///
  /// Supports in-place modification (`path` and `out` may refer to the same slice).
  pub fn ntToWin32Namespace(path: []const u16, out: []u16) error{ NameTooLong, NotNtPath }![]u16 { unreachable; }

  /// Call this when you made a windows DLL call or something that does SetLastError
  /// and you get an unexpected error.
  pub fn unexpectedError(err: Win32Error) UnexpectedError { unreachable; }

  /// Call this when you made a windows NtDll call
  /// and you get an unexpected status.
  pub fn unexpectedStatus(status: NTSTATUS) UnexpectedError { unreachable; }

  /// Call `std.os.windows.statusBug(status: NTSTATUS)`. The result type is `UnexpectedError`.
  pub fn statusBug(status: NTSTATUS) UnexpectedError { unreachable; }

  /// Call `std.os.windows.errorBug(err: Win32Error)`. The result type is `UnexpectedError`.
  pub fn errorBug(err: Win32Error) UnexpectedError { unreachable; }

  /// Use `std.os.windows.Win32Error` from `std.os.windows`. Defined as `@import("windows/win32error.zig").Win32Error`.
  pub const Win32Error = @import("windows/win32error.zig").Win32Error;

  /// Use `std.os.windows.BOOL` from `std.os.windows`. Defined as `Bool(c_int)`.
  pub const BOOL = Bool(c_int);

  /// Use `std.os.windows.BOOLEAN` from `std.os.windows`. Defined as `Bool(BYTE)`.
  pub const BOOLEAN = Bool(BYTE);

  /// Use `std.os.windows.BYTE` from `std.os.windows`. Defined as `u8`.
  pub const BYTE = u8;

  /// Use `std.os.windows.CHAR` from `std.os.windows`. Defined as `u8`.
  pub const CHAR = u8;

  /// Use `std.os.windows.UCHAR` from `std.os.windows`. Defined as `u8`.
  pub const UCHAR = u8;

  /// Use `std.os.windows.FLOAT` from `std.os.windows`. Defined as `f32`.
  pub const FLOAT = f32;

  /// Use `std.os.windows.HANDLE` from `std.os.windows`. Defined as `*anyopaque`.
  pub const HANDLE = *anyopaque;

  /// Use `std.os.windows.HCRYPTPROV` from `std.os.windows`. Defined as `ULONG_PTR`.
  pub const HCRYPTPROV = ULONG_PTR;

  /// Use `std.os.windows.ATOM` from `std.os.windows`. Defined as `u16`.
  pub const ATOM = u16;

  /// Use `std.os.windows.HBRUSH` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HBRUSH = *opaque {};

  /// Use `std.os.windows.HCURSOR` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HCURSOR = *opaque {};

  /// Use `std.os.windows.HICON` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HICON = *opaque {};

  /// Use `std.os.windows.HINSTANCE` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HINSTANCE = *opaque {};

  /// Use `std.os.windows.HMENU` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HMENU = *opaque {};

  /// Use `std.os.windows.HMODULE` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HMODULE = *opaque {};

  /// Use `std.os.windows.HWND` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HWND = *opaque {};

  /// Use `std.os.windows.HDC` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HDC = *opaque {};

  /// Use `std.os.windows.HGLRC` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HGLRC = *opaque {};

  /// Use `std.os.windows.FARPROC` from `std.os.windows`. Defined as `*opaque {}`.
  pub const FARPROC = *opaque {};

  /// Use `std.os.windows.PROC` from `std.os.windows`. Defined as `*opaque {}`.
  pub const PROC = *opaque {};

  /// Use `std.os.windows.INT` from `std.os.windows`. Defined as `c_int`.
  pub const INT = c_int;

  /// Use `std.os.windows.LPCSTR` from `std.os.windows`. Defined as `[*:0]const CHAR`.
  pub const LPCSTR = [*:0]const CHAR;

  /// Use `std.os.windows.LPCVOID` from `std.os.windows`. Defined as `*const anyopaque`.
  pub const LPCVOID = *const anyopaque;

  /// Use `std.os.windows.LPSTR` from `std.os.windows`. Defined as `[*:0]CHAR`.
  pub const LPSTR = [*:0]CHAR;

  /// Use `std.os.windows.LPVOID` from `std.os.windows`. Defined as `*anyopaque`.
  pub const LPVOID = *anyopaque;

  /// Use `std.os.windows.LPWSTR` from `std.os.windows`. Defined as `[*:0]WCHAR`.
  pub const LPWSTR = [*:0]WCHAR;

  /// Use `std.os.windows.LPCWSTR` from `std.os.windows`. Defined as `[*:0]const WCHAR`.
  pub const LPCWSTR = [*:0]const WCHAR;

  /// Use `std.os.windows.PVOID` from `std.os.windows`. Defined as `*anyopaque`.
  pub const PVOID = *anyopaque;

  /// Use `std.os.windows.PWSTR` from `std.os.windows`. Defined as `[*:0]WCHAR`.
  pub const PWSTR = [*:0]WCHAR;

  /// Use `std.os.windows.PCWSTR` from `std.os.windows`. Defined as `[*:0]const WCHAR`.
  pub const PCWSTR = [*:0]const WCHAR;

  /// Allocated by SysAllocString, freed by SysFreeString
  pub const BSTR = [*:0]WCHAR;

  /// Use `std.os.windows.SIZE_T` from `std.os.windows`. Defined as `usize`.
  pub const SIZE_T = usize;

  /// Use `std.os.windows.UINT` from `std.os.windows`. Defined as `c_uint`.
  pub const UINT = c_uint;

  /// Use `std.os.windows.ULONG_PTR` from `std.os.windows`. Defined as `usize`.
  pub const ULONG_PTR = usize;

  /// Use `std.os.windows.LONG_PTR` from `std.os.windows`. Defined as `isize`.
  pub const LONG_PTR = isize;

  /// Use `std.os.windows.DWORD_PTR` from `std.os.windows`. Defined as `ULONG_PTR`.
  pub const DWORD_PTR = ULONG_PTR;

  /// Use `std.os.windows.WCHAR` from `std.os.windows`. Defined as `u16`.
  pub const WCHAR = u16;

  /// Use `std.os.windows.WORD` from `std.os.windows`. Defined as `u16`.
  pub const WORD = u16;

  /// Use `std.os.windows.DWORD` from `std.os.windows`. Defined as `u32`.
  pub const DWORD = u32;

  /// Use `std.os.windows.DWORD64` from `std.os.windows`. Defined as `u64`.
  pub const DWORD64 = u64;

  /// Use `std.os.windows.LARGE_INTEGER` from `std.os.windows`. Defined as `i64`.
  pub const LARGE_INTEGER = i64;

  /// Use `std.os.windows.ULARGE_INTEGER` from `std.os.windows`. Defined as `u64`.
  pub const ULARGE_INTEGER = u64;

  /// Use `std.os.windows.USHORT` from `std.os.windows`. Defined as `u16`.
  pub const USHORT = u16;

  /// Use `std.os.windows.SHORT` from `std.os.windows`. Defined as `i16`.
  pub const SHORT = i16;

  /// Use `std.os.windows.ULONG` from `std.os.windows`. Defined as `u32`.
  pub const ULONG = u32;

  /// Use `std.os.windows.LONG` from `std.os.windows`. Defined as `i32`.
  pub const LONG = i32;

  /// Use `std.os.windows.ULONG64` from `std.os.windows`. Defined as `u64`.
  pub const ULONG64 = u64;

  /// Use `std.os.windows.ULONGLONG` from `std.os.windows`. Defined as `u64`.
  pub const ULONGLONG = u64;

  /// Use `std.os.windows.LONGLONG` from `std.os.windows`. Defined as `i64`.
  pub const LONGLONG = i64;

  /// Use `std.os.windows.LANGID` from `std.os.windows`. Defined as `c_ushort`.
  pub const LANGID = c_ushort;

  /// Use `std.os.windows.COLORREF` from `std.os.windows`. Defined as `DWORD`.
  pub const COLORREF = DWORD;

  /// Use `std.os.windows.LPARAM` from `std.os.windows`. Defined as `LONG_PTR`.
  pub const LPARAM = LONG_PTR;

  /// Use `std.os.windows.va_list` from `std.os.windows`. Defined as `*opaque {}`.
  pub const va_list = *opaque {};

  /// Use `std.os.windows.TCHAR` from `std.os.windows`. Defined as `@compileError("Deprecated: choose between `CHAR` or `WCHAR` directly instead.")`.
  pub const TCHAR = @compileError("Deprecated: choose between `CHAR` or `WCHAR` directly instead.");

  /// Use `std.os.windows.LPTSTR` from `std.os.windows`. Defined as `@compileError("Deprecated: choose between `LPSTR` or `LPWSTR` directly instead.")`.
  pub const LPTSTR = @compileError("Deprecated: choose between `LPSTR` or `LPWSTR` directly instead.");

  /// Use `std.os.windows.LPCTSTR` from `std.os.windows`. Defined as `@compileError("Deprecated: choose between `LPCSTR` or `LPCWSTR` directly instead.")`.
  pub const LPCTSTR = @compileError("Deprecated: choose between `LPCSTR` or `LPCWSTR` directly instead.");

  /// Use `std.os.windows.PTSTR` from `std.os.windows`. Defined as `@compileError("Deprecated: choose between `PSTR` or `PWSTR` directly instead.")`.
  pub const PTSTR = @compileError("Deprecated: choose between `PSTR` or `PWSTR` directly instead.");

  /// Use `std.os.windows.PCTSTR` from `std.os.windows`. Defined as `@compileError("Deprecated: choose between `PCSTR` or `PCWSTR` directly instead.")`.
  pub const PCTSTR = @compileError("Deprecated: choose between `PCSTR` or `PCWSTR` directly instead.");

  /// Use `std.os.windows.ANSI_STRING` from `std.os.windows`. Defined as `STRING(CHAR)`.
  pub const ANSI_STRING = STRING(CHAR);

  /// Use `std.os.windows.UNICODE_STRING` from `std.os.windows`. Defined as `STRING(WCHAR)`.
  pub const UNICODE_STRING = STRING(WCHAR);

  /// Use `std.os.windows.INVALID_HANDLE_VALUE` from `std.os.windows`. Defined as `@ptrFromInt(maxInt(usize))`.
  pub const INVALID_HANDLE_VALUE: HANDLE = @ptrFromInt(maxInt(usize));

  /// Use `std.os.windows.INVALID_FILE_ATTRIBUTES` from `std.os.windows`. Defined as `maxInt(DWORD)`.
  pub const INVALID_FILE_ATTRIBUTES: DWORD = maxInt(DWORD);

  /// The `std.os.windows.IO_STATUS_BLOCK` struct in `std.os.windows`.
  pub const IO_STATUS_BLOCK = struct {

    /// Field of `std.os.windows.IO_STATUS_BLOCK` with type `ULONG_PTR`.
    Information: ULONG_PTR,
  };

  /// Use `std.os.windows.MAX_PATH` from `std.os.windows`. Defined as `260`.
  pub const MAX_PATH = 260;

  /// The `std.os.windows.SECURITY_ATTRIBUTES` struct in `std.os.windows`.
  pub const SECURITY_ATTRIBUTES = struct {

    /// Field of `std.os.windows.SECURITY_ATTRIBUTES` with type `DWORD`.
    nLength: DWORD,

    /// Field of `std.os.windows.SECURITY_ATTRIBUTES` with type `?*anyopaque`.
    lpSecurityDescriptor: ?*anyopaque,

    /// Field of `std.os.windows.SECURITY_ATTRIBUTES` with type `BOOL`.
    bInheritHandle: BOOL,
  };

  /// The `std.os.windows.STARTUPINFOW` struct in `std.os.windows`.
  pub const STARTUPINFOW = struct {

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    cb: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?LPWSTR`.
    lpReserved: ?LPWSTR,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?LPWSTR`.
    lpDesktop: ?LPWSTR,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?LPWSTR`.
    lpTitle: ?LPWSTR,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwX: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwY: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwXSize: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwYSize: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwXCountChars: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwYCountChars: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwFillAttribute: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `DWORD`.
    dwFlags: DWORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `WORD`.
    wShowWindow: WORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `WORD`.
    cbReserved2: WORD,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?*BYTE`.
    lpReserved2: ?*BYTE,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?HANDLE`.
    hStdInput: ?HANDLE,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?HANDLE`.
    hStdOutput: ?HANDLE,

    /// Field of `std.os.windows.STARTUPINFOW` with type `?HANDLE`.
    hStdError: ?HANDLE,
  };

  /// Use `std.os.windows.STARTF_FORCEONFEEDBACK` from `std.os.windows`. Defined as `0x00000040`.
  pub const STARTF_FORCEONFEEDBACK = 0x00000040;

  /// Use `std.os.windows.STARTF_FORCEOFFFEEDBACK` from `std.os.windows`. Defined as `0x00000080`.
  pub const STARTF_FORCEOFFFEEDBACK = 0x00000080;

  /// Use `std.os.windows.STARTF_PREVENTPINNING` from `std.os.windows`. Defined as `0x00002000`.
  pub const STARTF_PREVENTPINNING = 0x00002000;

  /// Use `std.os.windows.STARTF_RUNFULLSCREEN` from `std.os.windows`. Defined as `0x00000020`.
  pub const STARTF_RUNFULLSCREEN = 0x00000020;

  /// Use `std.os.windows.STARTF_TITLEISAPPID` from `std.os.windows`. Defined as `0x00001000`.
  pub const STARTF_TITLEISAPPID = 0x00001000;

  /// Use `std.os.windows.STARTF_TITLEISLINKNAME` from `std.os.windows`. Defined as `0x00000800`.
  pub const STARTF_TITLEISLINKNAME = 0x00000800;

  /// Use `std.os.windows.STARTF_UNTRUSTEDSOURCE` from `std.os.windows`. Defined as `0x00008000`.
  pub const STARTF_UNTRUSTEDSOURCE = 0x00008000;

  /// Use `std.os.windows.STARTF_USECOUNTCHARS` from `std.os.windows`. Defined as `0x00000008`.
  pub const STARTF_USECOUNTCHARS = 0x00000008;

  /// Use `std.os.windows.STARTF_USEFILLATTRIBUTE` from `std.os.windows`. Defined as `0x00000010`.
  pub const STARTF_USEFILLATTRIBUTE = 0x00000010;

  /// Use `std.os.windows.STARTF_USEHOTKEY` from `std.os.windows`. Defined as `0x00000200`.
  pub const STARTF_USEHOTKEY = 0x00000200;

  /// Use `std.os.windows.STARTF_USEPOSITION` from `std.os.windows`. Defined as `0x00000004`.
  pub const STARTF_USEPOSITION = 0x00000004;

  /// Use `std.os.windows.STARTF_USESHOWWINDOW` from `std.os.windows`. Defined as `0x00000001`.
  pub const STARTF_USESHOWWINDOW = 0x00000001;

  /// Use `std.os.windows.STARTF_USESIZE` from `std.os.windows`. Defined as `0x00000002`.
  pub const STARTF_USESIZE = 0x00000002;

  /// Use `std.os.windows.STARTF_USESTDHANDLES` from `std.os.windows`. Defined as `0x00000100`.
  pub const STARTF_USESTDHANDLES = 0x00000100;

  /// Use `std.os.windows.THREAD_START_ROUTINE` from `std.os.windows`. Defined as `fn (LPVOID) callconv(.winapi) DWORD`.
  pub const THREAD_START_ROUTINE = fn (LPVOID) callconv(.winapi) DWORD;

  /// Use `std.os.windows.USER_THREAD_START_ROUTINE` from `std.os.windows`. Defined as `fn (LPVOID) callconv(.winapi) NTSTATUS`.
  pub const USER_THREAD_START_ROUTINE = fn (LPVOID) callconv(.winapi) NTSTATUS;

  /// The `std.os.windows.FILETIME` struct in `std.os.windows`.
  pub const FILETIME = struct {

    /// Field of `std.os.windows.FILETIME` with type `DWORD`.
    dwLowDateTime: DWORD,

    /// Field of `std.os.windows.FILETIME` with type `DWORD`.
    dwHighDateTime: DWORD,
  };

  /// The `std.os.windows.GUID` struct in `std.os.windows`.
  pub const GUID = struct {

    /// Field of `std.os.windows.GUID` with type `u32`.
    Data1: u32,

    /// Field of `std.os.windows.GUID` with type `u16`.
    Data2: u16,

    /// Field of `std.os.windows.GUID` with type `u16`.
    Data3: u16,

    /// Field of `std.os.windows.GUID` with type `[8]u8`.
    Data4: [8]u8,

    /// Call `std.os.windows.GUID.parse(s: []const u8)`. The result type is `GUID`.
    pub fn parse(s: []const u8) GUID { unreachable; }

    /// Call `std.os.windows.GUID.parseNoBraces(s: []const u8)`. The result type is `!GUID`.
    pub fn parseNoBraces(s: []const u8) !GUID { unreachable; }

    /// Call `std.os.windows.GUID.format(self: GUID, w: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
    pub fn format(self: GUID, w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
  };

  /// The `std.os.windows.COORD` struct in `std.os.windows`.
  pub const COORD = struct {

    /// Field of `std.os.windows.COORD` with type `SHORT`.
    X: SHORT,

    /// Field of `std.os.windows.COORD` with type `SHORT`.
    Y: SHORT,
  };

  /// Use `std.os.windows.TLS_OUT_OF_INDEXES` from `std.os.windows`. Defined as `4294967295`.
  pub const TLS_OUT_OF_INDEXES = 4294967295;

  /// The `std.os.windows.IMAGE_TLS_DIRECTORY` struct in `std.os.windows`.
  pub const IMAGE_TLS_DIRECTORY = struct {

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `usize`.
    StartAddressOfRawData: usize,

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `usize`.
    EndAddressOfRawData: usize,

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `usize`.
    AddressOfIndex: usize,

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `usize`.
    AddressOfCallBacks: usize,

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `u32`.
    SizeOfZeroFill: u32,

    /// Field of `std.os.windows.IMAGE_TLS_DIRECTORY` with type `u32`.
    Characteristics: u32,
  };

  /// Use `std.os.windows.IMAGE_TLS_DIRECTORY64` from `std.os.windows`. Defined as `IMAGE_TLS_DIRECTORY`.
  pub const IMAGE_TLS_DIRECTORY64 = IMAGE_TLS_DIRECTORY;

  /// Use `std.os.windows.IMAGE_TLS_DIRECTORY32` from `std.os.windows`. Defined as `IMAGE_TLS_DIRECTORY`.
  pub const IMAGE_TLS_DIRECTORY32 = IMAGE_TLS_DIRECTORY;

  /// Use `std.os.windows.PIMAGE_TLS_CALLBACK` from `std.os.windows`. Defined as `?*const fn (PVOID, DWORD, PVOID) callconv(.winapi) void`.
  pub const PIMAGE_TLS_CALLBACK = ?*const fn (PVOID, DWORD, PVOID) callconv(.winapi) void;

  /// Use `std.os.windows.REGSAM` from `std.os.windows`. Defined as `ACCESS_MASK`.
  pub const REGSAM = ACCESS_MASK;

  /// Use `std.os.windows.LSTATUS` from `std.os.windows`. Defined as `LONG`.
  pub const LSTATUS = LONG;

  /// Use `std.os.windows.HKEY` from `std.os.windows`. Defined as `*opaque {}`.
  pub const HKEY = *opaque {};

  /// Use `std.os.windows.HKEY_CLASSES_ROOT` from `std.os.windows`. Defined as `@ptrFromInt(0x80000000)`.
  pub const HKEY_CLASSES_ROOT: HKEY = @ptrFromInt(0x80000000);

  /// Use `std.os.windows.HKEY_CURRENT_USER` from `std.os.windows`. Defined as `@ptrFromInt(0x80000001)`.
  pub const HKEY_CURRENT_USER: HKEY = @ptrFromInt(0x80000001);

  /// Use `std.os.windows.HKEY_LOCAL_MACHINE` from `std.os.windows`. Defined as `@ptrFromInt(0x80000002)`.
  pub const HKEY_LOCAL_MACHINE: HKEY = @ptrFromInt(0x80000002);

  /// Use `std.os.windows.HKEY_USERS` from `std.os.windows`. Defined as `@ptrFromInt(0x80000003)`.
  pub const HKEY_USERS: HKEY = @ptrFromInt(0x80000003);

  /// Use `std.os.windows.HKEY_PERFORMANCE_DATA` from `std.os.windows`. Defined as `@ptrFromInt(0x80000004)`.
  pub const HKEY_PERFORMANCE_DATA: HKEY = @ptrFromInt(0x80000004);

  /// Use `std.os.windows.HKEY_PERFORMANCE_TEXT` from `std.os.windows`. Defined as `@ptrFromInt(0x80000050)`.
  pub const HKEY_PERFORMANCE_TEXT: HKEY = @ptrFromInt(0x80000050);

  /// Use `std.os.windows.HKEY_PERFORMANCE_NLSTEXT` from `std.os.windows`. Defined as `@ptrFromInt(0x80000060)`.
  pub const HKEY_PERFORMANCE_NLSTEXT: HKEY = @ptrFromInt(0x80000060);

  /// Use `std.os.windows.HKEY_CURRENT_CONFIG` from `std.os.windows`. Defined as `@ptrFromInt(0x80000005)`.
  pub const HKEY_CURRENT_CONFIG: HKEY = @ptrFromInt(0x80000005);

  /// Use `std.os.windows.HKEY_DYN_DATA` from `std.os.windows`. Defined as `@ptrFromInt(0x80000006)`.
  pub const HKEY_DYN_DATA: HKEY = @ptrFromInt(0x80000006);

  /// Use `std.os.windows.HKEY_CURRENT_USER_LOCAL_SETTINGS` from `std.os.windows`. Defined as `@ptrFromInt(0x80000007)`.
  pub const HKEY_CURRENT_USER_LOCAL_SETTINGS: HKEY = @ptrFromInt(0x80000007);

  /// The `std.os.windows.RTL_QUERY_REGISTRY_TABLE` struct in `std.os.windows`.
  pub const RTL_QUERY_REGISTRY_TABLE = struct {

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `RTL_QUERY_REGISTRY_ROUTINE`.
    QueryRoutine: RTL_QUERY_REGISTRY_ROUTINE,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `ULONG`.
    Flags: ULONG,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `?PWSTR`.
    Name: ?PWSTR,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `?*anyopaque`.
    EntryContext: ?*anyopaque,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `REG.ValueType`.
    DefaultType: REG.ValueType,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `?*anyopaque`.
    DefaultData: ?*anyopaque,

    /// Field of `std.os.windows.RTL_QUERY_REGISTRY_TABLE` with type `ULONG`.
    DefaultLength: ULONG,
  };

  /// Use `std.os.windows.RTL_QUERY_REGISTRY_ROUTINE` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const RTL_QUERY_REGISTRY_ROUTINE = undefined;

  /// Path is a full path
  pub const RTL_REGISTRY_ABSOLUTE = 0;

  /// \Registry\Machine\System\CurrentControlSet\Services
  pub const RTL_REGISTRY_SERVICES = 1;

  /// \Registry\Machine\System\CurrentControlSet\Control
  pub const RTL_REGISTRY_CONTROL = 2;

  /// \Registry\Machine\Software\Microsoft\Windows NT\CurrentVersion
  pub const RTL_REGISTRY_WINDOWS_NT = 3;

  /// \Registry\Machine\Hardware\DeviceMap
  pub const RTL_REGISTRY_DEVICEMAP = 4;

  /// \Registry\User\CurrentUser
  pub const RTL_REGISTRY_USER = 5;

  /// Use `std.os.windows.RTL_REGISTRY_MAXIMUM` from `std.os.windows`. Defined as `6`.
  pub const RTL_REGISTRY_MAXIMUM = 6;

  /// Low order bits are registry handle
  pub const RTL_REGISTRY_HANDLE = 0x40000000;

  /// Indicates the key node is optional
  pub const RTL_REGISTRY_OPTIONAL = 0x80000000;

  /// Name is a subkey and remainder of table or until next subkey are value
  /// names for that subkey to look at.
  pub const RTL_QUERY_REGISTRY_SUBKEY = 0x00000001;

  /// Reset current key to original key for this and all following table entries.
  pub const RTL_QUERY_REGISTRY_TOPKEY = 0x00000002;

  /// Fail if no match found for this table entry.
  pub const RTL_QUERY_REGISTRY_REQUIRED = 0x00000004;

  /// Used to mark a table entry that has no value name, just wants a call out, not
  /// an enumeration of all values.
  pub const RTL_QUERY_REGISTRY_NOVALUE = 0x00000008;

  /// Used to suppress the expansion of REG_MULTI_SZ into multiple callouts or
  /// to prevent the expansion of environment variable values in REG_EXPAND_SZ.
  pub const RTL_QUERY_REGISTRY_NOEXPAND = 0x00000010;

  /// QueryRoutine field ignored.  EntryContext field points to location to store value.
  /// For null terminated strings, EntryContext points to UNICODE_STRING structure that
  /// that describes maximum size of buffer. If .Buffer field is NULL then a buffer is
  /// allocated.
  pub const RTL_QUERY_REGISTRY_DIRECT = 0x00000020;

  /// Used to delete value keys after they are queried.
  pub const RTL_QUERY_REGISTRY_DELETE = 0x00000040;

  /// Use this flag with the RTL_QUERY_REGISTRY_DIRECT flag to verify that the REG_XXX type
  /// of the stored registry value matches the type expected by the caller.
  /// If the types do not match, the call fails.
  pub const RTL_QUERY_REGISTRY_TYPECHECK = 0x00000100;

  /// REG_ is a crowded namespace with a lot of overlapping and unrelated
  /// defines in the Windows headers, so instead of strictly following the
  /// Windows headers names, extra namespaces are added here for clarity.
  pub const REG = struct {

    /// The `std.os.windows.REG.ValueType` enum in `std.os.windows.REG`.
    pub const ValueType = enum {

      /// No value type
      NONE,

      /// Unicode nul terminated string
      SZ,

      /// Unicode nul terminated string (with environment variable references)
      EXPAND_SZ,

      /// Free form binary
      BINARY,

      /// 32-bit number
      DWORD,

      /// 32-bit number
      DWORD_BIG_ENDIAN,

      /// Symbolic Link (unicode)
      LINK,

      /// Multiple Unicode strings
      MULTI_SZ,

      /// Resource list in the resource map
      RESOURCE_LIST,

      /// Resource list in the hardware description
      FULL_RESOURCE_DESCRIPTOR,

      /// Use `.RESOURCE_REQUIREMENTS_LIST` when a `std.os.windows.REG.ValueType` value is expected.
      RESOURCE_REQUIREMENTS_LIST,

      /// 64-bit number
      QWORD,

      /// 32-bit number (same as REG_DWORD)
      pub const DWORD_LITTLE_ENDIAN: ValueType = .DWORD;

      /// 64-bit number (same as REG_QWORD)
      pub const QWORD_LITTLE_ENDIAN: ValueType = .QWORD;
    };

    /// Used with NtOpenKeyEx, maybe others
    pub const OpenOptions = struct {

      /// Field of `std.os.windows.REG.OpenOptions` with type `u2`. Defaults to `0`.
      Reserved0: u2,

      /// Open for backup or restore
      /// special access rules privilege required
      BACKUP_RESTORE: bool,

      /// Open symbolic link
      OPEN_LINK: bool,

      /// Field of `std.os.windows.REG.OpenOptions` with type `u28`. Defaults to `0`.
      Reserved3: u28,
    };

    /// Used with NtLoadKeyEx, maybe others
    pub const LoadOptions = struct {

      /// Restore whole hive volatile
      WHOLE_HIVE_VOLATILE: bool,

      /// Unwind changes to last flush
      REFRESH_HIVE: bool,

      /// Never lazy flush this hive
      NO_LAZY_FLUSH: bool,

      /// Force the restore process even when we have open handles on subkeys
      FORCE_RESTORE: bool,

      /// Loads the hive visible to the calling process
      APP_HIVE: bool,

      /// Hive cannot be mounted by any other process while in use
      PROCESS_PRIVATE: bool,

      /// Starts Hive Journal
      START_JOURNAL: bool,

      /// Grow hive file in exact 4k increments
      HIVE_EXACT_FILE_GROWTH: bool,

      /// No RM is started for this hive (no transactions)
      HIVE_NO_RM: bool,

      /// Legacy single logging is used for this hive
      HIVE_SINGLE_LOG: bool,

      /// This hive might be used by the OS loader
      BOOT_HIVE: bool,

      /// Load the hive and return a handle to its root kcb
      LOAD_HIVE_OPEN_HANDLE: bool,

      /// Flush changes to primary hive file size as part of all flushes
      FLUSH_HIVE_FILE_GROWTH: bool,

      /// Open a hive's files in read-only mode
      /// The same flag is used for REG_APP_HIVE_OPEN_READ_ONLY:
      /// Open an app hive's files in read-only mode (if the hive was not previously loaded).
      OPEN_READ_ONLY: bool,

      /// Load the hive, but don't allow any modification of it
      IMMUTABLE: bool,

      /// Do not fall back to impersonating the caller if hive file access fails
      NO_IMPERSONATION_FALLBACK: bool,

      /// Field of `std.os.windows.REG.LoadOptions` with type `u16`. Defaults to `0`.
      Reserved16: u16,
    };
  };

  /// The `std.os.windows.KEY` struct in `std.os.windows`.
  pub const KEY = struct {

    /// The `std.os.windows.KEY.VALUE` struct in `std.os.windows.KEY`.
    pub const VALUE = struct {

      /// https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/wdm/ne-wdm-_key_value_information_class
      pub const INFORMATION_CLASS = enum {

        /// Use `.Basic` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        Basic,

        /// Use `.Full` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        Full,

        /// Use `.Partial` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        Partial,

        /// Use `.FullAlign64` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        FullAlign64,

        /// Use `.PartialAlign64` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        PartialAlign64,

        /// Use `.Layer` when a `std.os.windows.KEY.VALUE.INFORMATION_CLASS` value is expected.
        Layer,

        /// Use `std.os.windows.KEY.VALUE.INFORMATION_CLASS.Max` from `std.os.windows.KEY.VALUE.INFORMATION_CLASS`. Defined as `@typeInfo(@This()).@"enum".field_names.len`.
        pub const Max: @typeInfo(@This()).@"enum".tag_type = @typeInfo(@This()).@"enum".field_names.len;
      };

      /// The `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION` struct in `std.os.windows.KEY.VALUE`.
      pub const PARTIAL_INFORMATION = struct {

        /// Field of `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION` with type `ULONG`.
        TitleIndex: ULONG,

        /// Field of `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION` with type `REG.ValueType`.
        Type: REG.ValueType,

        /// Field of `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION` with type `ULONG`.
        DataLength: ULONG,

        /// Field of `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION` with type `[0]UCHAR`.
        Data: [0]UCHAR,

        /// Call `std.os.windows.KEY.VALUE.PARTIAL_INFORMATION.data(info: *const PARTIAL_INFORMATION)`. The result type is `[]const UCHAR`.
        pub fn data(info: *const PARTIAL_INFORMATION) []const UCHAR { unreachable; }
      };
    };
  };

  /// Use `std.os.windows.ENABLE_VIRTUAL_TERMINAL_PROCESSING` from `std.os.windows`. Defined as `0x4`.
  pub const ENABLE_VIRTUAL_TERMINAL_PROCESSING = 0x4;

  /// Use `std.os.windows.DISABLE_NEWLINE_AUTO_RETURN` from `std.os.windows`. Defined as `0x8`.
  pub const DISABLE_NEWLINE_AUTO_RETURN = 0x8;

  /// Use `std.os.windows.FOREGROUND_BLUE` from `std.os.windows`. Defined as `0x0001`.
  pub const FOREGROUND_BLUE = 0x0001;

  /// Use `std.os.windows.FOREGROUND_GREEN` from `std.os.windows`. Defined as `0x0002`.
  pub const FOREGROUND_GREEN = 0x0002;

  /// Use `std.os.windows.FOREGROUND_RED` from `std.os.windows`. Defined as `0x0004`.
  pub const FOREGROUND_RED = 0x0004;

  /// Use `std.os.windows.FOREGROUND_INTENSITY` from `std.os.windows`. Defined as `0x0008`.
  pub const FOREGROUND_INTENSITY = 0x0008;

  /// Use `std.os.windows.BACKGROUND_BLUE` from `std.os.windows`. Defined as `0x0010`.
  pub const BACKGROUND_BLUE = 0x0010;

  /// Use `std.os.windows.BACKGROUND_GREEN` from `std.os.windows`. Defined as `0x0020`.
  pub const BACKGROUND_GREEN = 0x0020;

  /// Use `std.os.windows.BACKGROUND_RED` from `std.os.windows`. Defined as `0x0040`.
  pub const BACKGROUND_RED = 0x0040;

  /// Use `std.os.windows.BACKGROUND_INTENSITY` from `std.os.windows`. Defined as `0x0080`.
  pub const BACKGROUND_INTENSITY = 0x0080;

  /// The `std.os.windows.LIST_ENTRY` struct in `std.os.windows`.
  pub const LIST_ENTRY = struct {

    /// Field of `std.os.windows.LIST_ENTRY` with type `*LIST_ENTRY`.
    Flink: *LIST_ENTRY,

    /// Field of `std.os.windows.LIST_ENTRY` with type `*LIST_ENTRY`.
    Blink: *LIST_ENTRY,
  };

  /// The `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` struct in `std.os.windows`.
  pub const RTL_CRITICAL_SECTION_DEBUG = struct {

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `WORD`.
    Type: WORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `WORD`.
    CreatorBackTraceIndex: WORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `*RTL_CRITICAL_SECTION`.
    CriticalSection: *RTL_CRITICAL_SECTION,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `LIST_ENTRY`.
    ProcessLocksList: LIST_ENTRY,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `DWORD`.
    EntryCount: DWORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `DWORD`.
    ContentionCount: DWORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `DWORD`.
    Flags: DWORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `WORD`.
    CreatorBackTraceIndexHigh: WORD,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION_DEBUG` with type `WORD`.
    SpareWORD: WORD,
  };

  /// The `std.os.windows.RTL_CRITICAL_SECTION` struct in `std.os.windows`.
  pub const RTL_CRITICAL_SECTION = struct {

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `*RTL_CRITICAL_SECTION_DEBUG`.
    DebugInfo: *RTL_CRITICAL_SECTION_DEBUG,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `LONG`.
    LockCount: LONG,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `LONG`.
    RecursionCount: LONG,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `HANDLE`.
    OwningThread: HANDLE,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `HANDLE`.
    LockSemaphore: HANDLE,

    /// Field of `std.os.windows.RTL_CRITICAL_SECTION` with type `ULONG_PTR`.
    SpinCount: ULONG_PTR,
  };

  /// Use `std.os.windows.CRITICAL_SECTION` from `std.os.windows`. Defined as `RTL_CRITICAL_SECTION`.
  pub const CRITICAL_SECTION = RTL_CRITICAL_SECTION;

  /// Use `std.os.windows.INIT_ONCE` from `std.os.windows`. Defined as `RTL_RUN_ONCE`.
  pub const INIT_ONCE = RTL_RUN_ONCE;

  /// Use `std.os.windows.INIT_ONCE_STATIC_INIT` from `std.os.windows`. Defined as `RTL_RUN_ONCE_INIT`.
  pub const INIT_ONCE_STATIC_INIT = RTL_RUN_ONCE_INIT;

  /// Use `std.os.windows.INIT_ONCE_FN` from `std.os.windows`. Defined as `*const fn (InitOnce: *INIT_ONCE, Parameter: ?*anyopaque, Context: ?*anyopaque) callconv(.winapi) BOOL`.
  pub const INIT_ONCE_FN = *const fn (InitOnce: *INIT_ONCE, Parameter: ?*anyopaque, Context: ?*anyopaque) callconv(.winapi) BOOL;

  /// The `std.os.windows.RTL_RUN_ONCE` struct in `std.os.windows`.
  pub const RTL_RUN_ONCE = struct {

    /// Field of `std.os.windows.RTL_RUN_ONCE` with type `?*anyopaque`.
    Ptr: ?*anyopaque,
  };

  /// Use `std.os.windows.RTL_RUN_ONCE_INIT` from `std.os.windows`. Defined as `RTL_RUN_ONCE{ .Ptr = null }`.
  pub const RTL_RUN_ONCE_INIT = RTL_RUN_ONCE{ .Ptr = null };

  /// > The maximum path of 32,767 characters is approximate, because the "\\?\"
  /// > prefix may be expanded to a longer string by the system at run time, and
  /// > this expansion applies to the total length.
  /// from https://docs.microsoft.com/en-us/windows/desktop/FileIO/naming-a-file#maximum-path-length-limitation
  pub const PATH_MAX_WIDE = 32767;

  /// > [Each file name component can be] up to the value returned in the
  /// > lpMaximumComponentLength parameter of the GetVolumeInformation function
  /// > (this value is commonly 255 characters)
  /// from https://learn.microsoft.com/en-us/windows/win32/fileio/maximum-file-path-limitation
  ///
  /// > The value that is stored in the variable that *lpMaximumComponentLength points to is
  /// > used to indicate that a specified file system supports long names. For example, for
  /// > a FAT file system that supports long names, the function stores the value 255, rather
  /// > than the previous 8.3 indicator. Long names can also be supported on systems that use
  /// > the NTFS file system.
  /// from https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-getvolumeinformationw
  ///
  /// The assumption being made here is that while lpMaximumComponentLength may vary, it will never
  /// be larger than 255.
  ///
  /// TODO: More verification of this assumption.
  pub const NAME_MAX = 255;

  /// Use `std.os.windows.EXCEPTION_DATATYPE_MISALIGNMENT` from `std.os.windows`. Defined as `0x80000002`.
  pub const EXCEPTION_DATATYPE_MISALIGNMENT = 0x80000002;

  /// Use `std.os.windows.EXCEPTION_ACCESS_VIOLATION` from `std.os.windows`. Defined as `0xc0000005`.
  pub const EXCEPTION_ACCESS_VIOLATION = 0xc0000005;

  /// Use `std.os.windows.EXCEPTION_ILLEGAL_INSTRUCTION` from `std.os.windows`. Defined as `0xc000001d`.
  pub const EXCEPTION_ILLEGAL_INSTRUCTION = 0xc000001d;

  /// Use `std.os.windows.EXCEPTION_STACK_OVERFLOW` from `std.os.windows`. Defined as `0xc00000fd`.
  pub const EXCEPTION_STACK_OVERFLOW = 0xc00000fd;

  /// Use `std.os.windows.EXCEPTION_CONTINUE_SEARCH` from `std.os.windows`. Defined as `0`.
  pub const EXCEPTION_CONTINUE_SEARCH = 0;

  /// The `std.os.windows.EXCEPTION_RECORD` struct in `std.os.windows`.
  pub const EXCEPTION_RECORD = struct {

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `u32`.
    ExceptionCode: u32,

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `u32`.
    ExceptionFlags: u32,

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `*EXCEPTION_RECORD`.
    ExceptionRecord: *EXCEPTION_RECORD,

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `*anyopaque`.
    ExceptionAddress: *anyopaque,

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `u32`.
    NumberParameters: u32,

    /// Field of `std.os.windows.EXCEPTION_RECORD` with type `[15]usize`.
    ExceptionInformation: [15]usize,
  };

  /// Use `std.os.windows.FLOATING_SAVE_AREA` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const FLOATING_SAVE_AREA = undefined;

  /// Use `std.os.windows.M128A` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const M128A = undefined;

  /// Use `std.os.windows.XMM_SAVE_AREA32` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const XMM_SAVE_AREA32 = undefined;

  /// Use `std.os.windows.NEON128` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const NEON128 = undefined;

  /// Use `std.os.windows.CONTEXT` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const CONTEXT = undefined;

  /// Use `std.os.windows.RUNTIME_FUNCTION` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const RUNTIME_FUNCTION = undefined;

  /// Use `std.os.windows.KNONVOLATILE_CONTEXT_POINTERS` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const KNONVOLATILE_CONTEXT_POINTERS = undefined;

  /// The `std.os.windows.EXCEPTION_POINTERS` struct in `std.os.windows`.
  pub const EXCEPTION_POINTERS = struct {

    /// Field of `std.os.windows.EXCEPTION_POINTERS` with type `*EXCEPTION_RECORD`.
    ExceptionRecord: *EXCEPTION_RECORD,

    /// Field of `std.os.windows.EXCEPTION_POINTERS` with type `*CONTEXT`.
    ContextRecord: *CONTEXT,
  };

  /// Use `std.os.windows.VECTORED_EXCEPTION_HANDLER` from `std.os.windows`. Defined as `*const fn (ExceptionInfo: *EXCEPTION_POINTERS) callconv(.winapi) c_long`.
  pub const VECTORED_EXCEPTION_HANDLER = *const fn (ExceptionInfo: *EXCEPTION_POINTERS) callconv(.winapi) c_long;

  /// Use `std.os.windows.EXCEPTION_DISPOSITION` from `std.os.windows`. Defined as `i32`.
  pub const EXCEPTION_DISPOSITION = i32;

  /// Use `std.os.windows.EXCEPTION_ROUTINE` from `std.os.windows`. See `windows.zig` for the target-specific definition.
  pub const EXCEPTION_ROUTINE = undefined;

  /// Use `std.os.windows.UNWIND_HISTORY_TABLE_SIZE` from `std.os.windows`. Defined as `12`.
  pub const UNWIND_HISTORY_TABLE_SIZE = 12;

  /// The `std.os.windows.UNWIND_HISTORY_TABLE_ENTRY` struct in `std.os.windows`.
  pub const UNWIND_HISTORY_TABLE_ENTRY = struct {

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE_ENTRY` with type `ULONG64`.
    ImageBase: ULONG64,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE_ENTRY` with type `*RUNTIME_FUNCTION`.
    FunctionEntry: *RUNTIME_FUNCTION,
  };

  /// The `std.os.windows.UNWIND_HISTORY_TABLE` struct in `std.os.windows`.
  pub const UNWIND_HISTORY_TABLE = struct {

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `ULONG`.
    Count: ULONG,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `BYTE`.
    LocalHint: BYTE,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `BYTE`.
    GlobalHint: BYTE,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `BYTE`.
    Search: BYTE,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `BYTE`.
    Once: BYTE,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `ULONG64`.
    LowAddress: ULONG64,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `ULONG64`.
    HighAddress: ULONG64,

    /// Field of `std.os.windows.UNWIND_HISTORY_TABLE` with type `[UNWIND_HISTORY_TABLE_SIZE]UNWIND_HISTORY_TABLE_ENTRY`.
    Entry: [UNWIND_HISTORY_TABLE_SIZE]UNWIND_HISTORY_TABLE_ENTRY,
  };

  /// Use `std.os.windows.UNW_FLAG_NHANDLER` from `std.os.windows`. Defined as `0x0`.
  pub const UNW_FLAG_NHANDLER = 0x0;

  /// Use `std.os.windows.UNW_FLAG_EHANDLER` from `std.os.windows`. Defined as `0x1`.
  pub const UNW_FLAG_EHANDLER = 0x1;

  /// Use `std.os.windows.UNW_FLAG_UHANDLER` from `std.os.windows`. Defined as `0x2`.
  pub const UNW_FLAG_UHANDLER = 0x2;

  /// Use `std.os.windows.UNW_FLAG_CHAININFO` from `std.os.windows`. Defined as `0x4`.
  pub const UNW_FLAG_CHAININFO = 0x4;

  /// Use `std.os.windows.ACTIVATION_CONTEXT_DATA` from `std.os.windows`. Defined as `opaque {}`.
  pub const ACTIVATION_CONTEXT_DATA = opaque {};

  /// Use `std.os.windows.ASSEMBLY_STORAGE_MAP` from `std.os.windows`. Defined as `opaque {}`.
  pub const ASSEMBLY_STORAGE_MAP = opaque {};

  /// Use `std.os.windows.FLS_CALLBACK_INFO` from `std.os.windows`. Defined as `opaque {}`.
  pub const FLS_CALLBACK_INFO = opaque {};

  /// Use `std.os.windows.RTL_BITMAP` from `std.os.windows`. Defined as `opaque {}`.
  pub const RTL_BITMAP = opaque {};

  /// Use `std.os.windows.KAFFINITY` from `std.os.windows`. Defined as `usize`.
  pub const KAFFINITY = usize;

  /// Use `std.os.windows.KPRIORITY` from `std.os.windows`. Defined as `i32`.
  pub const KPRIORITY = i32;

  /// The `std.os.windows.CLIENT_ID` struct in `std.os.windows`.
  pub const CLIENT_ID = struct {

    /// Field of `std.os.windows.CLIENT_ID` with type `?HANDLE`.
    UniqueProcess: ?HANDLE,

    /// Field of `std.os.windows.CLIENT_ID` with type `?HANDLE`.
    UniqueThread: ?HANDLE,
  };

  /// The `std.os.windows.TEB` struct in `std.os.windows`.
  pub const TEB = struct {

    /// Field of `std.os.windows.TEB` with type `NT_TIB`.
    NtTib: NT_TIB,

    /// Field of `std.os.windows.TEB` with type `PVOID`.
    EnvironmentPointer: PVOID,

    /// Field of `std.os.windows.TEB` with type `CLIENT_ID`.
    ClientId: CLIENT_ID,

    /// Field of `std.os.windows.TEB` with type `PVOID`.
    ActiveRpcHandle: PVOID,

    /// Field of `std.os.windows.TEB` with type `PVOID`.
    ThreadLocalStoragePointer: PVOID,

    /// Field of `std.os.windows.TEB` with type `*PEB`.
    ProcessEnvironmentBlock: *PEB,

    /// Field of `std.os.windows.TEB` with type `Win32Error`.
    LastErrorValue: Win32Error,

    /// Field of `std.os.windows.TEB` with type `[399 * @sizeOf(PVOID) - @sizeOf(ULONG)]u8`.
    Reserved2: [399 * @sizeOf(PVOID) - @sizeOf(ULONG)]u8,

    /// Field of `std.os.windows.TEB` with type `[1952]u8`.
    Reserved3: [1952]u8,

    /// Field of `std.os.windows.TEB` with type `[64]PVOID`.
    TlsSlots: [64]PVOID,

    /// Field of `std.os.windows.TEB` with type `[8]u8`.
    Reserved4: [8]u8,

    /// Field of `std.os.windows.TEB` with type `[26]PVOID`.
    Reserved5: [26]PVOID,

    /// Field of `std.os.windows.TEB` with type `PVOID`.
    ReservedForOle: PVOID,

    /// Field of `std.os.windows.TEB` with type `[4]PVOID`.
    Reserved6: [4]PVOID,

    /// Field of `std.os.windows.TEB` with type `PVOID`.
    TlsExpansionSlots: PVOID,
  };

  /// The `std.os.windows.EXCEPTION_REGISTRATION_RECORD` struct in `std.os.windows`.
  pub const EXCEPTION_REGISTRATION_RECORD = struct {

    /// Field of `std.os.windows.EXCEPTION_REGISTRATION_RECORD` with type `?*EXCEPTION_REGISTRATION_RECORD`.
    Next: ?*EXCEPTION_REGISTRATION_RECORD,

    /// Field of `std.os.windows.EXCEPTION_REGISTRATION_RECORD` with type `?*EXCEPTION_DISPOSITION`.
    Handler: ?*EXCEPTION_DISPOSITION,
  };

  /// The `std.os.windows.NT_TIB` struct in `std.os.windows`.
  pub const NT_TIB = struct {

    /// Field of `std.os.windows.NT_TIB` with type `?*EXCEPTION_REGISTRATION_RECORD`.
    ExceptionList: ?*EXCEPTION_REGISTRATION_RECORD,

    /// Field of `std.os.windows.NT_TIB` with type `PVOID`.
    StackBase: PVOID,

    /// Field of `std.os.windows.NT_TIB` with type `PVOID`.
    StackLimit: PVOID,

    /// Field of `std.os.windows.NT_TIB` with type `PVOID`.
    SubSystemTib: PVOID,

    /// Field of `std.os.windows.NT_TIB` with type `extern union { FiberData: PVOID, Version: DWORD }`.
    DUMMYUNIONNAME: extern union { FiberData: PVOID, Version: DWORD },

    /// Field of `std.os.windows.NT_TIB` with type `PVOID`.
    ArbitraryUserPointer: PVOID,

    /// Field of `std.os.windows.NT_TIB` with type `?*@This()`.
    Self: ?*@This(),
  };

  /// Process Environment Block
  /// Microsoft documentation of this is incomplete, the fields here are taken from various resources including:
  ///  - https://github.com/wine-mirror/wine/blob/1aff1e6a370ee8c0213a0fd4b220d121da8527aa/include/winternl.h#L269
  ///  - https://www.geoffchappell.com/studies/windows/win32/ntdll/structs/peb/index.htm
  pub const PEB = struct {

    /// Field of `std.os.windows.PEB` with type `BOOLEAN`.
    InheritedAddressSpace: BOOLEAN,

    /// Field of `std.os.windows.PEB` with type `BOOLEAN`.
    ReadImageFileExecOptions: BOOLEAN,

    /// Field of `std.os.windows.PEB` with type `BOOLEAN`.
    BeingDebugged: BOOLEAN,

    /// Field of `std.os.windows.PEB` with type `UCHAR`.
    BitField: UCHAR,

    /// Field of `std.os.windows.PEB` with type `HANDLE`.
    Mutant: HANDLE,

    /// Field of `std.os.windows.PEB` with type `HMODULE`.
    ImageBaseAddress: HMODULE,

    /// Field of `std.os.windows.PEB` with type `*PEB_LDR_DATA`.
    Ldr: *PEB_LDR_DATA,

    /// Field of `std.os.windows.PEB` with type `*RTL_USER_PROCESS_PARAMETERS`.
    ProcessParameters: *RTL_USER_PROCESS_PARAMETERS,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    SubSystemData: PVOID,

    /// Field of `std.os.windows.PEB` with type `?*HEAP`.
    ProcessHeap: ?*HEAP,

    /// Field of `std.os.windows.PEB` with type `*RTL_CRITICAL_SECTION`.
    FastPebLock: *RTL_CRITICAL_SECTION,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    AtlThunkSListPtr: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    IFEOKey: PVOID,

    /// https://www.geoffchappell.com/studies/windows/win32/ntdll/structs/peb/crossprocessflags.htm
    CrossProcessFlags: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    SystemReserved: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    AtlThunkSListPtr32: ULONG,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    ApiSetMap: PVOID,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    TlsExpansionCounter: ULONG,

    /// Field of `std.os.windows.PEB` with type `*RTL_BITMAP`.
    TlsBitmap: *RTL_BITMAP,

    /// Field of `std.os.windows.PEB` with type `[2]ULONG`.
    TlsBitmapBits: [2]ULONG,

    /// Our base address of the memory region shared with the CSR server.
    ReadOnlySharedMemoryBase: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    SharedData: PVOID,

    /// Field of `std.os.windows.PEB` with type `*UnknownStaticServerDataIndirection`.
    ReadOnlyStaticServerData: *UnknownStaticServerDataIndirection,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    AnsiCodePageData: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    OemCodePageData: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    UnicodeCaseTableData: PVOID,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    NumberOfProcessors: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    NtGlobalFlag: ULONG,

    /// Field of `std.os.windows.PEB` with type `LARGE_INTEGER`.
    CriticalSectionTimeout: LARGE_INTEGER,

    /// Field of `std.os.windows.PEB` with type `ULONG_PTR`.
    HeapSegmentReserve: ULONG_PTR,

    /// Field of `std.os.windows.PEB` with type `ULONG_PTR`.
    HeapSegmentCommit: ULONG_PTR,

    /// Field of `std.os.windows.PEB` with type `ULONG_PTR`.
    HeapDeCommitTotalFreeThreshold: ULONG_PTR,

    /// Field of `std.os.windows.PEB` with type `ULONG_PTR`.
    HeapDeCommitFreeBlockThreshold: ULONG_PTR,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    NumberOfHeaps: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    MaximumNumberOfHeaps: ULONG,

    /// Field of `std.os.windows.PEB` with type `*PVOID`.
    ProcessHeaps: *PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    GdiSharedHandleTable: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    ProcessStarterHelper: PVOID,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    GdiDCAttributeList: ULONG,

    /// Field of `std.os.windows.PEB` with type `*RTL_CRITICAL_SECTION`.
    LoaderLock: *RTL_CRITICAL_SECTION,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    OSMajorVersion: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    OSMinorVersion: ULONG,

    /// Field of `std.os.windows.PEB` with type `USHORT`.
    OSBuildNumber: USHORT,

    /// Field of `std.os.windows.PEB` with type `USHORT`.
    OSCSDVersion: USHORT,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    OSPlatformId: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    ImageSubSystem: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    ImageSubSystemMajorVersion: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    ImageSubSystemMinorVersion: ULONG,

    /// Field of `std.os.windows.PEB` with type `KAFFINITY`.
    ActiveProcessAffinityMask: KAFFINITY,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    PostProcessInitRoutine: PVOID,

    /// Field of `std.os.windows.PEB` with type `*RTL_BITMAP`.
    TlsExpansionBitmap: *RTL_BITMAP,

    /// Field of `std.os.windows.PEB` with type `[32]ULONG`.
    TlsExpansionBitmapBits: [32]ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    SessionId: ULONG,

    /// Field of `std.os.windows.PEB` with type `ULARGE_INTEGER`.
    AppCompatFlags: ULARGE_INTEGER,

    /// Field of `std.os.windows.PEB` with type `ULARGE_INTEGER`.
    AppCompatFlagsUser: ULARGE_INTEGER,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    ShimData: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    AppCompatInfo: PVOID,

    /// Field of `std.os.windows.PEB` with type `UNICODE_STRING`.
    CSDVersion: UNICODE_STRING,

    /// Field of `std.os.windows.PEB` with type `*const ACTIVATION_CONTEXT_DATA`.
    ActivationContextData: *const ACTIVATION_CONTEXT_DATA,

    /// Field of `std.os.windows.PEB` with type `*ASSEMBLY_STORAGE_MAP`.
    ProcessAssemblyStorageMap: *ASSEMBLY_STORAGE_MAP,

    /// Field of `std.os.windows.PEB` with type `*const ACTIVATION_CONTEXT_DATA`.
    SystemDefaultActivationData: *const ACTIVATION_CONTEXT_DATA,

    /// Field of `std.os.windows.PEB` with type `*ASSEMBLY_STORAGE_MAP`.
    SystemAssemblyStorageMap: *ASSEMBLY_STORAGE_MAP,

    /// Field of `std.os.windows.PEB` with type `ULONG_PTR`.
    MinimumStackCommit: ULONG_PTR,

    /// Field of `std.os.windows.PEB` with type `*FLS_CALLBACK_INFO`.
    FlsCallback: *FLS_CALLBACK_INFO,

    /// Field of `std.os.windows.PEB` with type `LIST_ENTRY`.
    FlsListHead: LIST_ENTRY,

    /// Field of `std.os.windows.PEB` with type `*RTL_BITMAP`.
    FlsBitmap: *RTL_BITMAP,

    /// Field of `std.os.windows.PEB` with type `[4]ULONG`.
    FlsBitmapBits: [4]ULONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    FlsHighIndex: ULONG,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    WerRegistrationData: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    WerShipAssertPtr: PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    pImageHeaderHash: PVOID,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    TracingFlags: ULONG,

    /// Base address in the CSRSS address space of the memory region shared with the CSR server.
    CsrServerReadOnlySharedMemoryBase: ULONGLONG,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    TppWorkerpListLock: ULONG,

    /// Field of `std.os.windows.PEB` with type `LIST_ENTRY`.
    TppWorkerpList: LIST_ENTRY,

    /// Field of `std.os.windows.PEB` with type `[0x80]PVOID`.
    WaitOnAddressHashTable: [0x80]PVOID,

    /// Field of `std.os.windows.PEB` with type `PVOID`.
    TelemetryCoverageHeader: PVOID,

    /// Field of `std.os.windows.PEB` with type `ULONG`.
    CloudFileFlags: ULONG,
  };

  /// The `PEB_LDR_DATA` structure is the main record of what modules are loaded in a process.
  /// It is essentially the head of three double-linked lists of `LDR.DATA_TABLE_ENTRY` structures which each represent one loaded module.
  ///
  /// Microsoft documentation of this is incomplete, the fields here are taken from various resources including:
  ///  - https://www.geoffchappell.com/studies/windows/win32/ntdll/structs/peb_ldr_data.htm
  pub const PEB_LDR_DATA = struct {

    /// The size in bytes of the structure
    Length: ULONG,

    /// TRUE if the structure is prepared.
    Initialized: BOOLEAN,

    /// Field of `std.os.windows.PEB_LDR_DATA` with type `PVOID`.
    SsHandle: PVOID,

    /// Field of `std.os.windows.PEB_LDR_DATA` with type `LIST_ENTRY`.
    InLoadOrderModuleList: LIST_ENTRY,

    /// Field of `std.os.windows.PEB_LDR_DATA` with type `LIST_ENTRY`.
    InMemoryOrderModuleList: LIST_ENTRY,

    /// Field of `std.os.windows.PEB_LDR_DATA` with type `LIST_ENTRY`.
    InInitializationOrderModuleList: LIST_ENTRY,

    /// No known use of this field is known in Windows 8 and higher.
    EntryInProgress: PVOID,

    /// Field of `std.os.windows.PEB_LDR_DATA` with type `BOOLEAN`.
    ShutdownInProgress: BOOLEAN,

    /// Though ShutdownThreadId is declared as a HANDLE,
    /// it is indeed the thread ID as suggested by its name.
    /// It is picked up from the UniqueThread member of the CLIENT_ID in the
    /// TEB of the thread that asks to terminate the process.
    ShutdownThreadId: HANDLE,
  };

  /// The `std.os.windows.LDR` struct in `std.os.windows`.
  pub const LDR = struct {

    /// Microsoft documentation of this is incomplete, the fields here are taken from various resources including:
    ///  - https://docs.microsoft.com/en-us/windows/win32/api/winternl/ns-winternl-peb_ldr_data
    ///  - https://www.geoffchappell.com/studies/windows/km/ntoskrnl/inc/api/ntldr/ldr_data_table_entry.htm
    pub const DATA_TABLE_ENTRY = struct {

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `LIST_ENTRY`.
      InLoadOrderLinks: LIST_ENTRY,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `LIST_ENTRY`.
      InMemoryOrderLinks: LIST_ENTRY,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `LIST_ENTRY`.
      InInitializationOrderLinks: LIST_ENTRY,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `PVOID`.
      DllBase: PVOID,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `PVOID`.
      EntryPoint: PVOID,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `ULONG`.
      SizeOfImage: ULONG,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `UNICODE_STRING`.
      FullDllName: UNICODE_STRING,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `UNICODE_STRING`.
      BaseDllName: UNICODE_STRING,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `[3]PVOID`.
      Reserved5: [3]PVOID,

      /// Field of `std.os.windows.LDR.DATA_TABLE_ENTRY` with type `ULONG`.
      TimeDateStamp: ULONG,
    };

    /// The `std.os.windows.LDR.DLL_NOTIFICATION` struct in `std.os.windows.LDR`.
    pub const DLL_NOTIFICATION = struct {

      /// Use `std.os.windows.LDR.DLL_NOTIFICATION.REASON` from `std.os.windows.LDR.DLL_NOTIFICATION`. Defined as `enum(ULONG) { LOADED = 1, UNLOADED = 2 }`.
      pub const REASON = enum(ULONG) { LOADED = 1, UNLOADED = 2 };

      /// The `std.os.windows.LDR.DLL_NOTIFICATION.DATA` union in `std.os.windows.LDR.DLL_NOTIFICATION`.
      pub const DATA = union {

        /// Use `.Loaded` when a `std.os.windows.LDR.DLL_NOTIFICATION.DATA` value is expected.
        Loaded,

        /// Use `.Unloaded` when a `std.os.windows.LDR.DLL_NOTIFICATION.DATA` value is expected.
        Unloaded,

        /// The `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` struct in `std.os.windows.LDR.DLL_NOTIFICATION.DATA`.
        pub const LOADED = struct {

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` with type `REGISTER`.
          Flags: REGISTER,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` with type `*const UNICODE_STRING`.
          FullDllName: *const UNICODE_STRING,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` with type `*const UNICODE_STRING`.
          BaseDllName: *const UNICODE_STRING,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` with type `PVOID`.
          DllBase: PVOID,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.LOADED` with type `ULONG`.
          SizeOfImage: ULONG,
        };

        /// The `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` struct in `std.os.windows.LDR.DLL_NOTIFICATION.DATA`.
        pub const UNLOADED = struct {

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` with type `REGISTER`.
          Flags: REGISTER,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` with type `*const UNICODE_STRING`.
          FullDllName: *const UNICODE_STRING,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` with type `*const UNICODE_STRING`.
          BaseDllName: *const UNICODE_STRING,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` with type `PVOID`.
          DllBase: PVOID,

          /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.DATA.UNLOADED` with type `ULONG`.
          SizeOfImage: ULONG,
        };
      };

      /// Use `std.os.windows.LDR.DLL_NOTIFICATION.COOKIE` from `std.os.windows.LDR.DLL_NOTIFICATION`. Defined as `*opaque {}`.
      pub const COOKIE = *opaque {};

      /// Use `std.os.windows.LDR.DLL_NOTIFICATION.FUNCTION` from `std.os.windows.LDR.DLL_NOTIFICATION`. See `windows.zig` for the target-specific definition.
      pub const FUNCTION = undefined;

      /// The `std.os.windows.LDR.DLL_NOTIFICATION.REGISTER` struct in `std.os.windows.LDR.DLL_NOTIFICATION`.
      pub const REGISTER = struct {

        /// Field of `std.os.windows.LDR.DLL_NOTIFICATION.REGISTER` with type `u32`. Defaults to `0`.
        Reserved0: u32,
      };
    };

    /// The `std.os.windows.LDR.GET_DLL_HANDLE_EX` struct in `std.os.windows.LDR`.
    pub const GET_DLL_HANDLE_EX = struct {

      /// Field of `std.os.windows.LDR.GET_DLL_HANDLE_EX` with type `bool`. Defaults to `false`.
      UNCHANGED_REFCOUNT: bool,

      /// Field of `std.os.windows.LDR.GET_DLL_HANDLE_EX` with type `bool`. Defaults to `false`.
      PIN: bool,

      /// Field of `std.os.windows.LDR.GET_DLL_HANDLE_EX` with type `u30`. Defaults to `0`.
      Reserved2: u30,
    };

    /// The `std.os.windows.LDR.GET_PROCEDURE_ADDRESS` struct in `std.os.windows.LDR`.
    pub const GET_PROCEDURE_ADDRESS = struct {

      /// Field of `std.os.windows.LDR.GET_PROCEDURE_ADDRESS` with type `bool`. Defaults to `false`.
      DONT_RECORD_FORWARDER: bool,

      /// Field of `std.os.windows.LDR.GET_PROCEDURE_ADDRESS` with type `u31`. Defaults to `0`.
      Reserved1: u31,
    };

    /// The `std.os.windows.LDR.LOAD` struct in `std.os.windows.LDR`.
    pub const LOAD = struct {

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      DONT_RESOLVE_DLL_REFERENCES: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_AS_DATAFILE: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      PACKAGED_LIBRARY: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      WITH_ALTERED_SEARCH_PATH: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      IGNORE_CODE_AUTHZ_LEVEL: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_AS_IMAGE_RESOURCE: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_AS_DATAFILE_EXCLUSIVE: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_REQUERE_SIGNED_TARGET: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_SEARCH_DLL_LOAD_DIR: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_SEARCH_USER_DIRS: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_SEARCH_SYSTEM32: bool,

      /// Field of `std.os.windows.LDR.LOAD` with type `bool`. Defaults to `false`.
      LIBRARY_SEARCH_DEFAULT_DIRS: bool,
    };
  };

  /// The `std.os.windows.RTL_USER_PROCESS_PARAMETERS` struct in `std.os.windows`.
  pub const RTL_USER_PROCESS_PARAMETERS = struct {

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    AllocationSize: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    Size: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    Flags: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    DebugFlags: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `HANDLE`.
    ConsoleHandle: HANDLE,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    ConsoleFlags: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `HANDLE`.
    hStdInput: HANDLE,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `HANDLE`.
    hStdOutput: HANDLE,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `HANDLE`.
    hStdError: HANDLE,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `CURDIR`.
    CurrentDirectory: CURDIR,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    DllPath: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    ImagePathName: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    CommandLine: UNICODE_STRING,

    /// Points to a NUL-terminated sequence of NUL-terminated
    /// WTF-16 LE encoded `name=value` sequences.
    /// Example using string literal syntax:
    /// `"NAME=value\x00foo=bar\x00\x00"`
    Environment: [*:0]WCHAR,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwX: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwY: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwXSize: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwYSize: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwXCountChars: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwYCountChars: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwFillAttribute: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwFlags: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `ULONG`.
    dwShowWindow: ULONG,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    WindowTitle: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    Desktop: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    ShellInfo: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `UNICODE_STRING`.
    RuntimeInfo: UNICODE_STRING,

    /// Field of `std.os.windows.RTL_USER_PROCESS_PARAMETERS` with type `[0x20]RTL_DRIVE_LETTER_CURDIR`.
    DLCurrentDirectory: [0x20]RTL_DRIVE_LETTER_CURDIR,
  };

  /// The `std.os.windows.RTL_DRIVE_LETTER_CURDIR` struct in `std.os.windows`.
  pub const RTL_DRIVE_LETTER_CURDIR = struct {

    /// Field of `std.os.windows.RTL_DRIVE_LETTER_CURDIR` with type `c_ushort`.
    Flags: c_ushort,

    /// Field of `std.os.windows.RTL_DRIVE_LETTER_CURDIR` with type `c_ushort`.
    Length: c_ushort,

    /// Field of `std.os.windows.RTL_DRIVE_LETTER_CURDIR` with type `ULONG`.
    TimeStamp: ULONG,

    /// Field of `std.os.windows.RTL_DRIVE_LETTER_CURDIR` with type `UNICODE_STRING`.
    DosPath: UNICODE_STRING,
  };

  /// Use `std.os.windows.PPS_POST_PROCESS_INIT_ROUTINE` from `std.os.windows`. Defined as `?*const fn () callconv(.winapi) void`.
  pub const PPS_POST_PROCESS_INIT_ROUTINE = ?*const fn () callconv(.winapi) void;

  /// The `std.os.windows.FILE_DIRECTORY_INFORMATION` struct in `std.os.windows`.
  pub const FILE_DIRECTORY_INFORMATION = struct {

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `ULONG`.
    NextEntryOffset: ULONG,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `ULONG`.
    FileIndex: ULONG,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    CreationTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    LastAccessTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    LastWriteTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    ChangeTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    EndOfFile: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `LARGE_INTEGER`.
    AllocationSize: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `FILE.ATTRIBUTE`.
    FileAttributes: FILE.ATTRIBUTE,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `ULONG`.
    FileNameLength: ULONG,

    /// Field of `std.os.windows.FILE_DIRECTORY_INFORMATION` with type `[1]WCHAR`.
    FileName: [1]WCHAR,
  };

  /// The `std.os.windows.FILE_BOTH_DIR_INFORMATION` struct in `std.os.windows`.
  pub const FILE_BOTH_DIR_INFORMATION = struct {

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `ULONG`.
    NextEntryOffset: ULONG,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `ULONG`.
    FileIndex: ULONG,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    CreationTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    LastAccessTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    LastWriteTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    ChangeTime: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    EndOfFile: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `LARGE_INTEGER`.
    AllocationSize: LARGE_INTEGER,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `FILE.ATTRIBUTE`.
    FileAttributes: FILE.ATTRIBUTE,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `ULONG`.
    FileNameLength: ULONG,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `ULONG`.
    EaSize: ULONG,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `CHAR`.
    ShortNameLength: CHAR,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `[12]WCHAR`.
    ShortName: [12]WCHAR,

    /// Field of `std.os.windows.FILE_BOTH_DIR_INFORMATION` with type `[1]WCHAR`.
    FileName: [1]WCHAR,
  };

  /// Use `std.os.windows.FILE_BOTH_DIRECTORY_INFORMATION` from `std.os.windows`. Defined as `FILE_BOTH_DIR_INFORMATION`.
  pub const FILE_BOTH_DIRECTORY_INFORMATION = FILE_BOTH_DIR_INFORMATION;

  /// Helper for iterating a byte buffer of FILE_*_INFORMATION structures (from
  /// things like NtQueryDirectoryFile calls).
  pub fn FileInformationIterator(comptime FileInformationType: type) type { unreachable; }

  /// Use `std.os.windows.IO_APC_ROUTINE` from `std.os.windows`. Defined as `fn (?*anyopaque, *IO_STATUS_BLOCK, ULONG) callconv(.winapi) void`.
  pub const IO_APC_ROUTINE = fn (?*anyopaque, *IO_STATUS_BLOCK, ULONG) callconv(.winapi) void;

  /// The `std.os.windows.CURDIR` struct in `std.os.windows`.
  pub const CURDIR = struct {

    /// Field of `std.os.windows.CURDIR` with type `UNICODE_STRING`.
    DosPath: UNICODE_STRING,

    /// Field of `std.os.windows.CURDIR` with type `HANDLE`.
    Handle: HANDLE,
  };

  /// Use `std.os.windows.DUPLICATE_SAME_ACCESS` from `std.os.windows`. Defined as `2`.
  pub const DUPLICATE_SAME_ACCESS = 2;

  /// The `std.os.windows.MODULEINFO` struct in `std.os.windows`.
  pub const MODULEINFO = struct {

    /// Field of `std.os.windows.MODULEINFO` with type `LPVOID`.
    lpBaseOfDll: LPVOID,

    /// Field of `std.os.windows.MODULEINFO` with type `DWORD`.
    SizeOfImage: DWORD,

    /// Field of `std.os.windows.MODULEINFO` with type `LPVOID`.
    EntryPoint: LPVOID,
  };

  /// The `std.os.windows.OSVERSIONINFOW` struct in `std.os.windows`.
  pub const OSVERSIONINFOW = struct {

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `ULONG`.
    dwOSVersionInfoSize: ULONG,

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `ULONG`.
    dwMajorVersion: ULONG,

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `ULONG`.
    dwMinorVersion: ULONG,

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `ULONG`.
    dwBuildNumber: ULONG,

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `ULONG`.
    dwPlatformId: ULONG,

    /// Field of `std.os.windows.OSVERSIONINFOW` with type `[128]WCHAR`.
    szCSDVersion: [128]WCHAR,
  };

  /// Use `std.os.windows.RTL_OSVERSIONINFOW` from `std.os.windows`. Defined as `OSVERSIONINFOW`.
  pub const RTL_OSVERSIONINFOW = OSVERSIONINFOW;

  /// The `std.os.windows.REPARSE_DATA_BUFFER` struct in `std.os.windows`.
  pub const REPARSE_DATA_BUFFER = struct {

    /// Field of `std.os.windows.REPARSE_DATA_BUFFER` with type `IO_REPARSE_TAG`.
    ReparseTag: IO_REPARSE_TAG,

    /// Field of `std.os.windows.REPARSE_DATA_BUFFER` with type `USHORT`.
    ReparseDataLength: USHORT,

    /// Field of `std.os.windows.REPARSE_DATA_BUFFER` with type `USHORT`.
    Reserved: USHORT,

    /// Field of `std.os.windows.REPARSE_DATA_BUFFER` with type `[1]UCHAR`.
    DataBuffer: [1]UCHAR,
  };

  /// The `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` struct in `std.os.windows`.
  pub const SYMBOLIC_LINK_REPARSE_BUFFER = struct {

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `USHORT`.
    SubstituteNameOffset: USHORT,

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `USHORT`.
    SubstituteNameLength: USHORT,

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `USHORT`.
    PrintNameOffset: USHORT,

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `USHORT`.
    PrintNameLength: USHORT,

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `ULONG`.
    Flags: ULONG,

    /// Field of `std.os.windows.SYMBOLIC_LINK_REPARSE_BUFFER` with type `[1]WCHAR`.
    PathBuffer: [1]WCHAR,
  };

  /// The `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` struct in `std.os.windows`.
  pub const MOUNT_POINT_REPARSE_BUFFER = struct {

    /// Field of `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` with type `USHORT`.
    SubstituteNameOffset: USHORT,

    /// Field of `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` with type `USHORT`.
    SubstituteNameLength: USHORT,

    /// Field of `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` with type `USHORT`.
    PrintNameOffset: USHORT,

    /// Field of `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` with type `USHORT`.
    PrintNameLength: USHORT,

    /// Field of `std.os.windows.MOUNT_POINT_REPARSE_BUFFER` with type `[1]WCHAR`.
    PathBuffer: [1]WCHAR,
  };

  /// Use `std.os.windows.SYMLINK_FLAG_RELATIVE` from `std.os.windows`. Defined as `0x1`.
  pub const SYMLINK_FLAG_RELATIVE: ULONG = 0x1;

  /// Use `std.os.windows.SYMBOLIC_LINK_FLAG_DIRECTORY` from `std.os.windows`. Defined as `0x1`.
  pub const SYMBOLIC_LINK_FLAG_DIRECTORY: DWORD = 0x1;

  /// Use `std.os.windows.SYMBOLIC_LINK_FLAG_ALLOW_UNPRIVILEGED_CREATE` from `std.os.windows`. Defined as `0x2`.
  pub const SYMBOLIC_LINK_FLAG_ALLOW_UNPRIVILEGED_CREATE: DWORD = 0x2;

  /// The `std.os.windows.MOUNTMGR_MOUNT_POINT` struct in `std.os.windows`.
  pub const MOUNTMGR_MOUNT_POINT = struct {

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `ULONG`.
    SymbolicLinkNameOffset: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    SymbolicLinkNameLength: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    Reserved1: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `ULONG`.
    UniqueIdOffset: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    UniqueIdLength: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    Reserved2: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `ULONG`.
    DeviceNameOffset: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    DeviceNameLength: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINT` with type `USHORT`.
    Reserved3: USHORT,
  };

  /// The `std.os.windows.MOUNTMGR_MOUNT_POINTS` struct in `std.os.windows`.
  pub const MOUNTMGR_MOUNT_POINTS = struct {

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINTS` with type `ULONG`.
    Size: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINTS` with type `ULONG`.
    NumberOfMountPoints: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_MOUNT_POINTS` with type `[1]MOUNTMGR_MOUNT_POINT`.
    MountPoints: [1]MOUNTMGR_MOUNT_POINT,
  };

  /// The `std.os.windows.MOUNTMGR_TARGET_NAME` struct in `std.os.windows`.
  pub const MOUNTMGR_TARGET_NAME = struct {

    /// Field of `std.os.windows.MOUNTMGR_TARGET_NAME` with type `USHORT`.
    DeviceNameLength: USHORT,

    /// Field of `std.os.windows.MOUNTMGR_TARGET_NAME` with type `[1]WCHAR`.
    DeviceName: [1]WCHAR,
  };

  /// The `std.os.windows.MOUNTMGR_VOLUME_PATHS` struct in `std.os.windows`.
  pub const MOUNTMGR_VOLUME_PATHS = struct {

    /// Field of `std.os.windows.MOUNTMGR_VOLUME_PATHS` with type `ULONG`.
    MultiSzLength: ULONG,

    /// Field of `std.os.windows.MOUNTMGR_VOLUME_PATHS` with type `[1]WCHAR`.
    MultiSz: [1]WCHAR,
  };

  /// Use `std.os.windows.SRWLOCK_INIT` from `std.os.windows`. Defined as `SRWLOCK{}`.
  pub const SRWLOCK_INIT = SRWLOCK{};

  /// The `std.os.windows.SRWLOCK` struct in `std.os.windows`.
  pub const SRWLOCK = struct {

    /// Field of `std.os.windows.SRWLOCK` with type `?PVOID`. Defaults to `null`.
    Ptr: ?PVOID,
  };

  /// Use `std.os.windows.CONDITION_VARIABLE_INIT` from `std.os.windows`. Defined as `CONDITION_VARIABLE{}`.
  pub const CONDITION_VARIABLE_INIT = CONDITION_VARIABLE{};

  /// The `std.os.windows.CONDITION_VARIABLE` struct in `std.os.windows`.
  pub const CONDITION_VARIABLE = struct {

    /// Field of `std.os.windows.CONDITION_VARIABLE` with type `?PVOID`. Defaults to `null`.
    Ptr: ?PVOID,
  };

  /// Processor feature enumeration.
  pub const PF = enum {

    /// On a Pentium, a floating-point precision error can occur in rare circumstances.
    FLOATING_POINT_PRECISION_ERRATA,

    /// Floating-point operations are emulated using software emulator.
    /// This function returns a nonzero value if floating-point operations are emulated; otherwise, it returns zero.
    FLOATING_POINT_EMULATED,

    /// The atomic compare and exchange operation (cmpxchg) is available.
    COMPARE_EXCHANGE_DOUBLE,

    /// The MMX instruction set is available.
    MMX_INSTRUCTIONS_AVAILABLE,

    /// Use `.PPC_MOVEMEM_64BIT_OK` when a `std.os.windows.PF` value is expected.
    PPC_MOVEMEM_64BIT_OK,

    /// Use `.ALPHA_BYTE_INSTRUCTIONS` when a `std.os.windows.PF` value is expected.
    ALPHA_BYTE_INSTRUCTIONS,

    /// The SSE instruction set is available.
    XMMI_INSTRUCTIONS_AVAILABLE,

    /// The RDTSC instruction is available.
    RDTSC_INSTRUCTION_AVAILABLE,

    /// The processor is PAE-enabled.
    PAE_ENABLED,

    /// The SSE2 instruction set is available.
    XMMI64_INSTRUCTIONS_AVAILABLE,

    /// Use `.SSE_DAZ_MODE_AVAILABLE` when a `std.os.windows.PF` value is expected.
    SSE_DAZ_MODE_AVAILABLE,

    /// Data execution prevention is enabled.
    NX_ENABLED,

    /// The SSE3 instruction set is available.
    SSE3_INSTRUCTIONS_AVAILABLE,

    /// The atomic compare and exchange 128-bit operation (cmpxchg16b) is available.
    COMPARE_EXCHANGE128,

    /// The atomic compare 64 and exchange 128-bit operation (cmp8xchg16) is available.
    COMPARE64_EXCHANGE128,

    /// The processor channels are enabled.
    CHANNELS_ENABLED,

    /// The processor implements the XSAVI and XRSTOR instructions.
    XSAVE_ENABLED,

    /// The VFP/Neon: 32 x 64bit register bank is present.
    /// This flag has the same meaning as PF_ARM_VFP_EXTENDED_REGISTERS.
    ARM_VFP_32_REGISTERS_AVAILABLE,

    /// This ARM processor implements the ARM v8 NEON instruction set.
    ARM_NEON_INSTRUCTIONS_AVAILABLE,

    /// Second Level Address Translation is supported by the hardware.
    SECOND_LEVEL_ADDRESS_TRANSLATION,

    /// Virtualization is enabled in the firmware and made available by the operating system.
    VIRT_FIRMWARE_ENABLED,

    /// RDFSBASE, RDGSBASE, WRFSBASE, and WRGSBASE instructions are available.
    RDWRFSGBASE_AVAILABLE,

    /// _fastfail() is available.
    FASTFAIL_AVAILABLE,

    /// The divide instruction_available.
    ARM_DIVIDE_INSTRUCTION_AVAILABLE,

    /// The 64-bit load/store atomic instructions are available.
    ARM_64BIT_LOADSTORE_ATOMIC,

    /// The external cache is available.
    ARM_EXTERNAL_CACHE_AVAILABLE,

    /// The floating-point multiply-accumulate instruction is available.
    ARM_FMAC_INSTRUCTIONS_AVAILABLE,

    /// Use `.RDRAND_INSTRUCTION_AVAILABLE` when a `std.os.windows.PF` value is expected.
    RDRAND_INSTRUCTION_AVAILABLE,

    /// This ARM processor implements the ARM v8 instructions set.
    ARM_V8_INSTRUCTIONS_AVAILABLE,

    /// This ARM processor implements the ARM v8 extra cryptographic instructions (i.e., AES, SHA1 and SHA2).
    ARM_V8_CRYPTO_INSTRUCTIONS_AVAILABLE,

    /// This ARM processor implements the ARM v8 extra CRC32 instructions.
    ARM_V8_CRC32_INSTRUCTIONS_AVAILABLE,

    /// Use `.RDTSCP_INSTRUCTION_AVAILABLE` when a `std.os.windows.PF` value is expected.
    RDTSCP_INSTRUCTION_AVAILABLE,

    /// Use `.RDPID_INSTRUCTION_AVAILABLE` when a `std.os.windows.PF` value is expected.
    RDPID_INSTRUCTION_AVAILABLE,

    /// This ARM processor implements the ARM v8.1 atomic instructions (e.g., CAS, SWP).
    ARM_V81_ATOMIC_INSTRUCTIONS_AVAILABLE,

    /// Use `.MONITORX_INSTRUCTION_AVAILABLE` when a `std.os.windows.PF` value is expected.
    MONITORX_INSTRUCTION_AVAILABLE,

    /// The SSSE3 instruction set is available.
    SSSE3_INSTRUCTIONS_AVAILABLE,

    /// The SSE4_1 instruction set is available.
    SSE4_1_INSTRUCTIONS_AVAILABLE,

    /// The SSE4_2 instruction set is available.
    SSE4_2_INSTRUCTIONS_AVAILABLE,

    /// The AVX instruction set is available.
    AVX_INSTRUCTIONS_AVAILABLE,

    /// The AVX2 instruction set is available.
    AVX2_INSTRUCTIONS_AVAILABLE,

    /// The AVX512F instruction set is available.
    AVX512F_INSTRUCTIONS_AVAILABLE,

    /// Use `.ERMS_AVAILABLE` when a `std.os.windows.PF` value is expected.
    ERMS_AVAILABLE,

    /// This ARM processor implements the ARM v8.2 Dot Product (DP) instructions.
    ARM_V82_DP_INSTRUCTIONS_AVAILABLE,

    /// This ARM processor implements the ARM v8.3 JavaScript conversion (JSCVT) instructions.
    ARM_V83_JSCVT_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the Arm v8.3 LRCPC instructions (for example, LDAPR). Note that certain Arm v8.2 CPUs may optionally support the LRCPC instructions.
    ARM_V83_LRCPC_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE (Scalable Vector Extension) instructions (FEAT_SVE).
    ARM_SVE_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE2 instructions (FEAT_SVE2).
    ARM_SVE2_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE2.1 instructions (FEAT_SVE2p1).
    ARM_SVE2_1_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE AES instructions (FEAT_SVE_AES).
    ARM_SVE_AES_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE 128-bit polynomial multiply long instructions (FEAT_SVE_PMULL128).
    ARM_SVE_PMULL128_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE bit permute instructions (FEAT_SVE_BitPerm).
    ARM_SVE_BITPERM_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE BF16 (BFloat16) instructions (FEAT_BF16).
    ARM_SVE_BF16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE EBF16 (Extended BFloat16) instructions (FEAT_EBF16).
    ARM_SVE_EBF16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE B16B16 instructions (FEAT_SVE_B16B16).
    ARM_SVE_B16B16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE SHA-3 cryptographic instructions (FEAT_SVE_SHA3).
    ARM_SVE_SHA3_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE SM4 cryptographic instructions (FEAT_SVE_SM4).
    ARM_SVE_SM4_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE I8MM (Int8 matrix multiply) instructions (FEAT_I8MM).
    ARM_SVE_I8MM_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE F32MM (FP32 matrix multiply) instructions (FEAT_F32MM).
    ARM_SVE_F32MM_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE F64MM (FP64 matrix multiply) instructions (FEAT_F64MM).
    ARM_SVE_F64MM_INSTRUCTIONS_AVAILABLE,

    /// This x64 processor implements the BMI2 instruction set.
    BMI2_INSTRUCTIONS_AVAILABLE,

    /// This x64 processor implements the MOVDIR64B instruction.
    MOVDIR64B_INSTRUCTION_AVAILABLE,

    /// This Arm processor implements the LSE2 atomic instructions (FEAT_LSE2).
    ARM_LSE2_AVAILABLE,

    /// This Arm processor implements the SHA-3 cryptographic instructions (FEAT_SHA3).
    ARM_SHA3_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SHA-512 cryptographic instructions (FEAT_SHA512).
    ARM_SHA512_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the I8MM (Int8 matrix multiply) NEON instructions (FEAT_I8MM).
    ARM_V82_I8MM_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the FP16 (half-precision floating point) NEON instructions (FEAT_FP16).
    ARM_V82_FP16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the BF16 (BFloat16) NEON instructions (FEAT_BF16).
    ARM_V86_BF16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the EBF16 (Extended BFloat16) NEON instructions (FEAT_EBF16).
    ARM_V86_EBF16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME (Scalable Matrix Extension) instructions (FEAT_SME).
    ARM_SME_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME2 instructions (FEAT_SME2).
    ARM_SME2_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME2.1 instructions (FEAT_SME2p1).
    ARM_SME2_1_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME2.2 instructions (FEAT_SME2p2).
    ARM_SME2_2_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE AES instructions when in Streaming SVE mode (FEAT_SSVE_AES).
    ARM_SME_AES_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE bit permute instructions when in Streaming SVE mode (FEAT_SSVE_BitPerm).
    ARM_SME_SBITPERM_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE FMMLA (widening, 4-way, FP8 to FP16) instruction when in Streaming SVE mode (FEAT_SSVE_F8F16MM).
    ARM_SME_SF8MM4_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE FMMLA (widening, 8-way, FP8 to FP32) instruction when in Streaming SVE mode (FEAT_SSVE_F8F32MM).
    ARM_SME_SF8MM8_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE2 FP8DOT2 instructions when in Streaming SVE mode (FEAT_SSVE_FP8DOT2).
    ARM_SME_SF8DP2_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE2 FP8DOT4 instructions when in Streaming SVE mode (FEAT_SSVE_FP8DOT4).
    ARM_SME_SF8DP4_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SVE2 FP8FMA instructions when in Streaming SVE mode (FEAT_SSVE_FP8FMA).
    ARM_SME_SF8FMA_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME F8F32 instructions (FEAT_SME_F8F32).
    ARM_SME_F8F32_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME F8F16 instructions (FEAT_SME_F8F16).
    ARM_SME_F8F16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME F16F16 instructions (FEAT_SME_F16F16).
    ARM_SME_F16F16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME B16B16 instructions (FEAT_SME_B16B16).
    ARM_SME_B16B16_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME F64F64 instructions (FEAT_SME_F64F64).
    ARM_SME_F64F64_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME I16I64 instructions (FEAT_SME_I16I64).
    ARM_SME_I16I64_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements the SME LUTv2 instructions (FEAT_SME_LUTv2).
    ARM_SME_LUTv2_INSTRUCTIONS_AVAILABLE,

    /// This Arm processor implements SME FA64 (Full AArch64 instruction set when in Streaming SVE mode) (FEAT_SME_FA64).
    ARM_SME_FA64_INSTRUCTIONS_AVAILABLE,

    /// This x64 processor implements the UMONITOR instruction.
    UMONITOR_INSTRUCTION_AVAILABLE,
  };

  /// Use `std.os.windows.MAX_WOW64_SHARED_ENTRIES` from `std.os.windows`. Defined as `16`.
  pub const MAX_WOW64_SHARED_ENTRIES = 16;

  /// Use `std.os.windows.PROCESSOR_FEATURE_MAX` from `std.os.windows`. Defined as `64`.
  pub const PROCESSOR_FEATURE_MAX = 64;

  /// Use `std.os.windows.MAXIMUM_XSTATE_FEATURES` from `std.os.windows`. Defined as `64`.
  pub const MAXIMUM_XSTATE_FEATURES = 64;

  /// The `std.os.windows.KSYSTEM_TIME` struct in `std.os.windows`.
  pub const KSYSTEM_TIME = struct {

    /// Field of `std.os.windows.KSYSTEM_TIME` with type `ULONG`.
    LowPart: ULONG,

    /// Field of `std.os.windows.KSYSTEM_TIME` with type `LONG`.
    High1Time: LONG,

    /// Field of `std.os.windows.KSYSTEM_TIME` with type `LONG`.
    High2Time: LONG,
  };

  /// The `std.os.windows.NT_PRODUCT_TYPE` enum in `std.os.windows`.
  pub const NT_PRODUCT_TYPE = enum {

    /// Use `.NtProductWinNt` when a `std.os.windows.NT_PRODUCT_TYPE` value is expected.
    NtProductWinNt,

    /// Use `.NtProductLanManNt` when a `std.os.windows.NT_PRODUCT_TYPE` value is expected.
    NtProductLanManNt,

    /// Use `.NtProductServer` when a `std.os.windows.NT_PRODUCT_TYPE` value is expected.
    NtProductServer,
  };

  /// The `std.os.windows.ALTERNATIVE_ARCHITECTURE_TYPE` enum in `std.os.windows`.
  pub const ALTERNATIVE_ARCHITECTURE_TYPE = enum {

    /// Use `.StandardDesign` when a `std.os.windows.ALTERNATIVE_ARCHITECTURE_TYPE` value is expected.
    StandardDesign,

    /// Use `.NEC98x86` when a `std.os.windows.ALTERNATIVE_ARCHITECTURE_TYPE` value is expected.
    NEC98x86,

    /// Use `.EndAlternatives` when a `std.os.windows.ALTERNATIVE_ARCHITECTURE_TYPE` value is expected.
    EndAlternatives,
  };

  /// The `std.os.windows.XSTATE_FEATURE` struct in `std.os.windows`.
  pub const XSTATE_FEATURE = struct {

    /// Field of `std.os.windows.XSTATE_FEATURE` with type `ULONG`.
    Offset: ULONG,

    /// Field of `std.os.windows.XSTATE_FEATURE` with type `ULONG`.
    Size: ULONG,
  };

  /// The `std.os.windows.XSTATE_CONFIGURATION` struct in `std.os.windows`.
  pub const XSTATE_CONFIGURATION = struct {

    /// Field of `std.os.windows.XSTATE_CONFIGURATION` with type `ULONG64`.
    EnabledFeatures: ULONG64,

    /// Field of `std.os.windows.XSTATE_CONFIGURATION` with type `ULONG`.
    Size: ULONG,

    /// Field of `std.os.windows.XSTATE_CONFIGURATION` with type `ULONG`.
    OptimizedSave: ULONG,

    /// Field of `std.os.windows.XSTATE_CONFIGURATION` with type `[MAXIMUM_XSTATE_FEATURES]XSTATE_FEATURE`.
    Features: [MAXIMUM_XSTATE_FEATURES]XSTATE_FEATURE,
  };

  /// Shared Kernel User Data
  pub const KUSER_SHARED_DATA = struct {

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    TickCountLowDeprecated: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    TickCountMultiplier: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `KSYSTEM_TIME`.
    InterruptTime: KSYSTEM_TIME,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `KSYSTEM_TIME`.
    SystemTime: KSYSTEM_TIME,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `KSYSTEM_TIME`.
    TimeZoneBias: KSYSTEM_TIME,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `USHORT`.
    ImageNumberLow: USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `USHORT`.
    ImageNumberHigh: USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[260]WCHAR`.
    NtSystemRoot: [260]WCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    MaxStackTraceDepth: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    CryptoExponent: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    TimeZoneId: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    LargePageMinimum: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    AitSamplingValue: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    AppCompatFlag: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    RNGSeedVersion: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    GlobalValidationRunlevel: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LONG`.
    TimeZoneBiasStamp: LONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    NtBuildNumber: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `NT_PRODUCT_TYPE`.
    NtProductType: NT_PRODUCT_TYPE,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `BOOLEAN`.
    ProductTypeIsValid: BOOLEAN,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[1]BOOLEAN`.
    Reserved0: [1]BOOLEAN,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `USHORT`.
    NativeProcessorArchitecture: USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    NtMajorVersion: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    NtMinorVersion: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[PROCESSOR_FEATURE_MAX]BOOLEAN`.
    ProcessorFeatures: [PROCESSOR_FEATURE_MAX]BOOLEAN,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    Reserved1: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    Reserved3: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    TimeSlip: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ALTERNATIVE_ARCHITECTURE_TYPE`.
    AlternativeArchitecture: ALTERNATIVE_ARCHITECTURE_TYPE,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    BootId: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LARGE_INTEGER`.
    SystemExpirationDate: LARGE_INTEGER,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    SuiteMaskY: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `BOOLEAN`.
    KdDebuggerEnabled: BOOLEAN,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `USHORT`.
    CyclesPerYield: USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    ActiveConsoleId: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    DismountCount: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    ComPlusPackage: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    LastSystemRITEventTickCount: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    NumberOfPhysicalPages: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `BOOLEAN`.
    SafeBootMode: BOOLEAN,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[2]UCHAR`.
    Reserved12: [2]UCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[1]ULONG`.
    DataFlagsPad: [1]ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    TestRetInstruction: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LONGLONG`.
    QpcFrequency: LONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    SystemCall: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    Reserved2: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[2]ULONGLONG`.
    SystemCallPad: [2]ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    Cookie: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[1]ULONG`.
    CookiePad: [1]ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LONGLONG`.
    ConsoleSessionForegroundProcessId: LONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    TimeUpdateLock: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    BaselineSystemTimeQpc: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    BaselineInterruptTimeQpc: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    QpcSystemTimeIncrement: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    QpcInterruptTimeIncrement: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `UCHAR`.
    QpcSystemTimeIncrementShift: UCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `UCHAR`.
    QpcInterruptTimeIncrementShift: UCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `USHORT`.
    UnparkedProcessorCount: USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[4]ULONG`.
    EnclaveFeatureMask: [4]ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    TelemetryCoverageRound: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `[16]USHORT`.
    UserModeGlobalLogger: [16]USHORT,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    ImageFileExecutionOptions: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    LangGenerationCount: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    Reserved4: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    InterruptTimeBias: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONGLONG`.
    QpcBias: ULONGLONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    ActiveProcessorCount: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `UCHAR`.
    ActiveGroupCount: UCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `UCHAR`.
    Reserved9: UCHAR,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LARGE_INTEGER`.
    TimeZoneBiasEffectiveStart: LARGE_INTEGER,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `LARGE_INTEGER`.
    TimeZoneBiasEffectiveEnd: LARGE_INTEGER,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `XSTATE_CONFIGURATION`.
    XState: XSTATE_CONFIGURATION,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `KSYSTEM_TIME`.
    FeatureConfigurationChangeStamp: KSYSTEM_TIME,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG`.
    Spare: ULONG,

    /// Field of `std.os.windows.KUSER_SHARED_DATA` with type `ULONG64`.
    UserPointerAuthMask: ULONG64,
  };

  /// Read-only user-mode address for the shared data.
  /// https://www.geoffchappell.com/studies/windows/km/ntoskrnl/inc/api/ntexapi_x/kuser_shared_data/index.htm
  /// https://msrc-blog.microsoft.com/2022/04/05/randomizing-the-kuser_shared_data-structure-on-windows/
  pub const SharedUserData: *const KUSER_SHARED_DATA = @ptrFromInt(0x7FFE0000);

  /// Call `std.os.windows.IsProcessorFeaturePresent(feature: PF)`. The result type is `bool`.
  pub fn IsProcessorFeaturePresent(feature: PF) bool { unreachable; }

  /// The `std.os.windows.KERNEL_USER_TIMES` struct in `std.os.windows`.
  pub const KERNEL_USER_TIMES = struct {

    /// Field of `std.os.windows.KERNEL_USER_TIMES` with type `LARGE_INTEGER`.
    CreationTime: LARGE_INTEGER,

    /// Field of `std.os.windows.KERNEL_USER_TIMES` with type `LARGE_INTEGER`.
    ExitTime: LARGE_INTEGER,

    /// Field of `std.os.windows.KERNEL_USER_TIMES` with type `LARGE_INTEGER`.
    KernelTime: LARGE_INTEGER,

    /// Field of `std.os.windows.KERNEL_USER_TIMES` with type `LARGE_INTEGER`.
    UserTime: LARGE_INTEGER,
  };

  /// Call `std.os.windows.wtf8ToWtf16Le(wtf16le: []u16, wtf8: []const u8)`. The result type is `error{ BadPathName, NameTooLong }!usize`.
  pub fn wtf8ToWtf16Le(wtf16le: []u16, wtf8: []const u8) error{ BadPathName, NameTooLong }!usize { unreachable; }

  /// Returns the path to the system directory, typically "C:\\WINDOWS\\System32".
  ///
  /// Equivalent to `GetSystemDirectoryW` in kernel32.
  pub fn getSystemDirectoryWtf16Le() [:0]const u16 { unreachable; }
};
