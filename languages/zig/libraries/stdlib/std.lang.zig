const std = @import("std");

/// Types and values provided by the Zig language.
pub const lang = struct {

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const StackTrace = struct {

    /// Field of `std.lang.StackTrace` with type `usize`.
    index: usize,

    /// Field of `std.lang.StackTrace` with type `[]usize`.
    instruction_addresses: []usize,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const GlobalLinkage = enum {

    /// Use `.strong` when a `std.lang.GlobalLinkage` value is expected.
    strong,

    /// Use `.weak` when a `std.lang.GlobalLinkage` value is expected.
    weak,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const SymbolVisibility = enum {

    /// Use `.default` when a `std.lang.SymbolVisibility` value is expected.
    default,

    /// Use `.hidden` when a `std.lang.SymbolVisibility` value is expected.
    hidden,

    /// Use `.protected` when a `std.lang.SymbolVisibility` value is expected.
    protected,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const AtomicOrder = enum {

    /// Use `.unordered` when a `std.lang.AtomicOrder` value is expected.
    unordered,

    /// Use `.monotonic` when a `std.lang.AtomicOrder` value is expected.
    monotonic,

    /// Use `.acquire` when a `std.lang.AtomicOrder` value is expected.
    acquire,

    /// Use `.release` when a `std.lang.AtomicOrder` value is expected.
    release,

    /// Use `.acq_rel` when a `std.lang.AtomicOrder` value is expected.
    acq_rel,

    /// Use `.seq_cst` when a `std.lang.AtomicOrder` value is expected.
    seq_cst,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const ReduceOp = enum {

    /// Use `.And` when a `std.lang.ReduceOp` value is expected.
    And,

    /// Use `.Or` when a `std.lang.ReduceOp` value is expected.
    Or,

    /// Use `.Xor` when a `std.lang.ReduceOp` value is expected.
    Xor,

    /// Use `.Min` when a `std.lang.ReduceOp` value is expected.
    Min,

    /// Use `.Max` when a `std.lang.ReduceOp` value is expected.
    Max,

    /// Use `.Add` when a `std.lang.ReduceOp` value is expected.
    Add,

    /// Use `.Mul` when a `std.lang.ReduceOp` value is expected.
    Mul,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const AtomicRmwOp = enum {

    /// Exchange - store the operand unmodified.
    /// Supports enums, integers, and floats.
    Xchg,

    /// Add operand to existing value.
    /// Supports integers and floats.
    /// For integers, two's complement wraparound applies.
    Add,

    /// Subtract operand from existing value.
    /// Supports integers and floats.
    /// For integers, two's complement wraparound applies.
    Sub,

    /// Perform bitwise AND on existing value with operand.
    /// Supports integers.
    And,

    /// Perform bitwise NAND on existing value with operand.
    /// Supports integers.
    Nand,

    /// Perform bitwise OR on existing value with operand.
    /// Supports integers.
    Or,

    /// Perform bitwise XOR on existing value with operand.
    /// Supports integers.
    Xor,

    /// Store operand if it is larger than the existing value.
    /// Supports integers and floats.
    Max,

    /// Store operand if it is smaller than the existing value.
    /// Supports integers and floats.
    Min,
  };

  /// The code model puts constraints on the location of symbols and the size of code and data.
  /// The selection of a code model is a trade off on speed and restrictions that needs to be selected on a per application basis to meet its requirements.
  /// A slightly more detailed explanation can be found in (for example) the [System V Application Binary Interface (x86_64)](https://github.com/hjl-tools/x86-psABI/wiki/x86-64-psABI-1.0.pdf) 3.5.1.
  ///
  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const CodeModel = enum {

    /// Use `.default` when a `std.lang.CodeModel` value is expected.
    default,

    /// Use `.extreme` when a `std.lang.CodeModel` value is expected.
    extreme,

    /// Use `.kernel` when a `std.lang.CodeModel` value is expected.
    kernel,

    /// Use `.large` when a `std.lang.CodeModel` value is expected.
    large,

    /// Use `.medany` when a `std.lang.CodeModel` value is expected.
    medany,

    /// Use `.medium` when a `std.lang.CodeModel` value is expected.
    medium,

    /// Use `.medlow` when a `std.lang.CodeModel` value is expected.
    medlow,

    /// Use `.medmid` when a `std.lang.CodeModel` value is expected.
    medmid,

    /// Use `.normal` when a `std.lang.CodeModel` value is expected.
    normal,

    /// Use `.small` when a `std.lang.CodeModel` value is expected.
    small,

    /// Use `.tiny` when a `std.lang.CodeModel` value is expected.
    tiny,
  };

  /// Deprecated, to be removed after 0.18.0
  pub const OptimizeMode = Optimize;

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const Optimize = enum {

    /// Safety checks enabled. Optimize for bug detection, accurate debug info,
    /// and compilation speed (in that order).
    debug,

    /// Safety checks enabled. Optimize for runtime performance.
    safe,

    /// Safety checks disabled. Optimize for runtime performance.
    fast,

    /// Safety checks disabled. Optimize for machine code size, then runtime performance.
    small,

    /// Deprecated, to be removed after 0.18.0
    pub const Debug: @This() = .debug;

    /// Deprecated, to be removed after 0.18.0
    pub const ReleaseSafe: @This() = .safe;

    /// Deprecated, to be removed after 0.18.0
    pub const ReleaseFast: @This() = .fast;

    /// Deprecated, to be removed after 0.18.0
    pub const ReleaseSmall: @This() = .small;

    /// Deprecated, to be removed after 0.18.0
    pub fn fromString(s: []const u8) ?@This() { unreachable; }

    /// Returns whether illegal behavior safety checks are enabled based on the
    /// provided optimization mode.
    pub fn runtimeSafety(o: @This()) bool { unreachable; }
  };

  /// The calling convention of a function defines how arguments and return values are passed, as well
  /// as any other requirements which callers and callees must respect, such as register preservation
  /// and stack alignment.
  ///
  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const CallingConvention = union {

    /// Use `std.lang.CallingConvention.Tag` from `std.lang.CallingConvention`. Defined as `@typeInfo(CallingConvention).@"union".tag_type.?`.
    pub const Tag = @typeInfo(CallingConvention).@"union".tag_type.?;

    /// This is an alias for the default C calling convention for this target.
    /// Functions marked as `extern` or `export` are given this calling convention by default.
    pub const c = builtin.target.cCallingConvention().?;

    /// Use `std.lang.CallingConvention.winapi` from `std.lang.CallingConvention`. See `lang.zig` for the target-specific definition.
    pub const winapi: CallingConvention = undefined;

    /// Use `std.lang.CallingConvention.kernel` from `std.lang.CallingConvention`. See `lang.zig` for the target-specific definition.
    pub const kernel: CallingConvention = undefined;

    /// The default Zig calling convention when neither `export` nor `inline` is specified.
    /// This calling convention makes no guarantees about stack alignment, registers, etc.
    /// It can only be used within this Zig compilation unit.
    auto,

    /// The calling convention of a function that can be called with `async` syntax. An `async` call
    /// of a runtime-known function must target a function with this calling convention.
    /// Comptime-known functions with other calling conventions may be coerced to this one.
    async,

    /// Functions with this calling convention have no prologue or epilogue, making the function
    /// uncallable in regular Zig code. This can be useful when integrating with assembly.
    naked,

    /// Use `.x86_64_sysv` when a `std.lang.CallingConvention` value is expected.
    x86_64_sysv,

    /// Use `.x86_64_x32` when a `std.lang.CallingConvention` value is expected.
    x86_64_x32,

    /// Use `.x86_64_win` when a `std.lang.CallingConvention` value is expected.
    x86_64_win,

    /// Use `.x86_64_regcall_v3_sysv` when a `std.lang.CallingConvention` value is expected.
    x86_64_regcall_v3_sysv,

    /// Use `.x86_64_regcall_v4_win` when a `std.lang.CallingConvention` value is expected.
    x86_64_regcall_v4_win,

    /// Use `.x86_64_vectorcall` when a `std.lang.CallingConvention` value is expected.
    x86_64_vectorcall,

    /// Use `.x86_64_interrupt` when a `std.lang.CallingConvention` value is expected.
    x86_64_interrupt,

    /// Use `.x86_64_preserve_none` when a `std.lang.CallingConvention` value is expected.
    x86_64_preserve_none,

    /// Use `.x86_sysv` when a `std.lang.CallingConvention` value is expected.
    x86_sysv,

    /// Use `.x86_win` when a `std.lang.CallingConvention` value is expected.
    x86_win,

    /// Use `.x86_mingw` when a `std.lang.CallingConvention` value is expected.
    x86_mingw,

    /// Use `.x86_stdcall` when a `std.lang.CallingConvention` value is expected.
    x86_stdcall,

    /// Use `.x86_fastcall` when a `std.lang.CallingConvention` value is expected.
    x86_fastcall,

    /// Use `.x86_thiscall` when a `std.lang.CallingConvention` value is expected.
    x86_thiscall,

    /// Use `.x86_thiscall_mingw` when a `std.lang.CallingConvention` value is expected.
    x86_thiscall_mingw,

    /// Use `.x86_regcall_v3` when a `std.lang.CallingConvention` value is expected.
    x86_regcall_v3,

    /// Use `.x86_regcall_v4_win` when a `std.lang.CallingConvention` value is expected.
    x86_regcall_v4_win,

    /// Use `.x86_vectorcall` when a `std.lang.CallingConvention` value is expected.
    x86_vectorcall,

    /// Use `.x86_interrupt` when a `std.lang.CallingConvention` value is expected.
    x86_interrupt,

    /// Use `.x86_16_cdecl` when a `std.lang.CallingConvention` value is expected.
    x86_16_cdecl,

    /// Use `.x86_16_stdcall` when a `std.lang.CallingConvention` value is expected.
    x86_16_stdcall,

    /// Use `.x86_16_regparmcall` when a `std.lang.CallingConvention` value is expected.
    x86_16_regparmcall,

    /// Use `.x86_16_interrupt` when a `std.lang.CallingConvention` value is expected.
    x86_16_interrupt,

    /// Use `.aarch64_aapcs` when a `std.lang.CallingConvention` value is expected.
    aarch64_aapcs,

    /// Use `.aarch64_aapcs_darwin` when a `std.lang.CallingConvention` value is expected.
    aarch64_aapcs_darwin,

    /// Use `.aarch64_aapcs_win` when a `std.lang.CallingConvention` value is expected.
    aarch64_aapcs_win,

    /// Use `.aarch64_vfabi` when a `std.lang.CallingConvention` value is expected.
    aarch64_vfabi,

    /// Use `.aarch64_vfabi_sve` when a `std.lang.CallingConvention` value is expected.
    aarch64_vfabi_sve,

    /// Use `.aarch64_preserve_none` when a `std.lang.CallingConvention` value is expected.
    aarch64_preserve_none,

    /// The standard `alpha` calling convention.
    alpha_osf,

    /// ARM Architecture Procedure Call Standard
    arm_aapcs,

    /// ARM Architecture Procedure Call Standard Vector Floating-Point
    arm_aapcs_vfp,

    /// Use `.arm_interrupt` when a `std.lang.CallingConvention` value is expected.
    arm_interrupt,

    /// Use `.mips64_n64` when a `std.lang.CallingConvention` value is expected.
    mips64_n64,

    /// Use `.mips64_n32` when a `std.lang.CallingConvention` value is expected.
    mips64_n32,

    /// Use `.mips64_interrupt` when a `std.lang.CallingConvention` value is expected.
    mips64_interrupt,

    /// Use `.mips_o32` when a `std.lang.CallingConvention` value is expected.
    mips_o32,

    /// Use `.mips_interrupt` when a `std.lang.CallingConvention` value is expected.
    mips_interrupt,

    /// Use `.riscv64_lp64` when a `std.lang.CallingConvention` value is expected.
    riscv64_lp64,

    /// Use `.riscv64_lp64_v` when a `std.lang.CallingConvention` value is expected.
    riscv64_lp64_v,

    /// Use `.riscv64_interrupt` when a `std.lang.CallingConvention` value is expected.
    riscv64_interrupt,

    /// Use `.riscv32_ilp32` when a `std.lang.CallingConvention` value is expected.
    riscv32_ilp32,

    /// Use `.riscv32_ilp32_v` when a `std.lang.CallingConvention` value is expected.
    riscv32_ilp32_v,

    /// Use `.riscv32_interrupt` when a `std.lang.CallingConvention` value is expected.
    riscv32_interrupt,

    /// Use `.sparc64_sysv` when a `std.lang.CallingConvention` value is expected.
    sparc64_sysv,

    /// Use `.sparc_sysv` when a `std.lang.CallingConvention` value is expected.
    sparc_sysv,

    /// Use `.powerpc64_elf` when a `std.lang.CallingConvention` value is expected.
    powerpc64_elf,

    /// Use `.powerpc64_elf_altivec` when a `std.lang.CallingConvention` value is expected.
    powerpc64_elf_altivec,

    /// Use `.powerpc64_elf_v2` when a `std.lang.CallingConvention` value is expected.
    powerpc64_elf_v2,

    /// Use `.powerpc_sysv` when a `std.lang.CallingConvention` value is expected.
    powerpc_sysv,

    /// Use `.powerpc_sysv_altivec` when a `std.lang.CallingConvention` value is expected.
    powerpc_sysv_altivec,

    /// Use `.powerpc_aix` when a `std.lang.CallingConvention` value is expected.
    powerpc_aix,

    /// Use `.powerpc_aix_altivec` when a `std.lang.CallingConvention` value is expected.
    powerpc_aix_altivec,

    /// The standard `wasm32` and `wasm64` calling convention, as specified in the WebAssembly Tool Conventions.
    wasm_mvp,

    /// The standard `arc`/`arceb` calling convention.
    arc_sysv,

    /// Use `.arc_interrupt` when a `std.lang.CallingConvention` value is expected.
    arc_interrupt,

    /// Use `.avr_gnu` when a `std.lang.CallingConvention` value is expected.
    avr_gnu,

    /// Use `.avr_builtin` when a `std.lang.CallingConvention` value is expected.
    avr_builtin,

    /// Use `.avr_signal` when a `std.lang.CallingConvention` value is expected.
    avr_signal,

    /// Use `.avr_interrupt` when a `std.lang.CallingConvention` value is expected.
    avr_interrupt,

    /// The standard `bpfel`/`bpfeb` calling convention.
    bpf_std,

    /// Use `.csky_sysv` when a `std.lang.CallingConvention` value is expected.
    csky_sysv,

    /// Use `.csky_interrupt` when a `std.lang.CallingConvention` value is expected.
    csky_interrupt,

    /// Use `.hexagon_sysv` when a `std.lang.CallingConvention` value is expected.
    hexagon_sysv,

    /// Use `.hexagon_sysv_hvx` when a `std.lang.CallingConvention` value is expected.
    hexagon_sysv_hvx,

    /// The standard `hppa` calling convention.
    hppa_elf,

    /// The standard `hppa64` calling convention.
    hppa64_elf,

    /// Use `.kvx_lp64` when a `std.lang.CallingConvention` value is expected.
    kvx_lp64,

    /// Use `.kvx_ilp32` when a `std.lang.CallingConvention` value is expected.
    kvx_ilp32,

    /// The standard `lanai` calling convention.
    lanai_sysv,

    /// The standard `loongarch64` calling convention.
    loongarch64_lp64,

    /// The standard `loongarch32` calling convention.
    loongarch32_ilp32,

    /// Use `.m68k_sysv` when a `std.lang.CallingConvention` value is expected.
    m68k_sysv,

    /// Use `.m68k_gnu` when a `std.lang.CallingConvention` value is expected.
    m68k_gnu,

    /// Use `.m68k_rtd` when a `std.lang.CallingConvention` value is expected.
    m68k_rtd,

    /// Use `.m68k_interrupt` when a `std.lang.CallingConvention` value is expected.
    m68k_interrupt,

    /// Use `.m88k_sysv` when a `std.lang.CallingConvention` value is expected.
    m88k_sysv,

    /// The standard `microblaze`/`microblazeel` calling convention.
    microblaze_std,

    /// Use `.microblaze_interrupt` when a `std.lang.CallingConvention` value is expected.
    microblaze_interrupt,

    /// The standard `msp430` calling convention.
    msp430_eabi,

    /// Use `.msp430_interrupt` when a `std.lang.CallingConvention` value is expected.
    msp430_interrupt,

    /// The standard `or1k` calling convention.
    or1k_sysv,

    /// The standard `propeller` calling convention.
    propeller_sysv,

    /// Use `.s390x_sysv` when a `std.lang.CallingConvention` value is expected.
    s390x_sysv,

    /// Use `.s390x_sysv_vx` when a `std.lang.CallingConvention` value is expected.
    s390x_sysv_vx,

    /// Use `.sh_gnu` when a `std.lang.CallingConvention` value is expected.
    sh_gnu,

    /// Use `.sh_renesas` when a `std.lang.CallingConvention` value is expected.
    sh_renesas,

    /// Use `.sh_interrupt` when a `std.lang.CallingConvention` value is expected.
    sh_interrupt,

    /// The standard `ve` calling convention.
    ve_sysv,

    /// Use `.xcore_xs1` when a `std.lang.CallingConvention` value is expected.
    xcore_xs1,

    /// Use `.xcore_xs2` when a `std.lang.CallingConvention` value is expected.
    xcore_xs2,

    /// Use `.xtensa_call0` when a `std.lang.CallingConvention` value is expected.
    xtensa_call0,

    /// Use `.xtensa_windowed` when a `std.lang.CallingConvention` value is expected.
    xtensa_windowed,

    /// Use `.amdgcn_device` when a `std.lang.CallingConvention` value is expected.
    amdgcn_device,

    /// Use `.amdgcn_kernel` when a `std.lang.CallingConvention` value is expected.
    amdgcn_kernel,

    /// Use `.amdgcn_cs` when a `std.lang.CallingConvention` value is expected.
    amdgcn_cs,

    /// Use `.nvptx_device` when a `std.lang.CallingConvention` value is expected.
    nvptx_device,

    /// Use `.nvptx_kernel` when a `std.lang.CallingConvention` value is expected.
    nvptx_kernel,

    /// Use `.spirv_device` when a `std.lang.CallingConvention` value is expected.
    spirv_device,

    /// Use `.spirv_vertex` when a `std.lang.CallingConvention` value is expected.
    spirv_vertex,

    /// Use `.spirv_kernel` when a `std.lang.CallingConvention` value is expected.
    spirv_kernel,

    /// Use `.spirv_fragment` when a `std.lang.CallingConvention` value is expected.
    spirv_fragment,

    /// Use `.spirv_task` when a `std.lang.CallingConvention` value is expected.
    spirv_task,

    /// Use `.spirv_mesh` when a `std.lang.CallingConvention` value is expected.
    spirv_mesh,

    /// Use `.ez80_cet` when a `std.lang.CallingConvention` value is expected.
    ez80_cet,

    /// Use `.ez80_tiflags` when a `std.lang.CallingConvention` value is expected.
    ez80_tiflags,

    /// Use `.spork8` when a `std.lang.CallingConvention` value is expected.
    spork8,

    /// Options shared across most calling conventions.
    pub const CommonOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,
    };

    /// Options for x86 calling conventions which support the regparm attribute to pass some
    /// arguments in registers.
    pub const X86RegparmOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// The number of arguments to pass in registers before passing the remaining arguments
      /// according to the calling convention.
      /// Equivalent to `__attribute__((regparm(x)))` in Clang and GCC.
      register_params: u2,
    };

    /// Options for the `arc_interrupt` calling convention.
    pub const ArcInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// The kind of interrupt being received.
      type: InterruptType,

      /// The `std.lang.CallingConvention.ArcInterruptOptions.InterruptType` enum in `std.lang.CallingConvention.ArcInterruptOptions`.
      pub const InterruptType = enum {

        /// Use `.ilink1` when a `std.lang.CallingConvention.ArcInterruptOptions.InterruptType` value is expected.
        ilink1,

        /// Use `.ilink2` when a `std.lang.CallingConvention.ArcInterruptOptions.InterruptType` value is expected.
        ilink2,

        /// Use `.ilink` when a `std.lang.CallingConvention.ArcInterruptOptions.InterruptType` value is expected.
        ilink,

        /// Use `.firq` when a `std.lang.CallingConvention.ArcInterruptOptions.InterruptType` value is expected.
        firq,
      };
    };

    /// Options for the `arm_interrupt` calling convention.
    pub const ArmInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// The kind of interrupt being received.
      type: InterruptType,

      /// The `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` enum in `std.lang.CallingConvention.ArmInterruptOptions`.
      pub const InterruptType = enum {

        /// Use `.generic` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        generic,

        /// Use `.irq` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        irq,

        /// Use `.fiq` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        fiq,

        /// Use `.swi` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        swi,

        /// Use `.abort` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        abort,

        /// Use `.undef` when a `std.lang.CallingConvention.ArmInterruptOptions.InterruptType` value is expected.
        undef,
      };
    };

    /// Options for the `microblaze_interrupt` calling convention.
    pub const MicroblazeInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// Field of `std.lang.CallingConvention.MicroblazeInterruptOptions` with type `InterruptType`. Defaults to `.regular`.
      type: InterruptType,

      /// The `std.lang.CallingConvention.MicroblazeInterruptOptions.InterruptType` enum in `std.lang.CallingConvention.MicroblazeInterruptOptions`.
      pub const InterruptType = enum {

        /// User exception; return with `rtsd`.
        user,

        /// Regular interrupt; return with `rtid`.
        regular,

        /// Fast interrupt; return with `rtid`.
        fast,

        /// Software breakpoint; return with `rtbd`.
        breakpoint,
      };
    };

    /// Options for the `mips_interrupt` and `mips64_interrupt` calling conventions.
    pub const MipsInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// The interrupt mode.
      mode: InterruptMode,

      /// The `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` enum in `std.lang.CallingConvention.MipsInterruptOptions`.
      pub const InterruptMode = enum {

        /// Use `.eic` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        eic,

        /// Use `.sw0` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        sw0,

        /// Use `.sw1` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        sw1,

        /// Use `.hw0` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw0,

        /// Use `.hw1` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw1,

        /// Use `.hw2` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw2,

        /// Use `.hw3` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw3,

        /// Use `.hw4` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw4,

        /// Use `.hw5` when a `std.lang.CallingConvention.MipsInterruptOptions.InterruptMode` value is expected.
        hw5,
      };
    };

    /// Options for the `riscv32_interrupt` and `riscv64_interrupt` calling conventions.
    pub const RiscvInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// The privilege mode.
      mode: PrivilegeMode,

      /// The `std.lang.CallingConvention.RiscvInterruptOptions.PrivilegeMode` enum in `std.lang.CallingConvention.RiscvInterruptOptions`.
      pub const PrivilegeMode = enum {

        /// Use `.supervisor` when a `std.lang.CallingConvention.RiscvInterruptOptions.PrivilegeMode` value is expected.
        supervisor,

        /// Use `.machine` when a `std.lang.CallingConvention.RiscvInterruptOptions.PrivilegeMode` value is expected.
        machine,
      };
    };

    /// Options for the `sh_interrupt` calling convention.
    pub const ShInterruptOptions = struct {

      /// The boundary the stack is aligned to when the function is called.
      /// `null` means the default for this calling convention.
      incoming_stack_alignment: ?u64,

      /// Field of `std.lang.CallingConvention.ShInterruptOptions` with type `SaveBehavior`. Defaults to `.full`.
      save: SaveBehavior,

      /// The `std.lang.CallingConvention.ShInterruptOptions.SaveBehavior` enum in `std.lang.CallingConvention.ShInterruptOptions`.
      pub const SaveBehavior = enum {

        /// Save only fpscr (if applicable).
        fpscr,

        /// Save only high-numbered registers, i.e. r0 through r7 are *not* saved.
        high,

        /// Save all registers normally.
        full,

        /// Save all registers using the CPU's fast register bank.
        bank,
      };
    };

    /// The `std.lang.CallingConvention.SpirvKernelOptions` struct in `std.lang.CallingConvention`.
    pub const SpirvKernelOptions = struct {

      /// Field of `std.lang.CallingConvention.SpirvKernelOptions` with type `u32`.
      x: u32,

      /// Field of `std.lang.CallingConvention.SpirvKernelOptions` with type `u32`.
      y: u32,

      /// Field of `std.lang.CallingConvention.SpirvKernelOptions` with type `u32`.
      z: u32,
    };

    /// The `std.lang.CallingConvention.SpirvFragmentOptions` struct in `std.lang.CallingConvention`.
    pub const SpirvFragmentOptions = struct {

      /// The `std.lang.CallingConvention.SpirvFragmentOptions.DepthAssumption` enum in `std.lang.CallingConvention.SpirvFragmentOptions`.
      pub const DepthAssumption = enum {

        /// Use `.none` when a `std.lang.CallingConvention.SpirvFragmentOptions.DepthAssumption` value is expected.
        none,

        /// Use `.greater` when a `std.lang.CallingConvention.SpirvFragmentOptions.DepthAssumption` value is expected.
        greater,

        /// Use `.less` when a `std.lang.CallingConvention.SpirvFragmentOptions.DepthAssumption` value is expected.
        less,

        /// Use `.unchanged` when a `std.lang.CallingConvention.SpirvFragmentOptions.DepthAssumption` value is expected.
        unchanged,
      };

      /// Field of `std.lang.CallingConvention.SpirvFragmentOptions` with type `bool`. Defaults to `false`.
      pixel_centered_integer: bool,

      /// Field of `std.lang.CallingConvention.SpirvFragmentOptions` with type `DepthAssumption`. Defaults to `.none`.
      depth_assumption: DepthAssumption,
    };

    /// The `std.lang.CallingConvention.SpirvMeshOptions` struct in `std.lang.CallingConvention`.
    pub const SpirvMeshOptions = struct {

      /// The `std.lang.CallingConvention.SpirvMeshOptions.StageOutput` enum in `std.lang.CallingConvention.SpirvMeshOptions`.
      pub const StageOutput = enum {

        /// Use `.output_points` when a `std.lang.CallingConvention.SpirvMeshOptions.StageOutput` value is expected.
        output_points,

        /// Use `.output_lines` when a `std.lang.CallingConvention.SpirvMeshOptions.StageOutput` value is expected.
        output_lines,

        /// Use `.output_triangles` when a `std.lang.CallingConvention.SpirvMeshOptions.StageOutput` value is expected.
        output_triangles,
      };

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `StageOutput`. Defaults to `.output_triangles`.
      stage_output: StageOutput,

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `u32`. Defaults to `1`.
      max_primitives: u32,

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `u32`. Defaults to `3`.
      max_vertices: u32,

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `u32`.
      x: u32,

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `u32`.
      y: u32,

      /// Field of `std.lang.CallingConvention.SpirvMeshOptions` with type `u32`.
      z: u32,
    };

    /// Returns the array of `std.Target.Cpu.Arch` to which this `CallingConvention` applies.
    /// Asserts that `cc` is not `.auto`, `.@"async"`, `.naked`, or `.@"inline"`.
    pub fn archs(cc: CallingConvention) []const std.Target.Cpu.Arch { unreachable; }

    /// Call `std.lang.CallingConvention.eql(a: CallingConvention, b: CallingConvention)`. The result type is `bool`.
    pub fn eql(a: CallingConvention, b: CallingConvention) bool { unreachable; }

    /// Call `std.lang.CallingConvention.withStackAlign(cc: CallingConvention, incoming_stack_alignment: u64)`. The result type is `CallingConvention`.
    pub fn withStackAlign(cc: CallingConvention, incoming_stack_alignment: u64) CallingConvention { unreachable; }
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const AddressSpace = enum {

    /// Use `.generic` when a `std.lang.AddressSpace` value is expected.
    generic,

    /// Use `.gs` when a `std.lang.AddressSpace` value is expected.
    gs,

    /// Use `.fs` when a `std.lang.AddressSpace` value is expected.
    fs,

    /// Use `.ss` when a `std.lang.AddressSpace` value is expected.
    ss,

    /// Allows addressing the entire address space by storing both segment and offset.
    far,

    /// Use `.global` when a `std.lang.AddressSpace` value is expected.
    global,

    /// Use `.constant` when a `std.lang.AddressSpace` value is expected.
    constant,

    /// Use `.param` when a `std.lang.AddressSpace` value is expected.
    param,

    /// Use `.shared` when a `std.lang.AddressSpace` value is expected.
    shared,

    /// Use `.local` when a `std.lang.AddressSpace` value is expected.
    local,

    /// Use `.private` when a `std.lang.AddressSpace` value is expected.
    private,

    /// Use `.input` when a `std.lang.AddressSpace` value is expected.
    input,

    /// Use `.output` when a `std.lang.AddressSpace` value is expected.
    output,

    /// Use `.uniform` when a `std.lang.AddressSpace` value is expected.
    uniform,

    /// Use `.push_constant` when a `std.lang.AddressSpace` value is expected.
    push_constant,

    /// Use `.storage_buffer` when a `std.lang.AddressSpace` value is expected.
    storage_buffer,

    /// Use `.physical_storage_buffer` when a `std.lang.AddressSpace` value is expected.
    physical_storage_buffer,

    /// Use `.flash` when a `std.lang.AddressSpace` value is expected.
    flash,

    /// Use `.flash1` when a `std.lang.AddressSpace` value is expected.
    flash1,

    /// Use `.flash2` when a `std.lang.AddressSpace` value is expected.
    flash2,

    /// Use `.flash3` when a `std.lang.AddressSpace` value is expected.
    flash3,

    /// Use `.flash4` when a `std.lang.AddressSpace` value is expected.
    flash4,

    /// Use `.flash5` when a `std.lang.AddressSpace` value is expected.
    flash5,

    /// This address space only addresses the cog-local ram.
    cog,

    /// This address space only addresses shared hub ram.
    hub,

    /// This address space only addresses the "lookup" ram
    lut,

    /// Use `.externref` when a `std.lang.AddressSpace` value is expected.
    externref,

    /// Use `.funcref` when a `std.lang.AddressSpace` value is expected.
    funcref,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const SourceLocation = struct {

    /// The name chosen when compiling. Not a file path.
    module: [:0]const u8,

    /// Relative to the root directory of its module.
    file: [:0]const u8,

    /// Field of `std.lang.SourceLocation` with type `[:0]const u8`.
    fn_name: [:0]const u8,

    /// Field of `std.lang.SourceLocation` with type `u32`.
    line: u32,

    /// Field of `std.lang.SourceLocation` with type `u32`.
    column: u32,
  };

  /// Use `std.lang.TypeId` from `std.lang`. Defined as `std.meta.Tag(Type)`.
  pub const TypeId = std.meta.Tag(Type);

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const Type = union {

    /// Use `.type` when a `std.lang.Type` value is expected.
    type,

    /// Use `.void` when a `std.lang.Type` value is expected.
    void,

    /// Use `.bool` when a `std.lang.Type` value is expected.
    bool,

    /// Use `.noreturn` when a `std.lang.Type` value is expected.
    noreturn,

    /// Use `.int` when a `std.lang.Type` value is expected.
    int,

    /// Use `.float` when a `std.lang.Type` value is expected.
    float,

    /// Use `.pointer` when a `std.lang.Type` value is expected.
    pointer,

    /// Use `.array` when a `std.lang.Type` value is expected.
    array,

    /// Use `.comptime_float` when a `std.lang.Type` value is expected.
    comptime_float,

    /// Use `.comptime_int` when a `std.lang.Type` value is expected.
    comptime_int,

    /// Use `.undefined` when a `std.lang.Type` value is expected.
    undefined,

    /// Use `.null` when a `std.lang.Type` value is expected.
    null,

    /// Use `.optional` when a `std.lang.Type` value is expected.
    optional,

    /// Use `.error_union` when a `std.lang.Type` value is expected.
    error_union,

    /// Use `.error_set` when a `std.lang.Type` value is expected.
    error_set,

    /// Use `.frame` when a `std.lang.Type` value is expected.
    frame,

    /// Use `.vector` when a `std.lang.Type` value is expected.
    vector,

    /// Use `.enum_literal` when a `std.lang.Type` value is expected.
    enum_literal,

    /// Use `.spirv` when a `std.lang.Type` value is expected.
    spirv,

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Int = struct {

      /// Field of `std.lang.Type.Int` with type `Signedness`.
      signedness: Signedness,

      /// Field of `std.lang.Type.Int` with type `u16`.
      bits: u16,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Float = struct {

      /// Field of `std.lang.Type.Float` with type `u16`.
      bits: u16,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Pointer = struct {

      /// Field of `std.lang.Type.Pointer` with type `Size`.
      size: Size,

      /// Field of `std.lang.Type.Pointer` with type `Attributes`.
      attrs: Attributes,

      /// Field of `std.lang.Type.Pointer` with type `type`.
      child: type,

      /// The type of the sentinel is the element type of the pointer, which is
      /// the value of the `child` field in this struct. However there is no way
      /// to refer to that type here, so we use `*const anyopaque`.
      /// See also: `sentinel`
      sentinel_ptr: ?*const anyopaque,

      /// Loads the pointer type's sentinel value from `sentinel_ptr`.
      /// Returns `null` if the pointer type has no sentinel.
      pub fn sentinel(comptime ptr: Pointer) ?ptr.child { unreachable; }

      /// This data structure is used by the Zig language code generation and
      /// therefore must be kept in sync with the compiler implementation.
      pub const Size = enum {

        /// Use `.one` when a `std.lang.Type.Pointer.Size` value is expected.
        one,

        /// Use `.many` when a `std.lang.Type.Pointer.Size` value is expected.
        many,

        /// Use `.slice` when a `std.lang.Type.Pointer.Size` value is expected.
        slice,

        /// Use `.c` when a `std.lang.Type.Pointer.Size` value is expected.
        c,
      };

      /// This data structure is used by the Zig language code generation and
      /// therefore must be kept in sync with the compiler implementation.
      pub const Attributes = struct {
      };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Array = struct {

      /// Field of `std.lang.Type.Array` with type `comptime_int`.
      len: comptime_int,

      /// Field of `std.lang.Type.Array` with type `type`.
      child: type,

      /// The type of the sentinel is the element type of the array, which is
      /// the value of the `child` field in this struct. However there is no way
      /// to refer to that type here, so we use `*const anyopaque`.
      /// See also: `sentinel`.
      sentinel_ptr: ?*const anyopaque,

      /// Loads the array type's sentinel value from `sentinel_ptr`.
      /// Returns `null` if the array type has no sentinel.
      pub fn sentinel(comptime arr: Array) ?arr.child { unreachable; }
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const ContainerLayout = enum {

      /// Use `.auto` when a `std.lang.Type.ContainerLayout` value is expected.
      auto,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Struct = struct {

      /// Field of `std.lang.Type.Struct` with type `bool`.
      is_tuple: bool,

      /// Field of `std.lang.Type.Struct` with type `ContainerLayout`.
      layout: ContainerLayout,

      /// Always `null` if `layout != .@"packed"`.
      backing_integer: ?type,

      /// Field of `std.lang.Type.Struct` with type `[]const [:0]const u8`.
      field_names: []const [:0]const u8,

      /// Guaranteed to have the same length as `field_names`.
      field_types: []const type,

      /// Guaranteed to have the same length as `field_names`.
      field_attrs: []const FieldAttributes,

      /// Field of `std.lang.Type.Struct` with type `[]const [:0]const u8`.
      decl_names: []const [:0]const u8,

      /// The `std.lang.Type.Struct.FieldAttributes` struct in `std.lang.Type.Struct`.
      pub const FieldAttributes = struct {

        /// The type of the default value is the type of this struct field. However, that type
        /// is not known here, so we use a type-erased pointer instead, which must be cast to
        /// a pointer to the field type.
        ///
        /// See also: `defaultValue`.
        default_value_ptr: ?*const anyopaque,

        /// Loads the field's default value from `default_value_ptr`.
        /// `FieldType` must exactly match the corresponding element of `Struct.field_types`.
        /// Returns `null` if the field has no default value.
        pub fn defaultValue(comptime attrs: FieldAttributes, comptime FieldType: type) ?FieldType { unreachable; }
      };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Optional = struct {

      /// Field of `std.lang.Type.Optional` with type `type`.
      child: type,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const ErrorUnion = struct {

      /// Field of `std.lang.Type.ErrorUnion` with type `type`.
      error_set: type,

      /// Field of `std.lang.Type.ErrorUnion` with type `type`.
      payload: type,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const ErrorSet = struct {

      /// Field of `std.lang.Type.ErrorSet` with type `?[]const [:0]const u8`.
      error_names: ?[]const [:0]const u8,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Enum = struct {

      /// Field of `std.lang.Type.Enum` with type `type`.
      tag_type: type,

      /// Field of `std.lang.Type.Enum` with type `Mode`.
      mode: Mode,

      /// Field of `std.lang.Type.Enum` with type `[]const [:0]const u8`.
      field_names: []const [:0]const u8,

      /// Guaranteed to have the same length as `field_names`.
      field_values: []const comptime_int,

      /// Field of `std.lang.Type.Enum` with type `[]const [:0]const u8`.
      decl_names: []const [:0]const u8,

      /// This data structure is used by the Zig language code generation and
      /// therefore must be kept in sync with the compiler implementation.
      pub const Mode = enum { exhaustive, nonexhaustive };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Union = struct {

      /// Field of `std.lang.Type.Union` with type `ContainerLayout`.
      layout: ContainerLayout,

      /// Field of `std.lang.Type.Union` with type `?type`.
      tag_type: ?type,

      /// Always `null` if `layout != .@"packed"`.
      backing_integer: ?type,

      /// Field of `std.lang.Type.Union` with type `[]const [:0]const u8`.
      field_names: []const [:0]const u8,

      /// Guaranteed to have the same length as `field_names`.
      field_types: []const type,

      /// Guaranteed to have the same length as `field_names`.
      field_attrs: []const FieldAttributes,

      /// Field of `std.lang.Type.Union` with type `[]const [:0]const u8`.
      decl_names: []const [:0]const u8,

      /// The `std.lang.Type.Union.FieldAttributes` struct in `std.lang.Type.Union`.
      pub const FieldAttributes = struct {
      };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Fn = struct {

      /// Field of `std.lang.Type.Fn` with type `Attributes`.
      attrs: Attributes,

      /// Field of `std.lang.Type.Fn` with type `bool`.
      is_generic: bool,

      /// `null` means the return type is generic, i.e. it depends on a function argument.
      return_type: ?type,

      /// A `null` element represents either an `anytype` parameter, or a parameter with a generic
      /// type, i.e. where the type depends on a previous function argument.
      param_types: []const ?type,

      /// Guaranteed to have the same length as `param_types`.
      param_attrs: []const ParamAttributes,

      /// The `std.lang.Type.Fn.ParamAttributes` struct in `std.lang.Type.Fn`.
      pub const ParamAttributes = struct {
      };

      /// The `std.lang.Type.Fn.Attributes` struct in `std.lang.Type.Fn`.
      pub const Attributes = struct {

        /// Field of `std.lang.Type.Fn.Attributes` with type `bool`. Defaults to `false`.
        varargs: bool,
      };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Spirv = union {

      /// Use `.sampler` when a `std.lang.Type.Spirv` value is expected.
      sampler,

      /// Use `.image` when a `std.lang.Type.Spirv` value is expected.
      image,

      /// Use `.sampled_image` when a `std.lang.Type.Spirv` value is expected.
      sampled_image,

      /// Use `.runtime_array` when a `std.lang.Type.Spirv` value is expected.
      runtime_array,

      /// The `std.lang.Type.Spirv.Image` struct in `std.lang.Type.Spirv`.
      pub const Image = struct {

        /// Field of `std.lang.Type.Spirv.Image` with type `Usage`.
        usage: Usage,

        /// Field of `std.lang.Type.Spirv.Image` with type `Format`.
        format: Format,

        /// Field of `std.lang.Type.Spirv.Image` with type `Dimensionality`.
        dim: Dimensionality,

        /// Field of `std.lang.Type.Spirv.Image` with type `Depth`.
        depth: Depth,

        /// Field of `std.lang.Type.Spirv.Image` with type `Access`.
        access: Access,

        /// Field of `std.lang.Type.Spirv.Image` with type `bool`.
        arrayed: bool,

        /// Field of `std.lang.Type.Spirv.Image` with type `bool`.
        multisampled: bool,

        /// The `std.lang.Type.Spirv.Image.Usage` union in `std.lang.Type.Spirv.Image`.
        pub const Usage = union {

          /// Use `.unknown` when a `std.lang.Type.Spirv.Image.Usage` value is expected.
          unknown,

          /// Use `.sampled` when a `std.lang.Type.Spirv.Image.Usage` value is expected.
          sampled,

          /// Use `.storage` when a `std.lang.Type.Spirv.Image.Usage` value is expected.
          storage,
        };

        /// The `std.lang.Type.Spirv.Image.Format` enum in `std.lang.Type.Spirv.Image`.
        pub const Format = enum {

          /// Use `.unknown` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          unknown,

          /// Use `.rgba32f` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba32f,

          /// Use `.rgba32i` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba32i,

          /// Use `.rgba32u` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba32u,

          /// Use `.rgba16f` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba16f,

          /// Use `.rgba16i` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba16i,

          /// Use `.rgba16u` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba16u,

          /// Use `.rgba8unorm` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba8unorm,

          /// Use `.rgba8snorm` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba8snorm,

          /// Use `.rgba8i` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba8i,

          /// Use `.rgba8u` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          rgba8u,

          /// Use `.r32f` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          r32f,

          /// Use `.r32i` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          r32i,

          /// Use `.r32u` when a `std.lang.Type.Spirv.Image.Format` value is expected.
          r32u,
        };

        /// The `std.lang.Type.Spirv.Image.Dimensionality` enum in `std.lang.Type.Spirv.Image`.
        pub const Dimensionality = enum {

          /// Use `.cube` when a `std.lang.Type.Spirv.Image.Dimensionality` value is expected.
          cube,
        };

        /// Use `std.lang.Type.Spirv.Image.Depth` from `std.lang.Type.Spirv.Image`. Defined as `enum(u2) { unknown, depth, not_depth }`.
        pub const Depth = enum(u2) { unknown, depth, not_depth };

        /// Use `std.lang.Type.Spirv.Image.Access` from `std.lang.Type.Spirv.Image`. Defined as `enum(u2) { unknown, read_only, write_only, read_write }`.
        pub const Access = enum(u2) { unknown, read_only, write_only, read_write };
      };
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Opaque = struct {

      /// Field of `std.lang.Type.Opaque` with type `[]const [:0]const u8`.
      decl_names: []const [:0]const u8,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Frame = struct {

      /// Field of `std.lang.Type.Frame` with type `*const anyopaque`.
      function: *const anyopaque,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const AnyFrame = struct {

      /// Field of `std.lang.Type.AnyFrame` with type `?type`.
      child: ?type,
    };

    /// This data structure is used by the Zig language code generation and
    /// therefore must be kept in sync with the compiler implementation.
    pub const Vector = struct {

      /// Field of `std.lang.Type.Vector` with type `comptime_int`.
      len: comptime_int,

      /// Field of `std.lang.Type.Vector` with type `type`.
      child: type,
    };
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const FloatMode = enum {

    /// Use `.strict` when a `std.lang.FloatMode` value is expected.
    strict,

    /// Use `.optimized` when a `std.lang.FloatMode` value is expected.
    optimized,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const Endian = enum {

    /// Use `.big` when a `std.lang.Endian` value is expected.
    big,

    /// Use `.little` when a `std.lang.Endian` value is expected.
    little,

    /// Use `std.lang.Endian.native` from `std.lang.Endian`. Defined as `builtin.target.cpu.arch.endian()`.
    pub const native = builtin.target.cpu.arch.endian();

    /// Use `std.lang.Endian.foreign` from `std.lang.Endian`. Defined as `@fromBackingInt(@intCast(1 - @backingInt(native)))`.
    pub const foreign: Endian = @fromBackingInt(@intCast(1 - @backingInt(native)));
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const Signedness = enum {

    /// Use `.signed` when a `std.lang.Signedness` value is expected.
    signed,

    /// Use `.unsigned` when a `std.lang.Signedness` value is expected.
    unsigned,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const OutputMode = enum {

    /// Use `.Exe` when a `std.lang.OutputMode` value is expected.
    Exe,

    /// Use `.Lib` when a `std.lang.OutputMode` value is expected.
    Lib,

    /// Use `.Obj` when a `std.lang.OutputMode` value is expected.
    Obj,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const LinkMode = enum {

    /// Use `.static` when a `std.lang.LinkMode` value is expected.
    static,

    /// Use `.dynamic` when a `std.lang.LinkMode` value is expected.
    dynamic,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const UnwindTables = enum {

    /// Use `.none` when a `std.lang.UnwindTables` value is expected.
    none,

    /// Use `.sync` when a `std.lang.UnwindTables` value is expected.
    sync,

    /// Use `.async` when a `std.lang.UnwindTables` value is expected.
    async,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const WasiExecModel = enum {

    /// Use `.command` when a `std.lang.WasiExecModel` value is expected.
    command,

    /// Use `.reactor` when a `std.lang.WasiExecModel` value is expected.
    reactor,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const CallModifier = enum {

    /// Equivalent to function call syntax.
    auto,

    /// Prevents tail call optimization. This guarantees that the return
    /// address will point to the callsite, as opposed to the callsite's
    /// callsite. If the call is otherwise required to be tail-called
    /// or inlined, a compile error is emitted instead.
    never_tail,

    /// Guarantees that the call will not be inlined. If the call is
    /// otherwise required to be inlined, a compile error is emitted instead.
    never_inline,

    /// Asserts that the function call will not suspend. This allows a
    /// non-async function to call an async function.
    no_suspend,

    /// Guarantees that the call will be generated with tail call optimization.
    /// If this is not possible, a compile error is emitted instead.
    always_tail,

    /// Guarantees that the call will be inlined at the callsite.
    /// If this is not possible, a compile error is emitted instead.
    always_inline,

    /// Evaluates the call at compile-time. If the call cannot be completed at
    /// compile-time, a compile error is emitted instead.
    compile_time,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListAarch64 = struct {

    /// Field of `std.lang.VaListAarch64` with type `*anyopaque`.
    __stack: *anyopaque,

    /// Field of `std.lang.VaListAarch64` with type `*anyopaque`.
    __gr_top: *anyopaque,

    /// Field of `std.lang.VaListAarch64` with type `*anyopaque`.
    __vr_top: *anyopaque,

    /// Field of `std.lang.VaListAarch64` with type `c_int`.
    __gr_offs: c_int,

    /// Field of `std.lang.VaListAarch64` with type `c_int`.
    __vr_offs: c_int,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListAlpha = struct {

    /// Field of `std.lang.VaListAlpha` with type `*anyopaque`.
    __base: *anyopaque,

    /// Field of `std.lang.VaListAlpha` with type `c_int`.
    __offset: c_int,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListArm = struct {

    /// Field of `std.lang.VaListArm` with type `*anyopaque`.
    __ap: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListHexagon = struct {

    /// Field of `std.lang.VaListHexagon` with type `*anyopaque`.
    __current_saved_reg_area_pointer: *anyopaque,

    /// Field of `std.lang.VaListHexagon` with type `*anyopaque`.
    __saved_reg_area_end_pointer: *anyopaque,

    /// Field of `std.lang.VaListHexagon` with type `*anyopaque`.
    __overflow_area_pointer: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListPowerPc = struct {

    /// Field of `std.lang.VaListPowerPc` with type `u8`.
    gpr: u8,

    /// Field of `std.lang.VaListPowerPc` with type `u8`.
    fpr: u8,

    /// Field of `std.lang.VaListPowerPc` with type `c_ushort`.
    reserved: c_ushort,

    /// Field of `std.lang.VaListPowerPc` with type `*anyopaque`.
    overflow_arg_area: *anyopaque,

    /// Field of `std.lang.VaListPowerPc` with type `*anyopaque`.
    reg_save_area: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListS390x = struct {

    /// Field of `std.lang.VaListS390x` with type `c_long`.
    __gpr: c_long,

    /// Field of `std.lang.VaListS390x` with type `c_long`.
    __fpr: c_long,

    /// Field of `std.lang.VaListS390x` with type `*anyopaque`.
    __overflow_arg_area: *anyopaque,

    /// Field of `std.lang.VaListS390x` with type `*anyopaque`.
    __reg_save_area: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListSh = struct {

    /// Field of `std.lang.VaListSh` with type `*anyopaque`.
    __va_next_o: *anyopaque,

    /// Field of `std.lang.VaListSh` with type `*anyopaque`.
    __va_next_o_limit: *anyopaque,

    /// Field of `std.lang.VaListSh` with type `*anyopaque`.
    __va_next_fp: *anyopaque,

    /// Field of `std.lang.VaListSh` with type `*anyopaque`.
    __va_next_fp_limit: *anyopaque,

    /// Field of `std.lang.VaListSh` with type `*anyopaque`.
    __va_next_stack: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListX86_64 = struct {

    /// Field of `std.lang.VaListX86_64` with type `c_uint`.
    gp_offset: c_uint,

    /// Field of `std.lang.VaListX86_64` with type `c_uint`.
    fp_offset: c_uint,

    /// Field of `std.lang.VaListX86_64` with type `*anyopaque`.
    overflow_arg_area: *anyopaque,

    /// Field of `std.lang.VaListX86_64` with type `*anyopaque`.
    reg_save_area: *anyopaque,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaListXtensa = struct {

    /// Field of `std.lang.VaListXtensa` with type `*c_int`.
    __va_stk: *c_int,

    /// Field of `std.lang.VaListXtensa` with type `*c_int`.
    __va_reg: *c_int,

    /// Field of `std.lang.VaListXtensa` with type `c_int`.
    __va_ndx: c_int,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const VaList = undefined;

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const PrefetchOptions = struct {

    /// Whether the prefetch should prepare for a read or a write.
    rw: Rw,

    /// The data's locality in an inclusive range from 0 to 3.
    ///
    /// 0 means no temporal locality. That is, the data can be immediately
    /// dropped from the cache after it is accessed.
    ///
    /// 3 means high temporal locality. That is, the data should be kept in
    /// the cache as it is likely to be accessed again soon.
    locality: u2,

    /// The cache that the prefetch should be performed on.
    cache: Cache,

    /// The `std.lang.PrefetchOptions.Rw` enum in `std.lang.PrefetchOptions`.
    pub const Rw = enum {

      /// Use `.read` when a `std.lang.PrefetchOptions.Rw` value is expected.
      read,

      /// Use `.write` when a `std.lang.PrefetchOptions.Rw` value is expected.
      write,
    };

    /// The `std.lang.PrefetchOptions.Cache` enum in `std.lang.PrefetchOptions`.
    pub const Cache = enum {

      /// Use `.instruction` when a `std.lang.PrefetchOptions.Cache` value is expected.
      instruction,

      /// Use `.data` when a `std.lang.PrefetchOptions.Cache` value is expected.
      data,
    };
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const ExportOptions = struct {

    /// Field of `std.lang.ExportOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.lang.ExportOptions` with type `GlobalLinkage`. Defaults to `.strong`.
    linkage: GlobalLinkage,

    /// Field of `std.lang.ExportOptions` with type `?[]const u8`. Defaults to `null`.
    section: ?[]const u8,

    /// Field of `std.lang.ExportOptions` with type `SymbolVisibility`. Defaults to `.default`.
    visibility: SymbolVisibility,
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const ExternOptions = struct {

    /// Field of `std.lang.ExternOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.lang.ExternOptions` with type `?[]const u8`. Defaults to `null`.
    library_name: ?[]const u8,

    /// Field of `std.lang.ExternOptions` with type `GlobalLinkage`. Defaults to `.strong`.
    linkage: GlobalLinkage,

    /// Field of `std.lang.ExternOptions` with type `SymbolVisibility`. Defaults to `.default`.
    visibility: SymbolVisibility,

    /// Setting this to `true` makes the `@extern` a runtime value.
    is_thread_local: bool,

    /// Field of `std.lang.ExternOptions` with type `bool`. Defaults to `false`.
    is_dll_import: bool,

    /// Field of `std.lang.ExternOptions` with type `Relocation`. Defaults to `.any`.
    relocation: Relocation,

    /// Field of `std.lang.ExternOptions` with type `?Decoration`. Defaults to `null`.
    decoration: ?Decoration,

    /// The `std.lang.ExternOptions.Decoration` union in `std.lang.ExternOptions`.
    pub const Decoration = union {

      /// Use `.location` when a `std.lang.ExternOptions.Decoration` value is expected.
      location,

      /// Use `.flat` when a `std.lang.ExternOptions.Decoration` value is expected.
      flat,

      /// Use `.descriptor` when a `std.lang.ExternOptions.Decoration` value is expected.
      descriptor,

      /// The `std.lang.ExternOptions.Decoration.Descriptor` struct in `std.lang.ExternOptions.Decoration`.
      pub const Descriptor = struct {

        /// Field of `std.lang.ExternOptions.Decoration.Descriptor` with type `u32`.
        set: u32,

        /// Field of `std.lang.ExternOptions.Decoration.Descriptor` with type `u32`.
        binding: u32,
      };
    };

    /// The `std.lang.ExternOptions.Relocation` enum in `std.lang.ExternOptions`.
    pub const Relocation = enum {

      /// Any type of relocation is allowed.
      any,

      /// A program-counter-relative relocation is required.
      /// Using this value makes the `@extern` a runtime value.
      pcrel,
    };
  };

  /// This data structure is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const BranchHint = enum {

    /// Equivalent to no hint given.
    none,

    /// This branch of control flow is more likely to be reached than its peers.
    /// The optimizer should optimize for reaching it.
    likely,

    /// This branch of control flow is less likely to be reached than its peers.
    /// The optimizer should optimize for not reaching it.
    unlikely,

    /// This branch of control flow is unlikely to *ever* be reached.
    /// The optimizer may place it in a different page of memory to optimize other branches.
    cold,

    /// It is difficult to predict whether this branch of control flow will be reached.
    /// The optimizer should avoid branching behavior with expensive mispredictions.
    unpredictable,
  };

  /// This enum is set by the compiler and communicates which compiler
  /// implementation is used to produce machine code.
  ///
  /// In theory, Zig code should be agnostic to the backend that implements the
  /// language. The only reason to observe this value is to **work around
  /// problems with compiler implementations.**
  ///
  /// A common pitful is failing the compilation if the compiler backend does not
  /// match a whitelist of backends; a more resilient strategy is to detect that
  /// a known problem would occur in a blacklist of backends.
  ///
  /// The enum is nonexhaustive so that alternate Zig language implementations
  /// may choose a random number as their tag, thereby avoiding conflicts with
  /// other implementations, and codebases can interact with these values even if
  /// this upstream enum does not have a name for the number. Of course, upstream
  /// is happy to accept patches to add additional Zig implementations to this
  /// enum.
  ///
  /// This data structure is part of the Zig language specification.
  pub const CompilerBackend = enum {

    /// It is allowed for a compiler implementation to not reveal its identity,
    /// in which case this value is appropriate. Be cool and make sure your
    /// code supports `other` Zig compilers!
    other,

    /// The original Zig compiler created in 2015 by Andrew Kelley. Implemented
    /// in C++. Used LLVM. Deleted from the ZSF ziglang/zig codebase on
    /// December 6th, 2022.
    stage1,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// LLVM backend.
    stage2_llvm,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// backend that generates C source code.
    ///
    /// Note that one can observe whether the compilation will output C code
    /// directly with `object_format` value rather than the `compiler_backend` value.
    stage2_c,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// WebAssembly backend.
    stage2_wasm,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// arm backend.
    stage2_arm,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// x86_64 backend.
    stage2_x86_64,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// aarch64 backend.
    stage2_aarch64,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// x86 backend.
    stage2_x86,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// riscv64 backend.
    stage2_riscv64,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// sparc64 backend.
    stage2_sparc64,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// spirv backend.
    stage2_spirv,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// powerpc backend.
    stage2_powerpc,

    /// The reference implementation self-hosted compiler of Zig, using the
    /// loongarch backend.
    stage2_loongarch,

    /// The Zig Software Foundation self-hosted implementation of Zig. Backend
    /// originally contributed by Ben Anderman in 2026.
    zsf_spork8,
  };

  /// This function type is used by the Zig language code generation and
  /// therefore must be kept in sync with the compiler implementation.
  pub const TestFn = struct {

    /// Field of `std.lang.TestFn` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.lang.TestFn` with type `*const fn () anyerror!void`.
    func: *const fn () anyerror!void,
  };

  /// This namespace is used by the Zig compiler to emit various kinds of safety
  /// panics. These can be overridden by making a public `panic` namespace in the
  /// root source file.
  pub const panic: type = undefined;

  /// Call `std.lang.returnError()`. The result type is `void`.
  pub fn returnError() void { unreachable; }
};
