// Package elf implements access to ELF object files.
package elf // import "debug/elf"

// Class of machine.
const EI_CLASS

// Data format.
const EI_DATA

// ELF format version.
const EI_VERSION

// Operating system / ABI identification
const EI_OSABI

// ABI version
const EI_ABIVERSION

// Start of padding (per SVR4 ABI).
const EI_PAD

// Size of e_ident array.
const EI_NIDENT

// Initial magic number for ELF files.
const ELFMAG

// Version is found in Header.Ident[EI_VERSION] and Header.Version.
type Version struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Version) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Version) GoString() string

// Value `0` of type `Version`. Compare against `elf.EV_NONE`.
const EV_NONE Version

// Value `1` of type `Version`. Compare against `elf.EV_CURRENT`.
const EV_CURRENT Version

// Class is found in Header.Ident[EI_CLASS] and Header.Class.
type Class struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Class) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Class) GoString() string

// Unknown class.
const ELFCLASSNONE Class

// 32-bit architecture.
const ELFCLASS32 Class

// 64-bit architecture.
const ELFCLASS64 Class

// Data is found in Header.Ident[EI_DATA] and Header.Data.
type Data struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Data) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Data) GoString() string

// Unknown data format.
const ELFDATANONE Data

// 2's complement little-endian.
const ELFDATA2LSB Data

// 2's complement big-endian.
const ELFDATA2MSB Data

// OSABI is found in Header.Ident[EI_OSABI] and Header.OSABI.
type OSABI struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v OSABI) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v OSABI) GoString() string

// UNIX System V ABI
const ELFOSABI_NONE OSABI

// HP-UX operating system
const ELFOSABI_HPUX OSABI

// NetBSD
const ELFOSABI_NETBSD OSABI

// Linux
const ELFOSABI_LINUX OSABI

// Hurd
const ELFOSABI_HURD OSABI

// 86Open common IA32 ABI
const ELFOSABI_86OPEN OSABI

// Solaris
const ELFOSABI_SOLARIS OSABI

// AIX
const ELFOSABI_AIX OSABI

// IRIX
const ELFOSABI_IRIX OSABI

// FreeBSD
const ELFOSABI_FREEBSD OSABI

// TRU64 UNIX
const ELFOSABI_TRU64 OSABI

// Novell Modesto
const ELFOSABI_MODESTO OSABI

// OpenBSD
const ELFOSABI_OPENBSD OSABI

// Open VMS
const ELFOSABI_OPENVMS OSABI

// HP Non-Stop Kernel
const ELFOSABI_NSK OSABI

// Amiga Research OS
const ELFOSABI_AROS OSABI

// The FenixOS highly scalable multi-core OS
const ELFOSABI_FENIXOS OSABI

// Nuxi CloudABI
const ELFOSABI_CLOUDABI OSABI

// ARM
const ELFOSABI_ARM OSABI

// Standalone (embedded) application
const ELFOSABI_STANDALONE OSABI

// Type is found in Header.Type.
type Type struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Type) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Type) GoString() string

// Unknown type.
const ET_NONE Type

// Relocatable.
const ET_REL Type

// Executable.
const ET_EXEC Type

// Shared object.
const ET_DYN Type

// Core file.
const ET_CORE Type

// First operating system specific.
const ET_LOOS Type

// Last operating system-specific.
const ET_HIOS Type

// First processor-specific.
const ET_LOPROC Type

// Last processor-specific.
const ET_HIPROC Type

// Machine is found in Header.Machine.
type Machine struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Machine) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Machine) GoString() string

// Unknown machine.
const EM_NONE Machine

// AT&T WE32100.
const EM_M32 Machine

// Sun SPARC.
const EM_SPARC Machine

// Intel i386.
const EM_386 Machine

// Motorola 68000.
const EM_68K Machine

// Motorola 88000.
const EM_88K Machine

// Intel i860.
const EM_860 Machine

// MIPS R3000 Big-Endian only.
const EM_MIPS Machine

// IBM System/370.
const EM_S370 Machine

// MIPS R3000 Little-Endian.
const EM_MIPS_RS3_LE Machine

// HP PA-RISC.
const EM_PARISC Machine

// Fujitsu VPP500.
const EM_VPP500 Machine

// SPARC v8plus.
const EM_SPARC32PLUS Machine

// Intel 80960.
const EM_960 Machine

// PowerPC 32-bit.
const EM_PPC Machine

// PowerPC 64-bit.
const EM_PPC64 Machine

// IBM System/390.
const EM_S390 Machine

// NEC V800.
const EM_V800 Machine

// Fujitsu FR20.
const EM_FR20 Machine

// TRW RH-32.
const EM_RH32 Machine

// Motorola RCE.
const EM_RCE Machine

// ARM.
const EM_ARM Machine

// Hitachi SH.
const EM_SH Machine

// SPARC v9 64-bit.
const EM_SPARCV9 Machine

// Siemens TriCore embedded processor.
const EM_TRICORE Machine

// Argonaut RISC Core.
const EM_ARC Machine

// Hitachi H8/300.
const EM_H8_300 Machine

// Hitachi H8/300H.
const EM_H8_300H Machine

// Hitachi H8S.
const EM_H8S Machine

// Hitachi H8/500.
const EM_H8_500 Machine

// Intel IA-64 Processor.
const EM_IA_64 Machine

// Stanford MIPS-X.
const EM_MIPS_X Machine

// Motorola ColdFire.
const EM_COLDFIRE Machine

// Motorola M68HC12.
const EM_68HC12 Machine

// Fujitsu MMA.
const EM_MMA Machine

// Siemens PCP.
const EM_PCP Machine

// Sony nCPU.
const EM_NCPU Machine

// Denso NDR1 microprocessor.
const EM_NDR1 Machine

// Motorola Star*Core processor.
const EM_STARCORE Machine

// Toyota ME16 processor.
const EM_ME16 Machine

// STMicroelectronics ST100 processor.
const EM_ST100 Machine

// Advanced Logic Corp. TinyJ processor.
const EM_TINYJ Machine

// Advanced Micro Devices x86-64
const EM_X86_64 Machine

// Sony DSP Processor
const EM_PDSP Machine

// Digital Equipment Corp. PDP-10
const EM_PDP10 Machine

// Digital Equipment Corp. PDP-11
const EM_PDP11 Machine

// Siemens FX66 microcontroller
const EM_FX66 Machine

// STMicroelectronics ST9+ 8/16 bit microcontroller
const EM_ST9PLUS Machine

// STMicroelectronics ST7 8-bit microcontroller
const EM_ST7 Machine

// Motorola MC68HC16 Microcontroller
const EM_68HC16 Machine

// Motorola MC68HC11 Microcontroller
const EM_68HC11 Machine

// Motorola MC68HC08 Microcontroller
const EM_68HC08 Machine

// Motorola MC68HC05 Microcontroller
const EM_68HC05 Machine

// Silicon Graphics SVx
const EM_SVX Machine

// STMicroelectronics ST19 8-bit microcontroller
const EM_ST19 Machine

// Digital VAX
const EM_VAX Machine

// Axis Communications 32-bit embedded processor
const EM_CRIS Machine

// Infineon Technologies 32-bit embedded processor
const EM_JAVELIN Machine

// Element 14 64-bit DSP Processor
const EM_FIREPATH Machine

// LSI Logic 16-bit DSP Processor
const EM_ZSP Machine

// Donald Knuth's educational 64-bit processor
const EM_MMIX Machine

// Harvard University machine-independent object files
const EM_HUANY Machine

// SiTera Prism
const EM_PRISM Machine

// Atmel AVR 8-bit microcontroller
const EM_AVR Machine

// Fujitsu FR30
const EM_FR30 Machine

// Mitsubishi D10V
const EM_D10V Machine

// Mitsubishi D30V
const EM_D30V Machine

// NEC v850
const EM_V850 Machine

// Mitsubishi M32R
const EM_M32R Machine

// Matsushita MN10300
const EM_MN10300 Machine

// Matsushita MN10200
const EM_MN10200 Machine

// picoJava
const EM_PJ Machine

// OpenRISC 32-bit embedded processor
const EM_OPENRISC Machine

// ARC International ARCompact processor (old spelling/synonym: EM_ARC_A5)
const EM_ARC_COMPACT Machine

// Tensilica Xtensa Architecture
const EM_XTENSA Machine

// Alphamosaic VideoCore processor
const EM_VIDEOCORE Machine

// Thompson Multimedia General Purpose Processor
const EM_TMM_GPP Machine

// National Semiconductor 32000 series
const EM_NS32K Machine

// Tenor Network TPC processor
const EM_TPC Machine

// Trebia SNP 1000 processor
const EM_SNP1K Machine

// STMicroelectronics (www.st.com) ST200 microcontroller
const EM_ST200 Machine

// Ubicom IP2xxx microcontroller family
const EM_IP2K Machine

// MAX Processor
const EM_MAX Machine

// National Semiconductor CompactRISC microprocessor
const EM_CR Machine

// Fujitsu F2MC16
const EM_F2MC16 Machine

// Texas Instruments embedded microcontroller msp430
const EM_MSP430 Machine

// Analog Devices Blackfin (DSP) processor
const EM_BLACKFIN Machine

// S1C33 Family of Seiko Epson processors
const EM_SE_C33 Machine

// Sharp embedded microprocessor
const EM_SEP Machine

// Arca RISC Microprocessor
const EM_ARCA Machine

// Microprocessor series from PKU-Unity Ltd. and MPRC of Peking University
const EM_UNICORE Machine

// eXcess: 16/32/64-bit configurable embedded CPU
const EM_EXCESS Machine

// Icera Semiconductor Inc. Deep Execution Processor
const EM_DXP Machine

// Altera Nios II soft-core processor
const EM_ALTERA_NIOS2 Machine

// National Semiconductor CompactRISC CRX microprocessor
const EM_CRX Machine

// Motorola XGATE embedded processor
const EM_XGATE Machine

// Infineon C16x/XC16x processor
const EM_C166 Machine

// Renesas M16C series microprocessors
const EM_M16C Machine

// Microchip Technology dsPIC30F Digital Signal Controller
const EM_DSPIC30F Machine

// Freescale Communication Engine RISC core
const EM_CE Machine

// Renesas M32C series microprocessors
const EM_M32C Machine

// Altium TSK3000 core
const EM_TSK3000 Machine

// Freescale RS08 embedded processor
const EM_RS08 Machine

// Analog Devices SHARC family of 32-bit DSP processors
const EM_SHARC Machine

// Cyan Technology eCOG2 microprocessor
const EM_ECOG2 Machine

// Sunplus S+core7 RISC processor
const EM_SCORE7 Machine

// New Japan Radio (NJR) 24-bit DSP Processor
const EM_DSP24 Machine

// Broadcom VideoCore III processor
const EM_VIDEOCORE3 Machine

// RISC processor for Lattice FPGA architecture
const EM_LATTICEMICO32 Machine

// Seiko Epson C17 family
const EM_SE_C17 Machine

// The Texas Instruments TMS320C6000 DSP family
const EM_TI_C6000 Machine

// The Texas Instruments TMS320C2000 DSP family
const EM_TI_C2000 Machine

// The Texas Instruments TMS320C55x DSP family
const EM_TI_C5500 Machine

// Texas Instruments Application Specific RISC Processor, 32bit fetch
const EM_TI_ARP32 Machine

// Texas Instruments Programmable Realtime Unit
const EM_TI_PRU Machine

// STMicroelectronics 64bit VLIW Data Signal Processor
const EM_MMDSP_PLUS Machine

// Cypress M8C microprocessor
const EM_CYPRESS_M8C Machine

// Renesas R32C series microprocessors
const EM_R32C Machine

// NXP Semiconductors TriMedia architecture family
const EM_TRIMEDIA Machine

// QUALCOMM DSP6 Processor
const EM_QDSP6 Machine

// Intel 8051 and variants
const EM_8051 Machine

// STMicroelectronics STxP7x family of configurable and extensible RISC processors
const EM_STXP7X Machine

// Andes Technology compact code size embedded RISC processor family
const EM_NDS32 Machine

// Cyan Technology eCOG1X family
const EM_ECOG1 Machine

// Cyan Technology eCOG1X family
const EM_ECOG1X Machine

// Dallas Semiconductor MAXQ30 Core Micro-controllers
const EM_MAXQ30 Machine

// New Japan Radio (NJR) 16-bit DSP Processor
const EM_XIMO16 Machine

// M2000 Reconfigurable RISC Microprocessor
const EM_MANIK Machine

// Cray Inc. NV2 vector architecture
const EM_CRAYNV2 Machine

// Renesas RX family
const EM_RX Machine

// Imagination Technologies META processor architecture
const EM_METAG Machine

// MCST Elbrus general purpose hardware architecture
const EM_MCST_ELBRUS Machine

// Cyan Technology eCOG16 family
const EM_ECOG16 Machine

// National Semiconductor CompactRISC CR16 16-bit microprocessor
const EM_CR16 Machine

// Freescale Extended Time Processing Unit
const EM_ETPU Machine

// Infineon Technologies SLE9X core
const EM_SLE9X Machine

// Intel L10M
const EM_L10M Machine

// Intel K10M
const EM_K10M Machine

// ARM 64-bit Architecture (AArch64)
const EM_AARCH64 Machine

// Atmel Corporation 32-bit microprocessor family
const EM_AVR32 Machine

// STMicroeletronics STM8 8-bit microcontroller
const EM_STM8 Machine

// Tilera TILE64 multicore architecture family
const EM_TILE64 Machine

// Tilera TILEPro multicore architecture family
const EM_TILEPRO Machine

// Xilinx MicroBlaze 32-bit RISC soft processor core
const EM_MICROBLAZE Machine

// NVIDIA CUDA architecture
const EM_CUDA Machine

// Tilera TILE-Gx multicore architecture family
const EM_TILEGX Machine

// CloudShield architecture family
const EM_CLOUDSHIELD Machine

// KIPO-KAIST Core-A 1st generation processor family
const EM_COREA_1ST Machine

// KIPO-KAIST Core-A 2nd generation processor family
const EM_COREA_2ND Machine

// Synopsys ARCompact V2
const EM_ARC_COMPACT2 Machine

// Open8 8-bit RISC soft processor core
const EM_OPEN8 Machine

// Renesas RL78 family
const EM_RL78 Machine

// Broadcom VideoCore V processor
const EM_VIDEOCORE5 Machine

// Renesas 78KOR family
const EM_78KOR Machine

// Freescale 56800EX Digital Signal Controller (DSC)
const EM_56800EX Machine

// Beyond BA1 CPU architecture
const EM_BA1 Machine

// Beyond BA2 CPU architecture
const EM_BA2 Machine

// XMOS xCORE processor family
const EM_XCORE Machine

// Microchip 8-bit PIC(r) family
const EM_MCHP_PIC Machine

// Reserved by Intel
const EM_INTEL205 Machine

// Reserved by Intel
const EM_INTEL206 Machine

// Reserved by Intel
const EM_INTEL207 Machine

// Reserved by Intel
const EM_INTEL208 Machine

// Reserved by Intel
const EM_INTEL209 Machine

// KM211 KM32 32-bit processor
const EM_KM32 Machine

// KM211 KMX32 32-bit processor
const EM_KMX32 Machine

// KM211 KMX16 16-bit processor
const EM_KMX16 Machine

// KM211 KMX8 8-bit processor
const EM_KMX8 Machine

// KM211 KVARC processor
const EM_KVARC Machine

// Paneve CDP architecture family
const EM_CDP Machine

// Cognitive Smart Memory Processor
const EM_COGE Machine

// Bluechip Systems CoolEngine
const EM_COOL Machine

// Nanoradio Optimized RISC
const EM_NORC Machine

// CSR Kalimba architecture family
const EM_CSR_KALIMBA Machine

// Zilog Z80
const EM_Z80 Machine

// Controls and Data Services VISIUMcore processor
const EM_VISIUM Machine

// FTDI Chip FT32 high performance 32-bit RISC architecture
const EM_FT32 Machine

// Moxie processor family
const EM_MOXIE Machine

// AMD GPU architecture
const EM_AMDGPU Machine

// RISC-V
const EM_RISCV Machine

// Lanai 32-bit processor
const EM_LANAI Machine

// Linux BPF – in-kernel virtual machine
const EM_BPF Machine

// LoongArch
const EM_LOONGARCH Machine

// Non-standard or deprecated.
const EM_486 Machine

// MIPS R4000 Big-Endian
const EM_MIPS_RS4_BE Machine

// Digital Alpha (standard value).
const EM_ALPHA_STD Machine

// Alpha (written in the absence of an ABI)
const EM_ALPHA Machine

// Special section indices.
type SectionIndex struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SectionIndex) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SectionIndex) GoString() string

// Undefined, missing, irrelevant.
const SHN_UNDEF SectionIndex

// First of reserved range.
const SHN_LORESERVE SectionIndex

// First processor-specific.
const SHN_LOPROC SectionIndex

// Last processor-specific.
const SHN_HIPROC SectionIndex

// First operating system-specific.
const SHN_LOOS SectionIndex

// Last operating system-specific.
const SHN_HIOS SectionIndex

// Absolute values.
const SHN_ABS SectionIndex

// Common data.
const SHN_COMMON SectionIndex

// Escape; index stored elsewhere.
const SHN_XINDEX SectionIndex

// Last of reserved range.
const SHN_HIRESERVE SectionIndex

// Section type.
type SectionType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SectionType) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SectionType) GoString() string

// inactive
const SHT_NULL SectionType

// program defined information
const SHT_PROGBITS SectionType

// symbol table section
const SHT_SYMTAB SectionType

// string table section
const SHT_STRTAB SectionType

// relocation section with addends
const SHT_RELA SectionType

// symbol hash table section
const SHT_HASH SectionType

// dynamic section
const SHT_DYNAMIC SectionType

// note section
const SHT_NOTE SectionType

// no space section
const SHT_NOBITS SectionType

// relocation section - no addends
const SHT_REL SectionType

// reserved - purpose unknown
const SHT_SHLIB SectionType

// dynamic symbol table section
const SHT_DYNSYM SectionType

// Initialization function pointers.
const SHT_INIT_ARRAY SectionType

// Termination function pointers.
const SHT_FINI_ARRAY SectionType

// Pre-initialization function ptrs.
const SHT_PREINIT_ARRAY SectionType

// Section group.
const SHT_GROUP SectionType

// Section indexes (see SHN_XINDEX).
const SHT_SYMTAB_SHNDX SectionType

// First of OS specific semantics
const SHT_LOOS SectionType

// GNU object attributes
const SHT_GNU_ATTRIBUTES SectionType

// GNU hash table
const SHT_GNU_HASH SectionType

// GNU prelink library list
const SHT_GNU_LIBLIST SectionType

// GNU version definition section
const SHT_GNU_VERDEF SectionType

// GNU version needs section
const SHT_GNU_VERNEED SectionType

// GNU version symbol table
const SHT_GNU_VERSYM SectionType

// Last of OS specific semantics
const SHT_HIOS SectionType

// reserved range for processor
const SHT_LOPROC SectionType

// RISCV object attributes
const SHT_RISCV_ATTRIBUTES SectionType

// .MIPS.abiflags
const SHT_MIPS_ABIFLAGS SectionType

// specific section header types
const SHT_HIPROC SectionType

// reserved range for application
const SHT_LOUSER SectionType

// specific indexes
const SHT_HIUSER SectionType

// Section flags.
type SectionFlag struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SectionFlag) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SectionFlag) GoString() string

// Section contains writable data.
const SHF_WRITE SectionFlag

// Section occupies memory.
const SHF_ALLOC SectionFlag

// Section contains instructions.
const SHF_EXECINSTR SectionFlag

// Section may be merged.
const SHF_MERGE SectionFlag

// Section contains strings.
const SHF_STRINGS SectionFlag

// sh_info holds section index.
const SHF_INFO_LINK SectionFlag

// Special ordering requirements.
const SHF_LINK_ORDER SectionFlag

// OS-specific processing required.
const SHF_OS_NONCONFORMING SectionFlag

// Member of section group.
const SHF_GROUP SectionFlag

// Section contains TLS data.
const SHF_TLS SectionFlag

// Section is compressed.
const SHF_COMPRESSED SectionFlag

// OS-specific semantics.
const SHF_MASKOS SectionFlag

// Processor-specific semantics.
const SHF_MASKPROC SectionFlag

// Section compression type.
type CompressionType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v CompressionType) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v CompressionType) GoString() string

// ZLIB compression.
const COMPRESS_ZLIB CompressionType

// ZSTD compression.
const COMPRESS_ZSTD CompressionType

// First OS-specific.
const COMPRESS_LOOS CompressionType

// Last OS-specific.
const COMPRESS_HIOS CompressionType

// First processor-specific type.
const COMPRESS_LOPROC CompressionType

// Last processor-specific type.
const COMPRESS_HIPROC CompressionType

// Prog.Type
type ProgType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ProgType) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v ProgType) GoString() string

// Unused entry.
const PT_NULL ProgType

// Loadable segment.
const PT_LOAD ProgType

// Dynamic linking information segment.
const PT_DYNAMIC ProgType

// Pathname of interpreter.
const PT_INTERP ProgType

// Auxiliary information.
const PT_NOTE ProgType

// Reserved (not used).
const PT_SHLIB ProgType

// Location of program header itself.
const PT_PHDR ProgType

// Thread local storage segment
const PT_TLS ProgType

// First OS-specific.
const PT_LOOS ProgType

// Frame unwind information
const PT_GNU_EH_FRAME ProgType

// Stack flags
const PT_GNU_STACK ProgType

// Read only after relocs
const PT_GNU_RELRO ProgType

// GNU property
const PT_GNU_PROPERTY ProgType

// Mbind segments start
const PT_GNU_MBIND_LO ProgType

// Mbind segments finish
const PT_GNU_MBIND_HI ProgType

// PAX flags
const PT_PAX_FLAGS ProgType

// Random data
const PT_OPENBSD_RANDOMIZE ProgType

// W^X violations
const PT_OPENBSD_WXNEEDED ProgType

// No branch target CFI
const PT_OPENBSD_NOBTCFI ProgType

// Boot arguments
const PT_OPENBSD_BOOTDATA ProgType

// Frame unwind information
const PT_SUNW_EH_FRAME ProgType

// Stack segment
const PT_SUNWSTACK ProgType

// Last OS-specific.
const PT_HIOS ProgType

// First processor-specific type.
const PT_LOPROC ProgType

// Architecture compatibility
const PT_ARM_ARCHEXT ProgType

// Exception unwind tables
const PT_ARM_EXIDX ProgType

// Architecture compatibility
const PT_AARCH64_ARCHEXT ProgType

// Exception unwind tables
const PT_AARCH64_UNWIND ProgType

// Register usage
const PT_MIPS_REGINFO ProgType

// Runtime procedures
const PT_MIPS_RTPROC ProgType

// Options
const PT_MIPS_OPTIONS ProgType

// ABI flags
const PT_MIPS_ABIFLAGS ProgType

// RISC-V ELF attribute section.
const PT_RISCV_ATTRIBUTES ProgType

// 4k page table size
const PT_S390_PGSTE ProgType

// Last processor-specific type.
const PT_HIPROC ProgType

// Prog.Flag
type ProgFlag struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ProgFlag) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v ProgFlag) GoString() string

// Executable.
const PF_X ProgFlag

// Writable.
const PF_W ProgFlag

// Readable.
const PF_R ProgFlag

// Operating system-specific.
const PF_MASKOS ProgFlag

// Processor-specific.
const PF_MASKPROC ProgFlag

// Dyn.Tag
type DynTag struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v DynTag) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v DynTag) GoString() string

// Terminating entry.
const DT_NULL DynTag

// String table offset of a needed shared library.
const DT_NEEDED DynTag

// Total size in bytes of PLT relocations.
const DT_PLTRELSZ DynTag

// Processor-dependent address.
const DT_PLTGOT DynTag

// Address of symbol hash table.
const DT_HASH DynTag

// Address of string table.
const DT_STRTAB DynTag

// Address of symbol table.
const DT_SYMTAB DynTag

// Address of ElfNN_Rela relocations.
const DT_RELA DynTag

// Total size of ElfNN_Rela relocations.
const DT_RELASZ DynTag

// Size of each ElfNN_Rela relocation entry.
const DT_RELAENT DynTag

// Size of string table.
const DT_STRSZ DynTag

// Size of each symbol table entry.
const DT_SYMENT DynTag

// Address of initialization function.
const DT_INIT DynTag

// Address of finalization function.
const DT_FINI DynTag

// String table offset of shared object name.
const DT_SONAME DynTag

// String table offset of library path. [sup]
const DT_RPATH DynTag

// Indicates "symbolic" linking. [sup]
const DT_SYMBOLIC DynTag

// Address of ElfNN_Rel relocations.
const DT_REL DynTag

// Total size of ElfNN_Rel relocations.
const DT_RELSZ DynTag

// Size of each ElfNN_Rel relocation.
const DT_RELENT DynTag

// Type of relocation used for PLT.
const DT_PLTREL DynTag

// Reserved (not used).
const DT_DEBUG DynTag

// Indicates there may be relocations in non-writable segments. [sup]
const DT_TEXTREL DynTag

// Address of PLT relocations.
const DT_JMPREL DynTag

// [sup]
const DT_BIND_NOW DynTag

// Address of the array of pointers to initialization functions
const DT_INIT_ARRAY DynTag

// Address of the array of pointers to termination functions
const DT_FINI_ARRAY DynTag

// Size in bytes of the array of initialization functions.
const DT_INIT_ARRAYSZ DynTag

// Size in bytes of the array of termination functions.
const DT_FINI_ARRAYSZ DynTag

// String table offset of a null-terminated library search path string.
const DT_RUNPATH DynTag

// Object specific flag values.
const DT_FLAGS DynTag

// Values greater than or equal to DT_ENCODING and less than DT_LOOS follow the rules for the interpretation of the d_un union as follows: even == 'd_ptr', even == 'd_val' or none
const DT_ENCODING DynTag

// Address of the array of pointers to pre-initialization functions.
const DT_PREINIT_ARRAY DynTag

// Size in bytes of the array of pre-initialization functions.
const DT_PREINIT_ARRAYSZ DynTag

// Address of SHT_SYMTAB_SHNDX section.
const DT_SYMTAB_SHNDX DynTag

// First OS-specific
const DT_LOOS DynTag

// Last OS-specific
const DT_HIOS DynTag

// Value `0x6ffffd00` of type `DynTag`. Compare against `elf.DT_VALRNGLO`.
const DT_VALRNGLO DynTag

// Value `0x6ffffdf5` of type `DynTag`. Compare against `elf.DT_GNU_PRELINKED`.
const DT_GNU_PRELINKED DynTag

// Value `0x6ffffdf6` of type `DynTag`. Compare against `elf.DT_GNU_CONFLICTSZ`.
const DT_GNU_CONFLICTSZ DynTag

// Value `0x6ffffdf7` of type `DynTag`. Compare against `elf.DT_GNU_LIBLISTSZ`.
const DT_GNU_LIBLISTSZ DynTag

// Value `0x6ffffdf8` of type `DynTag`. Compare against `elf.DT_CHECKSUM`.
const DT_CHECKSUM DynTag

// Value `0x6ffffdf9` of type `DynTag`. Compare against `elf.DT_PLTPADSZ`.
const DT_PLTPADSZ DynTag

// Value `0x6ffffdfa` of type `DynTag`. Compare against `elf.DT_MOVEENT`.
const DT_MOVEENT DynTag

// Value `0x6ffffdfb` of type `DynTag`. Compare against `elf.DT_MOVESZ`.
const DT_MOVESZ DynTag

// Value `0x6ffffdfc` of type `DynTag`. Compare against `elf.DT_FEATURE`.
const DT_FEATURE DynTag

// Value `0x6ffffdfd` of type `DynTag`. Compare against `elf.DT_POSFLAG_1`.
const DT_POSFLAG_1 DynTag

// Value `0x6ffffdfe` of type `DynTag`. Compare against `elf.DT_SYMINSZ`.
const DT_SYMINSZ DynTag

// Value `0x6ffffdff` of type `DynTag`. Compare against `elf.DT_SYMINENT`.
const DT_SYMINENT DynTag

// Value `0x6ffffdff` of type `DynTag`. Compare against `elf.DT_VALRNGHI`.
const DT_VALRNGHI DynTag

// Value `0x6ffffe00` of type `DynTag`. Compare against `elf.DT_ADDRRNGLO`.
const DT_ADDRRNGLO DynTag

// Value `0x6ffffef5` of type `DynTag`. Compare against `elf.DT_GNU_HASH`.
const DT_GNU_HASH DynTag

// Value `0x6ffffef6` of type `DynTag`. Compare against `elf.DT_TLSDESC_PLT`.
const DT_TLSDESC_PLT DynTag

// Value `0x6ffffef7` of type `DynTag`. Compare against `elf.DT_TLSDESC_GOT`.
const DT_TLSDESC_GOT DynTag

// Value `0x6ffffef8` of type `DynTag`. Compare against `elf.DT_GNU_CONFLICT`.
const DT_GNU_CONFLICT DynTag

// Value `0x6ffffef9` of type `DynTag`. Compare against `elf.DT_GNU_LIBLIST`.
const DT_GNU_LIBLIST DynTag

// Value `0x6ffffefa` of type `DynTag`. Compare against `elf.DT_CONFIG`.
const DT_CONFIG DynTag

// Value `0x6ffffefb` of type `DynTag`. Compare against `elf.DT_DEPAUDIT`.
const DT_DEPAUDIT DynTag

// Value `0x6ffffefc` of type `DynTag`. Compare against `elf.DT_AUDIT`.
const DT_AUDIT DynTag

// Value `0x6ffffefd` of type `DynTag`. Compare against `elf.DT_PLTPAD`.
const DT_PLTPAD DynTag

// Value `0x6ffffefe` of type `DynTag`. Compare against `elf.DT_MOVETAB`.
const DT_MOVETAB DynTag

// Value `0x6ffffeff` of type `DynTag`. Compare against `elf.DT_SYMINFO`.
const DT_SYMINFO DynTag

// Value `0x6ffffeff` of type `DynTag`. Compare against `elf.DT_ADDRRNGHI`.
const DT_ADDRRNGHI DynTag

// Value `0x6ffffff0` of type `DynTag`. Compare against `elf.DT_VERSYM`.
const DT_VERSYM DynTag

// Value `0x6ffffff9` of type `DynTag`. Compare against `elf.DT_RELACOUNT`.
const DT_RELACOUNT DynTag

// Value `0x6ffffffa` of type `DynTag`. Compare against `elf.DT_RELCOUNT`.
const DT_RELCOUNT DynTag

// Value `0x6ffffffb` of type `DynTag`. Compare against `elf.DT_FLAGS_1`.
const DT_FLAGS_1 DynTag

// Value `0x6ffffffc` of type `DynTag`. Compare against `elf.DT_VERDEF`.
const DT_VERDEF DynTag

// Value `0x6ffffffd` of type `DynTag`. Compare against `elf.DT_VERDEFNUM`.
const DT_VERDEFNUM DynTag

// Value `0x6ffffffe` of type `DynTag`. Compare against `elf.DT_VERNEED`.
const DT_VERNEED DynTag

// Value `0x6fffffff` of type `DynTag`. Compare against `elf.DT_VERNEEDNUM`.
const DT_VERNEEDNUM DynTag

// First processor-specific type.
const DT_LOPROC DynTag

// Value `0x70000001` of type `DynTag`. Compare against `elf.DT_MIPS_RLD_VERSION`.
const DT_MIPS_RLD_VERSION DynTag

// Value `0x70000002` of type `DynTag`. Compare against `elf.DT_MIPS_TIME_STAMP`.
const DT_MIPS_TIME_STAMP DynTag

// Value `0x70000003` of type `DynTag`. Compare against `elf.DT_MIPS_ICHECKSUM`.
const DT_MIPS_ICHECKSUM DynTag

// Value `0x70000004` of type `DynTag`. Compare against `elf.DT_MIPS_IVERSION`.
const DT_MIPS_IVERSION DynTag

// Value `0x70000005` of type `DynTag`. Compare against `elf.DT_MIPS_FLAGS`.
const DT_MIPS_FLAGS DynTag

// Value `0x70000006` of type `DynTag`. Compare against `elf.DT_MIPS_BASE_ADDRESS`.
const DT_MIPS_BASE_ADDRESS DynTag

// Value `0x70000007` of type `DynTag`. Compare against `elf.DT_MIPS_MSYM`.
const DT_MIPS_MSYM DynTag

// Value `0x70000008` of type `DynTag`. Compare against `elf.DT_MIPS_CONFLICT`.
const DT_MIPS_CONFLICT DynTag

// Value `0x70000009` of type `DynTag`. Compare against `elf.DT_MIPS_LIBLIST`.
const DT_MIPS_LIBLIST DynTag

// Value `0x7000000a` of type `DynTag`. Compare against `elf.DT_MIPS_LOCAL_GOTNO`.
const DT_MIPS_LOCAL_GOTNO DynTag

// Value `0x7000000b` of type `DynTag`. Compare against `elf.DT_MIPS_CONFLICTNO`.
const DT_MIPS_CONFLICTNO DynTag

// Value `0x70000010` of type `DynTag`. Compare against `elf.DT_MIPS_LIBLISTNO`.
const DT_MIPS_LIBLISTNO DynTag

// Value `0x70000011` of type `DynTag`. Compare against `elf.DT_MIPS_SYMTABNO`.
const DT_MIPS_SYMTABNO DynTag

// Value `0x70000012` of type `DynTag`. Compare against `elf.DT_MIPS_UNREFEXTNO`.
const DT_MIPS_UNREFEXTNO DynTag

// Value `0x70000013` of type `DynTag`. Compare against `elf.DT_MIPS_GOTSYM`.
const DT_MIPS_GOTSYM DynTag

// Value `0x70000014` of type `DynTag`. Compare against `elf.DT_MIPS_HIPAGENO`.
const DT_MIPS_HIPAGENO DynTag

// Value `0x70000016` of type `DynTag`. Compare against `elf.DT_MIPS_RLD_MAP`.
const DT_MIPS_RLD_MAP DynTag

// Value `0x70000017` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_CLASS`.
const DT_MIPS_DELTA_CLASS DynTag

// Value `0x70000018` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_CLASS_NO`.
const DT_MIPS_DELTA_CLASS_NO DynTag

// Value `0x70000019` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_INSTANCE`.
const DT_MIPS_DELTA_INSTANCE DynTag

// Value `0x7000001a` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_INSTANCE_NO`.
const DT_MIPS_DELTA_INSTANCE_NO DynTag

// Value `0x7000001b` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_RELOC`.
const DT_MIPS_DELTA_RELOC DynTag

// Value `0x7000001c` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_RELOC_NO`.
const DT_MIPS_DELTA_RELOC_NO DynTag

// Value `0x7000001d` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_SYM`.
const DT_MIPS_DELTA_SYM DynTag

// Value `0x7000001e` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_SYM_NO`.
const DT_MIPS_DELTA_SYM_NO DynTag

// Value `0x70000020` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_CLASSSYM`.
const DT_MIPS_DELTA_CLASSSYM DynTag

// Value `0x70000021` of type `DynTag`. Compare against `elf.DT_MIPS_DELTA_CLASSSYM_NO`.
const DT_MIPS_DELTA_CLASSSYM_NO DynTag

// Value `0x70000022` of type `DynTag`. Compare against `elf.DT_MIPS_CXX_FLAGS`.
const DT_MIPS_CXX_FLAGS DynTag

// Value `0x70000023` of type `DynTag`. Compare against `elf.DT_MIPS_PIXIE_INIT`.
const DT_MIPS_PIXIE_INIT DynTag

// Value `0x70000024` of type `DynTag`. Compare against `elf.DT_MIPS_SYMBOL_LIB`.
const DT_MIPS_SYMBOL_LIB DynTag

// Value `0x70000025` of type `DynTag`. Compare against `elf.DT_MIPS_LOCALPAGE_GOTIDX`.
const DT_MIPS_LOCALPAGE_GOTIDX DynTag

// Value `0x70000026` of type `DynTag`. Compare against `elf.DT_MIPS_LOCAL_GOTIDX`.
const DT_MIPS_LOCAL_GOTIDX DynTag

// Value `0x70000027` of type `DynTag`. Compare against `elf.DT_MIPS_HIDDEN_GOTIDX`.
const DT_MIPS_HIDDEN_GOTIDX DynTag

// Value `0x70000028` of type `DynTag`. Compare against `elf.DT_MIPS_PROTECTED_GOTIDX`.
const DT_MIPS_PROTECTED_GOTIDX DynTag

// Value `0x70000029` of type `DynTag`. Compare against `elf.DT_MIPS_OPTIONS`.
const DT_MIPS_OPTIONS DynTag

// Value `0x7000002a` of type `DynTag`. Compare against `elf.DT_MIPS_INTERFACE`.
const DT_MIPS_INTERFACE DynTag

// Value `0x7000002b` of type `DynTag`. Compare against `elf.DT_MIPS_DYNSTR_ALIGN`.
const DT_MIPS_DYNSTR_ALIGN DynTag

// Value `0x7000002c` of type `DynTag`. Compare against `elf.DT_MIPS_INTERFACE_SIZE`.
const DT_MIPS_INTERFACE_SIZE DynTag

// Value `0x7000002d` of type `DynTag`. Compare against `elf.DT_MIPS_RLD_TEXT_RESOLVE_ADDR`.
const DT_MIPS_RLD_TEXT_RESOLVE_ADDR DynTag

// Value `0x7000002e` of type `DynTag`. Compare against `elf.DT_MIPS_PERF_SUFFIX`.
const DT_MIPS_PERF_SUFFIX DynTag

// Value `0x7000002f` of type `DynTag`. Compare against `elf.DT_MIPS_COMPACT_SIZE`.
const DT_MIPS_COMPACT_SIZE DynTag

// Value `0x70000030` of type `DynTag`. Compare against `elf.DT_MIPS_GP_VALUE`.
const DT_MIPS_GP_VALUE DynTag

// Value `0x70000031` of type `DynTag`. Compare against `elf.DT_MIPS_AUX_DYNAMIC`.
const DT_MIPS_AUX_DYNAMIC DynTag

// Value `0x70000032` of type `DynTag`. Compare against `elf.DT_MIPS_PLTGOT`.
const DT_MIPS_PLTGOT DynTag

// Value `0x70000034` of type `DynTag`. Compare against `elf.DT_MIPS_RWPLT`.
const DT_MIPS_RWPLT DynTag

// Value `0x70000035` of type `DynTag`. Compare against `elf.DT_MIPS_RLD_MAP_REL`.
const DT_MIPS_RLD_MAP_REL DynTag

// Value `0x70000000` of type `DynTag`. Compare against `elf.DT_PPC_GOT`.
const DT_PPC_GOT DynTag

// Value `0x70000001` of type `DynTag`. Compare against `elf.DT_PPC_OPT`.
const DT_PPC_OPT DynTag

// Value `0x70000000` of type `DynTag`. Compare against `elf.DT_PPC64_GLINK`.
const DT_PPC64_GLINK DynTag

// Value `0x70000001` of type `DynTag`. Compare against `elf.DT_PPC64_OPD`.
const DT_PPC64_OPD DynTag

// Value `0x70000002` of type `DynTag`. Compare against `elf.DT_PPC64_OPDSZ`.
const DT_PPC64_OPDSZ DynTag

// Value `0x70000003` of type `DynTag`. Compare against `elf.DT_PPC64_OPT`.
const DT_PPC64_OPT DynTag

// Value `0x70000001` of type `DynTag`. Compare against `elf.DT_SPARC_REGISTER`.
const DT_SPARC_REGISTER DynTag

// Value `0x7ffffffd` of type `DynTag`. Compare against `elf.DT_AUXILIARY`.
const DT_AUXILIARY DynTag

// Value `0x7ffffffe` of type `DynTag`. Compare against `elf.DT_USED`.
const DT_USED DynTag

// Value `0x7fffffff` of type `DynTag`. Compare against `elf.DT_FILTER`.
const DT_FILTER DynTag

// Last processor-specific type.
const DT_HIPROC DynTag

// DT_FLAGS values.
type DynFlag struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v DynFlag) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v DynFlag) GoString() string

// Indicates that the object being loaded may make reference to the $ORIGIN substitution string
const DF_ORIGIN DynFlag

// Indicates "symbolic" linking.
const DF_SYMBOLIC DynFlag

// Indicates there may be relocations in non-writable segments.
const DF_TEXTREL DynFlag

// Indicates that the dynamic linker should process all relocations for the object containing this entry before transferring control to the program.
const DF_BIND_NOW DynFlag

// Indicates that the shared object or executable contains code using a static thread-local storage scheme.
const DF_STATIC_TLS DynFlag

// DT_FLAGS_1 values.
type DynFlag1 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v DynFlag1) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v DynFlag1) GoString() string

// Indicates that all relocations for this object must be processed before returning control to the program.
const DF_1_NOW DynFlag1

// Unused.
const DF_1_GLOBAL DynFlag1

// Indicates that the object is a member of a group.
const DF_1_GROUP DynFlag1

// Indicates that the object cannot be deleted from a process.
const DF_1_NODELETE DynFlag1

// Meaningful only for filters. Indicates that all associated filtees be processed immediately.
const DF_1_LOADFLTR DynFlag1

// Indicates that this object's initialization section be run before any other objects loaded.
const DF_1_INITFIRST DynFlag1

// Indicates that the object cannot be added to a running process with dlopen.
const DF_1_NOOPEN DynFlag1

// Indicates the object requires $ORIGIN processing.
const DF_1_ORIGIN DynFlag1

// Indicates that the object should use direct binding information.
const DF_1_DIRECT DynFlag1

// Unused.
const DF_1_TRANS DynFlag1

// Indicates that the objects symbol table is to interpose before all symbols except the primary load object, which is typically the executable.
const DF_1_INTERPOSE DynFlag1

// Indicates that the search for dependencies of this object ignores any default library search paths.
const DF_1_NODEFLIB DynFlag1

// Indicates that this object is not dumped by dldump. Candidates are objects with no relocations that might get included when generating alternative objects using.
const DF_1_NODUMP DynFlag1

// Identifies this object as a configuration alternative object generated by crle. Triggers the runtime linker to search for a configuration file $ORIGIN/ld.config.app-name.
const DF_1_CONFALT DynFlag1

// Meaningful only for filtees. Terminates a filters search for any further filtees.
const DF_1_ENDFILTEE DynFlag1

// Indicates that this object has displacement relocations applied.
const DF_1_DISPRELDNE DynFlag1

// Indicates that this object has displacement relocations pending.
const DF_1_DISPRELPND DynFlag1

// Indicates that this object contains symbols that cannot be directly bound to.
const DF_1_NODIRECT DynFlag1

// Reserved for internal use by the kernel runtime-linker.
const DF_1_IGNMULDEF DynFlag1

// Reserved for internal use by the kernel runtime-linker.
const DF_1_NOKSYMS DynFlag1

// Reserved for internal use by the kernel runtime-linker.
const DF_1_NOHDR DynFlag1

// Indicates that this object has been edited or has been modified since the objects original construction by the link-editor.
const DF_1_EDITED DynFlag1

// Reserved for internal use by the kernel runtime-linker.
const DF_1_NORELOC DynFlag1

// Indicates that the object contains individual symbols that should interpose before all symbols except the primary load object, which is typically the executable.
const DF_1_SYMINTPOSE DynFlag1

// Indicates that the executable requires global auditing.
const DF_1_GLOBAUDIT DynFlag1

// Indicates that the object defines, or makes reference to singleton symbols.
const DF_1_SINGLETON DynFlag1

// Indicates that the object is a stub.
const DF_1_STUB DynFlag1

// Indicates that the object is a position-independent executable.
const DF_1_PIE DynFlag1

// Indicates that the object is a kernel module.
const DF_1_KMOD DynFlag1

// Indicates that the object is a weak standard filter.
const DF_1_WEAKFILTER DynFlag1

// Unused.
const DF_1_NOCOMMON DynFlag1

// NType values; used in core files.
type NType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v NType) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v NType) GoString() string

// Process status.
const NT_PRSTATUS NType

// Floating point registers.
const NT_FPREGSET NType

// Process state info.
const NT_PRPSINFO NType

// Symbol Binding - ELFNN_ST_BIND - st_info
type SymBind struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SymBind) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SymBind) GoString() string

// Local symbol
const STB_LOCAL SymBind

// Global symbol
const STB_GLOBAL SymBind

// like global - lower precedence
const STB_WEAK SymBind

// Reserved range for operating system
const STB_LOOS SymBind

// specific semantics.
const STB_HIOS SymBind

// reserved range for processor
const STB_LOPROC SymBind

// specific semantics.
const STB_HIPROC SymBind

// Symbol type - ELFNN_ST_TYPE - st_info
type SymType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SymType) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SymType) GoString() string

// Unspecified type.
const STT_NOTYPE SymType

// Data object.
const STT_OBJECT SymType

// Function.
const STT_FUNC SymType

// Section.
const STT_SECTION SymType

// Source file.
const STT_FILE SymType

// Uninitialized common block.
const STT_COMMON SymType

// TLS object.
const STT_TLS SymType

// Reserved range for operating system
const STT_LOOS SymType

// specific semantics.
const STT_HIOS SymType

// reserved range for processor
const STT_LOPROC SymType

// specific semantics.
const STT_HIPROC SymType

// Non-standard symbol types.
const STT_RELC SymType

// Signed complex relocation expression.
const STT_SRELC SymType

// Indirect code object.
const STT_GNU_IFUNC SymType

// Symbol visibility - ELFNN_ST_VISIBILITY - st_other
type SymVis struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SymVis) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v SymVis) GoString() string

// Default visibility (see binding).
const STV_DEFAULT SymVis

// Special meaning in relocatable objects.
const STV_INTERNAL SymVis

// Not visible.
const STV_HIDDEN SymVis

// Visible but not preemptible.
const STV_PROTECTED SymVis

// Relocation types for x86-64.
type R_X86_64 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_X86_64) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_X86_64) GoString() string

// No relocation.
const R_X86_64_NONE R_X86_64

// Add 64 bit symbol value.
const R_X86_64_64 R_X86_64

// PC-relative 32 bit signed sym value.
const R_X86_64_PC32 R_X86_64

// PC-relative 32 bit GOT offset.
const R_X86_64_GOT32 R_X86_64

// PC-relative 32 bit PLT offset.
const R_X86_64_PLT32 R_X86_64

// Copy data from shared object.
const R_X86_64_COPY R_X86_64

// Set GOT entry to data address.
const R_X86_64_GLOB_DAT R_X86_64

// Set GOT entry to code address.
const R_X86_64_JMP_SLOT R_X86_64

// Add load address of shared object.
const R_X86_64_RELATIVE R_X86_64

// Add 32 bit signed pcrel offset to GOT.
const R_X86_64_GOTPCREL R_X86_64

// Add 32 bit zero extended symbol value
const R_X86_64_32 R_X86_64

// Add 32 bit sign extended symbol value
const R_X86_64_32S R_X86_64

// Add 16 bit zero extended symbol value
const R_X86_64_16 R_X86_64

// Add 16 bit signed extended pc relative symbol value
const R_X86_64_PC16 R_X86_64

// Add 8 bit zero extended symbol value
const R_X86_64_8 R_X86_64

// Add 8 bit signed extended pc relative symbol value
const R_X86_64_PC8 R_X86_64

// ID of module containing symbol
const R_X86_64_DTPMOD64 R_X86_64

// Offset in TLS block
const R_X86_64_DTPOFF64 R_X86_64

// Offset in static TLS block
const R_X86_64_TPOFF64 R_X86_64

// PC relative offset to GD GOT entry
const R_X86_64_TLSGD R_X86_64

// PC relative offset to LD GOT entry
const R_X86_64_TLSLD R_X86_64

// Offset in TLS block
const R_X86_64_DTPOFF32 R_X86_64

// PC relative offset to IE GOT entry
const R_X86_64_GOTTPOFF R_X86_64

// Offset in static TLS block
const R_X86_64_TPOFF32 R_X86_64

// PC relative 64-bit sign extended symbol value.
const R_X86_64_PC64 R_X86_64

// Value `25` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTOFF64`.
const R_X86_64_GOTOFF64 R_X86_64

// Value `26` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPC32`.
const R_X86_64_GOTPC32 R_X86_64

// Value `27` of type `R_X86_64`. Compare against `elf.R_X86_64_GOT64`.
const R_X86_64_GOT64 R_X86_64

// Value `28` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPCREL64`.
const R_X86_64_GOTPCREL64 R_X86_64

// Value `29` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPC64`.
const R_X86_64_GOTPC64 R_X86_64

// Value `30` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPLT64`.
const R_X86_64_GOTPLT64 R_X86_64

// Value `31` of type `R_X86_64`. Compare against `elf.R_X86_64_PLTOFF64`.
const R_X86_64_PLTOFF64 R_X86_64

// Value `32` of type `R_X86_64`. Compare against `elf.R_X86_64_SIZE32`.
const R_X86_64_SIZE32 R_X86_64

// Value `33` of type `R_X86_64`. Compare against `elf.R_X86_64_SIZE64`.
const R_X86_64_SIZE64 R_X86_64

// Value `34` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPC32_TLSDESC`.
const R_X86_64_GOTPC32_TLSDESC R_X86_64

// Value `35` of type `R_X86_64`. Compare against `elf.R_X86_64_TLSDESC_CALL`.
const R_X86_64_TLSDESC_CALL R_X86_64

// Value `36` of type `R_X86_64`. Compare against `elf.R_X86_64_TLSDESC`.
const R_X86_64_TLSDESC R_X86_64

// Value `37` of type `R_X86_64`. Compare against `elf.R_X86_64_IRELATIVE`.
const R_X86_64_IRELATIVE R_X86_64

// Value `38` of type `R_X86_64`. Compare against `elf.R_X86_64_RELATIVE64`.
const R_X86_64_RELATIVE64 R_X86_64

// Value `39` of type `R_X86_64`. Compare against `elf.R_X86_64_PC32_BND`.
const R_X86_64_PC32_BND R_X86_64

// Value `40` of type `R_X86_64`. Compare against `elf.R_X86_64_PLT32_BND`.
const R_X86_64_PLT32_BND R_X86_64

// Value `41` of type `R_X86_64`. Compare against `elf.R_X86_64_GOTPCRELX`.
const R_X86_64_GOTPCRELX R_X86_64

// Value `42` of type `R_X86_64`. Compare against `elf.R_X86_64_REX_GOTPCRELX`.
const R_X86_64_REX_GOTPCRELX R_X86_64

// Relocation types for AArch64 (aka arm64)
type R_AARCH64 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_AARCH64) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_AARCH64) GoString() string

// Value `0` of type `R_AARCH64`. Compare against `elf.R_AARCH64_NONE`.
const R_AARCH64_NONE R_AARCH64

// Value `1` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ABS32`.
const R_AARCH64_P32_ABS32 R_AARCH64

// Value `2` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ABS16`.
const R_AARCH64_P32_ABS16 R_AARCH64

// Value `3` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_PREL32`.
const R_AARCH64_P32_PREL32 R_AARCH64

// Value `4` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_PREL16`.
const R_AARCH64_P32_PREL16 R_AARCH64

// Value `5` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_MOVW_UABS_G0`.
const R_AARCH64_P32_MOVW_UABS_G0 R_AARCH64

// Value `6` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_MOVW_UABS_G0_NC`.
const R_AARCH64_P32_MOVW_UABS_G0_NC R_AARCH64

// Value `7` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_MOVW_UABS_G1`.
const R_AARCH64_P32_MOVW_UABS_G1 R_AARCH64

// Value `8` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_MOVW_SABS_G0`.
const R_AARCH64_P32_MOVW_SABS_G0 R_AARCH64

// Value `9` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LD_PREL_LO19`.
const R_AARCH64_P32_LD_PREL_LO19 R_AARCH64

// Value `10` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ADR_PREL_LO21`.
const R_AARCH64_P32_ADR_PREL_LO21 R_AARCH64

// Value `11` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ADR_PREL_PG_HI21`.
const R_AARCH64_P32_ADR_PREL_PG_HI21 R_AARCH64

// Value `12` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ADD_ABS_LO12_NC`.
const R_AARCH64_P32_ADD_ABS_LO12_NC R_AARCH64

// Value `13` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LDST8_ABS_LO12_NC`.
const R_AARCH64_P32_LDST8_ABS_LO12_NC R_AARCH64

// Value `14` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LDST16_ABS_LO12_NC`.
const R_AARCH64_P32_LDST16_ABS_LO12_NC R_AARCH64

// Value `15` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LDST32_ABS_LO12_NC`.
const R_AARCH64_P32_LDST32_ABS_LO12_NC R_AARCH64

// Value `16` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LDST64_ABS_LO12_NC`.
const R_AARCH64_P32_LDST64_ABS_LO12_NC R_AARCH64

// Value `17` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LDST128_ABS_LO12_NC`.
const R_AARCH64_P32_LDST128_ABS_LO12_NC R_AARCH64

// Value `18` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TSTBR14`.
const R_AARCH64_P32_TSTBR14 R_AARCH64

// Value `19` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_CONDBR19`.
const R_AARCH64_P32_CONDBR19 R_AARCH64

// Value `20` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_JUMP26`.
const R_AARCH64_P32_JUMP26 R_AARCH64

// Value `21` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_CALL26`.
const R_AARCH64_P32_CALL26 R_AARCH64

// Value `25` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_GOT_LD_PREL19`.
const R_AARCH64_P32_GOT_LD_PREL19 R_AARCH64

// Value `26` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_ADR_GOT_PAGE`.
const R_AARCH64_P32_ADR_GOT_PAGE R_AARCH64

// Value `27` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_LD32_GOT_LO12_NC`.
const R_AARCH64_P32_LD32_GOT_LO12_NC R_AARCH64

// Value `81` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSGD_ADR_PAGE21`.
const R_AARCH64_P32_TLSGD_ADR_PAGE21 R_AARCH64

// Value `82` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSGD_ADD_LO12_NC`.
const R_AARCH64_P32_TLSGD_ADD_LO12_NC R_AARCH64

// Value `103` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSIE_ADR_GOTTPREL_PAGE21`.
const R_AARCH64_P32_TLSIE_ADR_GOTTPREL_PAGE21 R_AARCH64

// Value `104` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSIE_LD32_GOTTPREL_LO12_NC`.
const R_AARCH64_P32_TLSIE_LD32_GOTTPREL_LO12_NC R_AARCH64

// Value `105` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSIE_LD_GOTTPREL_PREL19`.
const R_AARCH64_P32_TLSIE_LD_GOTTPREL_PREL19 R_AARCH64

// Value `106` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_MOVW_TPREL_G1`.
const R_AARCH64_P32_TLSLE_MOVW_TPREL_G1 R_AARCH64

// Value `107` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_MOVW_TPREL_G0`.
const R_AARCH64_P32_TLSLE_MOVW_TPREL_G0 R_AARCH64

// Value `108` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_MOVW_TPREL_G0_NC`.
const R_AARCH64_P32_TLSLE_MOVW_TPREL_G0_NC R_AARCH64

// Value `109` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_ADD_TPREL_HI12`.
const R_AARCH64_P32_TLSLE_ADD_TPREL_HI12 R_AARCH64

// Value `110` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_ADD_TPREL_LO12`.
const R_AARCH64_P32_TLSLE_ADD_TPREL_LO12 R_AARCH64

// Value `111` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSLE_ADD_TPREL_LO12_NC`.
const R_AARCH64_P32_TLSLE_ADD_TPREL_LO12_NC R_AARCH64

// Value `122` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_LD_PREL19`.
const R_AARCH64_P32_TLSDESC_LD_PREL19 R_AARCH64

// Value `123` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_ADR_PREL21`.
const R_AARCH64_P32_TLSDESC_ADR_PREL21 R_AARCH64

// Value `124` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_ADR_PAGE21`.
const R_AARCH64_P32_TLSDESC_ADR_PAGE21 R_AARCH64

// Value `125` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_LD32_LO12_NC`.
const R_AARCH64_P32_TLSDESC_LD32_LO12_NC R_AARCH64

// Value `126` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_ADD_LO12_NC`.
const R_AARCH64_P32_TLSDESC_ADD_LO12_NC R_AARCH64

// Value `127` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC_CALL`.
const R_AARCH64_P32_TLSDESC_CALL R_AARCH64

// Value `180` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_COPY`.
const R_AARCH64_P32_COPY R_AARCH64

// Value `181` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_GLOB_DAT`.
const R_AARCH64_P32_GLOB_DAT R_AARCH64

// Value `182` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_JUMP_SLOT`.
const R_AARCH64_P32_JUMP_SLOT R_AARCH64

// Value `183` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_RELATIVE`.
const R_AARCH64_P32_RELATIVE R_AARCH64

// Value `184` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLS_DTPMOD`.
const R_AARCH64_P32_TLS_DTPMOD R_AARCH64

// Value `185` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLS_DTPREL`.
const R_AARCH64_P32_TLS_DTPREL R_AARCH64

// Value `186` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLS_TPREL`.
const R_AARCH64_P32_TLS_TPREL R_AARCH64

// Value `187` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_TLSDESC`.
const R_AARCH64_P32_TLSDESC R_AARCH64

// Value `188` of type `R_AARCH64`. Compare against `elf.R_AARCH64_P32_IRELATIVE`.
const R_AARCH64_P32_IRELATIVE R_AARCH64

// Value `256` of type `R_AARCH64`. Compare against `elf.R_AARCH64_NULL`.
const R_AARCH64_NULL R_AARCH64

// Value `257` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ABS64`.
const R_AARCH64_ABS64 R_AARCH64

// Value `258` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ABS32`.
const R_AARCH64_ABS32 R_AARCH64

// Value `259` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ABS16`.
const R_AARCH64_ABS16 R_AARCH64

// Value `260` of type `R_AARCH64`. Compare against `elf.R_AARCH64_PREL64`.
const R_AARCH64_PREL64 R_AARCH64

// Value `261` of type `R_AARCH64`. Compare against `elf.R_AARCH64_PREL32`.
const R_AARCH64_PREL32 R_AARCH64

// Value `262` of type `R_AARCH64`. Compare against `elf.R_AARCH64_PREL16`.
const R_AARCH64_PREL16 R_AARCH64

// Value `263` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G0`.
const R_AARCH64_MOVW_UABS_G0 R_AARCH64

// Value `264` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G0_NC`.
const R_AARCH64_MOVW_UABS_G0_NC R_AARCH64

// Value `265` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G1`.
const R_AARCH64_MOVW_UABS_G1 R_AARCH64

// Value `266` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G1_NC`.
const R_AARCH64_MOVW_UABS_G1_NC R_AARCH64

// Value `267` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G2`.
const R_AARCH64_MOVW_UABS_G2 R_AARCH64

// Value `268` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G2_NC`.
const R_AARCH64_MOVW_UABS_G2_NC R_AARCH64

// Value `269` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_UABS_G3`.
const R_AARCH64_MOVW_UABS_G3 R_AARCH64

// Value `270` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_SABS_G0`.
const R_AARCH64_MOVW_SABS_G0 R_AARCH64

// Value `271` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_SABS_G1`.
const R_AARCH64_MOVW_SABS_G1 R_AARCH64

// Value `272` of type `R_AARCH64`. Compare against `elf.R_AARCH64_MOVW_SABS_G2`.
const R_AARCH64_MOVW_SABS_G2 R_AARCH64

// Value `273` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LD_PREL_LO19`.
const R_AARCH64_LD_PREL_LO19 R_AARCH64

// Value `274` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ADR_PREL_LO21`.
const R_AARCH64_ADR_PREL_LO21 R_AARCH64

// Value `275` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ADR_PREL_PG_HI21`.
const R_AARCH64_ADR_PREL_PG_HI21 R_AARCH64

// Value `276` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ADR_PREL_PG_HI21_NC`.
const R_AARCH64_ADR_PREL_PG_HI21_NC R_AARCH64

// Value `277` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ADD_ABS_LO12_NC`.
const R_AARCH64_ADD_ABS_LO12_NC R_AARCH64

// Value `278` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LDST8_ABS_LO12_NC`.
const R_AARCH64_LDST8_ABS_LO12_NC R_AARCH64

// Value `279` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TSTBR14`.
const R_AARCH64_TSTBR14 R_AARCH64

// Value `280` of type `R_AARCH64`. Compare against `elf.R_AARCH64_CONDBR19`.
const R_AARCH64_CONDBR19 R_AARCH64

// Value `282` of type `R_AARCH64`. Compare against `elf.R_AARCH64_JUMP26`.
const R_AARCH64_JUMP26 R_AARCH64

// Value `283` of type `R_AARCH64`. Compare against `elf.R_AARCH64_CALL26`.
const R_AARCH64_CALL26 R_AARCH64

// Value `284` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LDST16_ABS_LO12_NC`.
const R_AARCH64_LDST16_ABS_LO12_NC R_AARCH64

// Value `285` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LDST32_ABS_LO12_NC`.
const R_AARCH64_LDST32_ABS_LO12_NC R_AARCH64

// Value `286` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LDST64_ABS_LO12_NC`.
const R_AARCH64_LDST64_ABS_LO12_NC R_AARCH64

// Value `299` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LDST128_ABS_LO12_NC`.
const R_AARCH64_LDST128_ABS_LO12_NC R_AARCH64

// Value `309` of type `R_AARCH64`. Compare against `elf.R_AARCH64_GOT_LD_PREL19`.
const R_AARCH64_GOT_LD_PREL19 R_AARCH64

// Value `310` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LD64_GOTOFF_LO15`.
const R_AARCH64_LD64_GOTOFF_LO15 R_AARCH64

// Value `311` of type `R_AARCH64`. Compare against `elf.R_AARCH64_ADR_GOT_PAGE`.
const R_AARCH64_ADR_GOT_PAGE R_AARCH64

// Value `312` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LD64_GOT_LO12_NC`.
const R_AARCH64_LD64_GOT_LO12_NC R_AARCH64

// Value `313` of type `R_AARCH64`. Compare against `elf.R_AARCH64_LD64_GOTPAGE_LO15`.
const R_AARCH64_LD64_GOTPAGE_LO15 R_AARCH64

// Value `512` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSGD_ADR_PREL21`.
const R_AARCH64_TLSGD_ADR_PREL21 R_AARCH64

// Value `513` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSGD_ADR_PAGE21`.
const R_AARCH64_TLSGD_ADR_PAGE21 R_AARCH64

// Value `514` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSGD_ADD_LO12_NC`.
const R_AARCH64_TLSGD_ADD_LO12_NC R_AARCH64

// Value `515` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSGD_MOVW_G1`.
const R_AARCH64_TLSGD_MOVW_G1 R_AARCH64

// Value `516` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSGD_MOVW_G0_NC`.
const R_AARCH64_TLSGD_MOVW_G0_NC R_AARCH64

// Value `517` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLD_ADR_PREL21`.
const R_AARCH64_TLSLD_ADR_PREL21 R_AARCH64

// Value `518` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLD_ADR_PAGE21`.
const R_AARCH64_TLSLD_ADR_PAGE21 R_AARCH64

// Value `539` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSIE_MOVW_GOTTPREL_G1`.
const R_AARCH64_TLSIE_MOVW_GOTTPREL_G1 R_AARCH64

// Value `540` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSIE_MOVW_GOTTPREL_G0_NC`.
const R_AARCH64_TLSIE_MOVW_GOTTPREL_G0_NC R_AARCH64

// Value `541` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSIE_ADR_GOTTPREL_PAGE21`.
const R_AARCH64_TLSIE_ADR_GOTTPREL_PAGE21 R_AARCH64

// Value `542` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSIE_LD64_GOTTPREL_LO12_NC`.
const R_AARCH64_TLSIE_LD64_GOTTPREL_LO12_NC R_AARCH64

// Value `543` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSIE_LD_GOTTPREL_PREL19`.
const R_AARCH64_TLSIE_LD_GOTTPREL_PREL19 R_AARCH64

// Value `544` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_MOVW_TPREL_G2`.
const R_AARCH64_TLSLE_MOVW_TPREL_G2 R_AARCH64

// Value `545` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_MOVW_TPREL_G1`.
const R_AARCH64_TLSLE_MOVW_TPREL_G1 R_AARCH64

// Value `546` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_MOVW_TPREL_G1_NC`.
const R_AARCH64_TLSLE_MOVW_TPREL_G1_NC R_AARCH64

// Value `547` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_MOVW_TPREL_G0`.
const R_AARCH64_TLSLE_MOVW_TPREL_G0 R_AARCH64

// Value `548` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_MOVW_TPREL_G0_NC`.
const R_AARCH64_TLSLE_MOVW_TPREL_G0_NC R_AARCH64

// Value `549` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_ADD_TPREL_HI12`.
const R_AARCH64_TLSLE_ADD_TPREL_HI12 R_AARCH64

// Value `550` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_ADD_TPREL_LO12`.
const R_AARCH64_TLSLE_ADD_TPREL_LO12 R_AARCH64

// Value `551` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_ADD_TPREL_LO12_NC`.
const R_AARCH64_TLSLE_ADD_TPREL_LO12_NC R_AARCH64

// Value `560` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_LD_PREL19`.
const R_AARCH64_TLSDESC_LD_PREL19 R_AARCH64

// Value `561` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_ADR_PREL21`.
const R_AARCH64_TLSDESC_ADR_PREL21 R_AARCH64

// Value `562` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_ADR_PAGE21`.
const R_AARCH64_TLSDESC_ADR_PAGE21 R_AARCH64

// Value `563` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_LD64_LO12_NC`.
const R_AARCH64_TLSDESC_LD64_LO12_NC R_AARCH64

// Value `564` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_ADD_LO12_NC`.
const R_AARCH64_TLSDESC_ADD_LO12_NC R_AARCH64

// Value `565` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_OFF_G1`.
const R_AARCH64_TLSDESC_OFF_G1 R_AARCH64

// Value `566` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_OFF_G0_NC`.
const R_AARCH64_TLSDESC_OFF_G0_NC R_AARCH64

// Value `567` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_LDR`.
const R_AARCH64_TLSDESC_LDR R_AARCH64

// Value `568` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_ADD`.
const R_AARCH64_TLSDESC_ADD R_AARCH64

// Value `569` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC_CALL`.
const R_AARCH64_TLSDESC_CALL R_AARCH64

// Value `570` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_LDST128_TPREL_LO12`.
const R_AARCH64_TLSLE_LDST128_TPREL_LO12 R_AARCH64

// Value `571` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLE_LDST128_TPREL_LO12_NC`.
const R_AARCH64_TLSLE_LDST128_TPREL_LO12_NC R_AARCH64

// Value `572` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLD_LDST128_DTPREL_LO12`.
const R_AARCH64_TLSLD_LDST128_DTPREL_LO12 R_AARCH64

// Value `573` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSLD_LDST128_DTPREL_LO12_NC`.
const R_AARCH64_TLSLD_LDST128_DTPREL_LO12_NC R_AARCH64

// Value `1024` of type `R_AARCH64`. Compare against `elf.R_AARCH64_COPY`.
const R_AARCH64_COPY R_AARCH64

// Value `1025` of type `R_AARCH64`. Compare against `elf.R_AARCH64_GLOB_DAT`.
const R_AARCH64_GLOB_DAT R_AARCH64

// Value `1026` of type `R_AARCH64`. Compare against `elf.R_AARCH64_JUMP_SLOT`.
const R_AARCH64_JUMP_SLOT R_AARCH64

// Value `1027` of type `R_AARCH64`. Compare against `elf.R_AARCH64_RELATIVE`.
const R_AARCH64_RELATIVE R_AARCH64

// Value `1028` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLS_DTPMOD64`.
const R_AARCH64_TLS_DTPMOD64 R_AARCH64

// Value `1029` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLS_DTPREL64`.
const R_AARCH64_TLS_DTPREL64 R_AARCH64

// Value `1030` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLS_TPREL64`.
const R_AARCH64_TLS_TPREL64 R_AARCH64

// Value `1031` of type `R_AARCH64`. Compare against `elf.R_AARCH64_TLSDESC`.
const R_AARCH64_TLSDESC R_AARCH64

// Value `1032` of type `R_AARCH64`. Compare against `elf.R_AARCH64_IRELATIVE`.
const R_AARCH64_IRELATIVE R_AARCH64

// Relocation types for Alpha.
type R_ALPHA struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_ALPHA) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_ALPHA) GoString() string

// No reloc
const R_ALPHA_NONE R_ALPHA

// Direct 32 bit
const R_ALPHA_REFLONG R_ALPHA

// Direct 64 bit
const R_ALPHA_REFQUAD R_ALPHA

// GP relative 32 bit
const R_ALPHA_GPREL32 R_ALPHA

// GP relative 16 bit w/optimization
const R_ALPHA_LITERAL R_ALPHA

// Optimization hint for LITERAL
const R_ALPHA_LITUSE R_ALPHA

// Add displacement to GP
const R_ALPHA_GPDISP R_ALPHA

// PC+4 relative 23 bit shifted
const R_ALPHA_BRADDR R_ALPHA

// PC+4 relative 16 bit shifted
const R_ALPHA_HINT R_ALPHA

// PC relative 16 bit
const R_ALPHA_SREL16 R_ALPHA

// PC relative 32 bit
const R_ALPHA_SREL32 R_ALPHA

// PC relative 64 bit
const R_ALPHA_SREL64 R_ALPHA

// OP stack push
const R_ALPHA_OP_PUSH R_ALPHA

// OP stack pop and store
const R_ALPHA_OP_STORE R_ALPHA

// OP stack subtract
const R_ALPHA_OP_PSUB R_ALPHA

// OP stack right shift
const R_ALPHA_OP_PRSHIFT R_ALPHA

// Value `16` of type `R_ALPHA`. Compare against `elf.R_ALPHA_GPVALUE`.
const R_ALPHA_GPVALUE R_ALPHA

// Value `17` of type `R_ALPHA`. Compare against `elf.R_ALPHA_GPRELHIGH`.
const R_ALPHA_GPRELHIGH R_ALPHA

// Value `18` of type `R_ALPHA`. Compare against `elf.R_ALPHA_GPRELLOW`.
const R_ALPHA_GPRELLOW R_ALPHA

// Value `19` of type `R_ALPHA`. Compare against `elf.R_ALPHA_IMMED_GP_16`.
const R_ALPHA_IMMED_GP_16 R_ALPHA

// Value `20` of type `R_ALPHA`. Compare against `elf.R_ALPHA_IMMED_GP_HI32`.
const R_ALPHA_IMMED_GP_HI32 R_ALPHA

// Value `21` of type `R_ALPHA`. Compare against `elf.R_ALPHA_IMMED_SCN_HI32`.
const R_ALPHA_IMMED_SCN_HI32 R_ALPHA

// Value `22` of type `R_ALPHA`. Compare against `elf.R_ALPHA_IMMED_BR_HI32`.
const R_ALPHA_IMMED_BR_HI32 R_ALPHA

// Value `23` of type `R_ALPHA`. Compare against `elf.R_ALPHA_IMMED_LO32`.
const R_ALPHA_IMMED_LO32 R_ALPHA

// Copy symbol at runtime
const R_ALPHA_COPY R_ALPHA

// Create GOT entry
const R_ALPHA_GLOB_DAT R_ALPHA

// Create PLT entry
const R_ALPHA_JMP_SLOT R_ALPHA

// Adjust by program base
const R_ALPHA_RELATIVE R_ALPHA

// Relocation types for ARM.
type R_ARM struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_ARM) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_ARM) GoString() string

// No relocation.
const R_ARM_NONE R_ARM

// Value `1` of type `R_ARM`. Compare against `elf.R_ARM_PC24`.
const R_ARM_PC24 R_ARM

// Value `2` of type `R_ARM`. Compare against `elf.R_ARM_ABS32`.
const R_ARM_ABS32 R_ARM

// Value `3` of type `R_ARM`. Compare against `elf.R_ARM_REL32`.
const R_ARM_REL32 R_ARM

// Value `4` of type `R_ARM`. Compare against `elf.R_ARM_PC13`.
const R_ARM_PC13 R_ARM

// Value `5` of type `R_ARM`. Compare against `elf.R_ARM_ABS16`.
const R_ARM_ABS16 R_ARM

// Value `6` of type `R_ARM`. Compare against `elf.R_ARM_ABS12`.
const R_ARM_ABS12 R_ARM

// Value `7` of type `R_ARM`. Compare against `elf.R_ARM_THM_ABS5`.
const R_ARM_THM_ABS5 R_ARM

// Value `8` of type `R_ARM`. Compare against `elf.R_ARM_ABS8`.
const R_ARM_ABS8 R_ARM

// Value `9` of type `R_ARM`. Compare against `elf.R_ARM_SBREL32`.
const R_ARM_SBREL32 R_ARM

// Value `10` of type `R_ARM`. Compare against `elf.R_ARM_THM_PC22`.
const R_ARM_THM_PC22 R_ARM

// Value `11` of type `R_ARM`. Compare against `elf.R_ARM_THM_PC8`.
const R_ARM_THM_PC8 R_ARM

// Value `12` of type `R_ARM`. Compare against `elf.R_ARM_AMP_VCALL9`.
const R_ARM_AMP_VCALL9 R_ARM

// Value `13` of type `R_ARM`. Compare against `elf.R_ARM_SWI24`.
const R_ARM_SWI24 R_ARM

// Value `14` of type `R_ARM`. Compare against `elf.R_ARM_THM_SWI8`.
const R_ARM_THM_SWI8 R_ARM

// Value `15` of type `R_ARM`. Compare against `elf.R_ARM_XPC25`.
const R_ARM_XPC25 R_ARM

// Value `16` of type `R_ARM`. Compare against `elf.R_ARM_THM_XPC22`.
const R_ARM_THM_XPC22 R_ARM

// Value `17` of type `R_ARM`. Compare against `elf.R_ARM_TLS_DTPMOD32`.
const R_ARM_TLS_DTPMOD32 R_ARM

// Value `18` of type `R_ARM`. Compare against `elf.R_ARM_TLS_DTPOFF32`.
const R_ARM_TLS_DTPOFF32 R_ARM

// Value `19` of type `R_ARM`. Compare against `elf.R_ARM_TLS_TPOFF32`.
const R_ARM_TLS_TPOFF32 R_ARM

// Copy data from shared object.
const R_ARM_COPY R_ARM

// Set GOT entry to data address.
const R_ARM_GLOB_DAT R_ARM

// Set GOT entry to code address.
const R_ARM_JUMP_SLOT R_ARM

// Add load address of shared object.
const R_ARM_RELATIVE R_ARM

// Add GOT-relative symbol address.
const R_ARM_GOTOFF R_ARM

// Add PC-relative GOT table address.
const R_ARM_GOTPC R_ARM

// Add PC-relative GOT offset.
const R_ARM_GOT32 R_ARM

// Add PC-relative PLT offset.
const R_ARM_PLT32 R_ARM

// Value `28` of type `R_ARM`. Compare against `elf.R_ARM_CALL`.
const R_ARM_CALL R_ARM

// Value `29` of type `R_ARM`. Compare against `elf.R_ARM_JUMP24`.
const R_ARM_JUMP24 R_ARM

// Value `30` of type `R_ARM`. Compare against `elf.R_ARM_THM_JUMP24`.
const R_ARM_THM_JUMP24 R_ARM

// Value `31` of type `R_ARM`. Compare against `elf.R_ARM_BASE_ABS`.
const R_ARM_BASE_ABS R_ARM

// Value `32` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PCREL_7_0`.
const R_ARM_ALU_PCREL_7_0 R_ARM

// Value `33` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PCREL_15_8`.
const R_ARM_ALU_PCREL_15_8 R_ARM

// Value `34` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PCREL_23_15`.
const R_ARM_ALU_PCREL_23_15 R_ARM

// Value `35` of type `R_ARM`. Compare against `elf.R_ARM_LDR_SBREL_11_10_NC`.
const R_ARM_LDR_SBREL_11_10_NC R_ARM

// Value `36` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SBREL_19_12_NC`.
const R_ARM_ALU_SBREL_19_12_NC R_ARM

// Value `37` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SBREL_27_20_CK`.
const R_ARM_ALU_SBREL_27_20_CK R_ARM

// Value `38` of type `R_ARM`. Compare against `elf.R_ARM_TARGET1`.
const R_ARM_TARGET1 R_ARM

// Value `39` of type `R_ARM`. Compare against `elf.R_ARM_SBREL31`.
const R_ARM_SBREL31 R_ARM

// Value `40` of type `R_ARM`. Compare against `elf.R_ARM_V4BX`.
const R_ARM_V4BX R_ARM

// Value `41` of type `R_ARM`. Compare against `elf.R_ARM_TARGET2`.
const R_ARM_TARGET2 R_ARM

// Value `42` of type `R_ARM`. Compare against `elf.R_ARM_PREL31`.
const R_ARM_PREL31 R_ARM

// Value `43` of type `R_ARM`. Compare against `elf.R_ARM_MOVW_ABS_NC`.
const R_ARM_MOVW_ABS_NC R_ARM

// Value `44` of type `R_ARM`. Compare against `elf.R_ARM_MOVT_ABS`.
const R_ARM_MOVT_ABS R_ARM

// Value `45` of type `R_ARM`. Compare against `elf.R_ARM_MOVW_PREL_NC`.
const R_ARM_MOVW_PREL_NC R_ARM

// Value `46` of type `R_ARM`. Compare against `elf.R_ARM_MOVT_PREL`.
const R_ARM_MOVT_PREL R_ARM

// Value `47` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVW_ABS_NC`.
const R_ARM_THM_MOVW_ABS_NC R_ARM

// Value `48` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVT_ABS`.
const R_ARM_THM_MOVT_ABS R_ARM

// Value `49` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVW_PREL_NC`.
const R_ARM_THM_MOVW_PREL_NC R_ARM

// Value `50` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVT_PREL`.
const R_ARM_THM_MOVT_PREL R_ARM

// Value `51` of type `R_ARM`. Compare against `elf.R_ARM_THM_JUMP19`.
const R_ARM_THM_JUMP19 R_ARM

// Value `52` of type `R_ARM`. Compare against `elf.R_ARM_THM_JUMP6`.
const R_ARM_THM_JUMP6 R_ARM

// Value `53` of type `R_ARM`. Compare against `elf.R_ARM_THM_ALU_PREL_11_0`.
const R_ARM_THM_ALU_PREL_11_0 R_ARM

// Value `54` of type `R_ARM`. Compare against `elf.R_ARM_THM_PC12`.
const R_ARM_THM_PC12 R_ARM

// Value `55` of type `R_ARM`. Compare against `elf.R_ARM_ABS32_NOI`.
const R_ARM_ABS32_NOI R_ARM

// Value `56` of type `R_ARM`. Compare against `elf.R_ARM_REL32_NOI`.
const R_ARM_REL32_NOI R_ARM

// Value `57` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PC_G0_NC`.
const R_ARM_ALU_PC_G0_NC R_ARM

// Value `58` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PC_G0`.
const R_ARM_ALU_PC_G0 R_ARM

// Value `59` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PC_G1_NC`.
const R_ARM_ALU_PC_G1_NC R_ARM

// Value `60` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PC_G1`.
const R_ARM_ALU_PC_G1 R_ARM

// Value `61` of type `R_ARM`. Compare against `elf.R_ARM_ALU_PC_G2`.
const R_ARM_ALU_PC_G2 R_ARM

// Value `62` of type `R_ARM`. Compare against `elf.R_ARM_LDR_PC_G1`.
const R_ARM_LDR_PC_G1 R_ARM

// Value `63` of type `R_ARM`. Compare against `elf.R_ARM_LDR_PC_G2`.
const R_ARM_LDR_PC_G2 R_ARM

// Value `64` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_PC_G0`.
const R_ARM_LDRS_PC_G0 R_ARM

// Value `65` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_PC_G1`.
const R_ARM_LDRS_PC_G1 R_ARM

// Value `66` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_PC_G2`.
const R_ARM_LDRS_PC_G2 R_ARM

// Value `67` of type `R_ARM`. Compare against `elf.R_ARM_LDC_PC_G0`.
const R_ARM_LDC_PC_G0 R_ARM

// Value `68` of type `R_ARM`. Compare against `elf.R_ARM_LDC_PC_G1`.
const R_ARM_LDC_PC_G1 R_ARM

// Value `69` of type `R_ARM`. Compare against `elf.R_ARM_LDC_PC_G2`.
const R_ARM_LDC_PC_G2 R_ARM

// Value `70` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SB_G0_NC`.
const R_ARM_ALU_SB_G0_NC R_ARM

// Value `71` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SB_G0`.
const R_ARM_ALU_SB_G0 R_ARM

// Value `72` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SB_G1_NC`.
const R_ARM_ALU_SB_G1_NC R_ARM

// Value `73` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SB_G1`.
const R_ARM_ALU_SB_G1 R_ARM

// Value `74` of type `R_ARM`. Compare against `elf.R_ARM_ALU_SB_G2`.
const R_ARM_ALU_SB_G2 R_ARM

// Value `75` of type `R_ARM`. Compare against `elf.R_ARM_LDR_SB_G0`.
const R_ARM_LDR_SB_G0 R_ARM

// Value `76` of type `R_ARM`. Compare against `elf.R_ARM_LDR_SB_G1`.
const R_ARM_LDR_SB_G1 R_ARM

// Value `77` of type `R_ARM`. Compare against `elf.R_ARM_LDR_SB_G2`.
const R_ARM_LDR_SB_G2 R_ARM

// Value `78` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_SB_G0`.
const R_ARM_LDRS_SB_G0 R_ARM

// Value `79` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_SB_G1`.
const R_ARM_LDRS_SB_G1 R_ARM

// Value `80` of type `R_ARM`. Compare against `elf.R_ARM_LDRS_SB_G2`.
const R_ARM_LDRS_SB_G2 R_ARM

// Value `81` of type `R_ARM`. Compare against `elf.R_ARM_LDC_SB_G0`.
const R_ARM_LDC_SB_G0 R_ARM

// Value `82` of type `R_ARM`. Compare against `elf.R_ARM_LDC_SB_G1`.
const R_ARM_LDC_SB_G1 R_ARM

// Value `83` of type `R_ARM`. Compare against `elf.R_ARM_LDC_SB_G2`.
const R_ARM_LDC_SB_G2 R_ARM

// Value `84` of type `R_ARM`. Compare against `elf.R_ARM_MOVW_BREL_NC`.
const R_ARM_MOVW_BREL_NC R_ARM

// Value `85` of type `R_ARM`. Compare against `elf.R_ARM_MOVT_BREL`.
const R_ARM_MOVT_BREL R_ARM

// Value `86` of type `R_ARM`. Compare against `elf.R_ARM_MOVW_BREL`.
const R_ARM_MOVW_BREL R_ARM

// Value `87` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVW_BREL_NC`.
const R_ARM_THM_MOVW_BREL_NC R_ARM

// Value `88` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVT_BREL`.
const R_ARM_THM_MOVT_BREL R_ARM

// Value `89` of type `R_ARM`. Compare against `elf.R_ARM_THM_MOVW_BREL`.
const R_ARM_THM_MOVW_BREL R_ARM

// Value `90` of type `R_ARM`. Compare against `elf.R_ARM_TLS_GOTDESC`.
const R_ARM_TLS_GOTDESC R_ARM

// Value `91` of type `R_ARM`. Compare against `elf.R_ARM_TLS_CALL`.
const R_ARM_TLS_CALL R_ARM

// Value `92` of type `R_ARM`. Compare against `elf.R_ARM_TLS_DESCSEQ`.
const R_ARM_TLS_DESCSEQ R_ARM

// Value `93` of type `R_ARM`. Compare against `elf.R_ARM_THM_TLS_CALL`.
const R_ARM_THM_TLS_CALL R_ARM

// Value `94` of type `R_ARM`. Compare against `elf.R_ARM_PLT32_ABS`.
const R_ARM_PLT32_ABS R_ARM

// Value `95` of type `R_ARM`. Compare against `elf.R_ARM_GOT_ABS`.
const R_ARM_GOT_ABS R_ARM

// Value `96` of type `R_ARM`. Compare against `elf.R_ARM_GOT_PREL`.
const R_ARM_GOT_PREL R_ARM

// Value `97` of type `R_ARM`. Compare against `elf.R_ARM_GOT_BREL12`.
const R_ARM_GOT_BREL12 R_ARM

// Value `98` of type `R_ARM`. Compare against `elf.R_ARM_GOTOFF12`.
const R_ARM_GOTOFF12 R_ARM

// Value `99` of type `R_ARM`. Compare against `elf.R_ARM_GOTRELAX`.
const R_ARM_GOTRELAX R_ARM

// Value `100` of type `R_ARM`. Compare against `elf.R_ARM_GNU_VTENTRY`.
const R_ARM_GNU_VTENTRY R_ARM

// Value `101` of type `R_ARM`. Compare against `elf.R_ARM_GNU_VTINHERIT`.
const R_ARM_GNU_VTINHERIT R_ARM

// Value `102` of type `R_ARM`. Compare against `elf.R_ARM_THM_JUMP11`.
const R_ARM_THM_JUMP11 R_ARM

// Value `103` of type `R_ARM`. Compare against `elf.R_ARM_THM_JUMP8`.
const R_ARM_THM_JUMP8 R_ARM

// Value `104` of type `R_ARM`. Compare against `elf.R_ARM_TLS_GD32`.
const R_ARM_TLS_GD32 R_ARM

// Value `105` of type `R_ARM`. Compare against `elf.R_ARM_TLS_LDM32`.
const R_ARM_TLS_LDM32 R_ARM

// Value `106` of type `R_ARM`. Compare against `elf.R_ARM_TLS_LDO32`.
const R_ARM_TLS_LDO32 R_ARM

// Value `107` of type `R_ARM`. Compare against `elf.R_ARM_TLS_IE32`.
const R_ARM_TLS_IE32 R_ARM

// Value `108` of type `R_ARM`. Compare against `elf.R_ARM_TLS_LE32`.
const R_ARM_TLS_LE32 R_ARM

// Value `109` of type `R_ARM`. Compare against `elf.R_ARM_TLS_LDO12`.
const R_ARM_TLS_LDO12 R_ARM

// Value `110` of type `R_ARM`. Compare against `elf.R_ARM_TLS_LE12`.
const R_ARM_TLS_LE12 R_ARM

// Value `111` of type `R_ARM`. Compare against `elf.R_ARM_TLS_IE12GP`.
const R_ARM_TLS_IE12GP R_ARM

// Value `112` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_0`.
const R_ARM_PRIVATE_0 R_ARM

// Value `113` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_1`.
const R_ARM_PRIVATE_1 R_ARM

// Value `114` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_2`.
const R_ARM_PRIVATE_2 R_ARM

// Value `115` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_3`.
const R_ARM_PRIVATE_3 R_ARM

// Value `116` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_4`.
const R_ARM_PRIVATE_4 R_ARM

// Value `117` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_5`.
const R_ARM_PRIVATE_5 R_ARM

// Value `118` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_6`.
const R_ARM_PRIVATE_6 R_ARM

// Value `119` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_7`.
const R_ARM_PRIVATE_7 R_ARM

// Value `120` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_8`.
const R_ARM_PRIVATE_8 R_ARM

// Value `121` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_9`.
const R_ARM_PRIVATE_9 R_ARM

// Value `122` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_10`.
const R_ARM_PRIVATE_10 R_ARM

// Value `123` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_11`.
const R_ARM_PRIVATE_11 R_ARM

// Value `124` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_12`.
const R_ARM_PRIVATE_12 R_ARM

// Value `125` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_13`.
const R_ARM_PRIVATE_13 R_ARM

// Value `126` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_14`.
const R_ARM_PRIVATE_14 R_ARM

// Value `127` of type `R_ARM`. Compare against `elf.R_ARM_PRIVATE_15`.
const R_ARM_PRIVATE_15 R_ARM

// Value `128` of type `R_ARM`. Compare against `elf.R_ARM_ME_TOO`.
const R_ARM_ME_TOO R_ARM

// Value `129` of type `R_ARM`. Compare against `elf.R_ARM_THM_TLS_DESCSEQ16`.
const R_ARM_THM_TLS_DESCSEQ16 R_ARM

// Value `130` of type `R_ARM`. Compare against `elf.R_ARM_THM_TLS_DESCSEQ32`.
const R_ARM_THM_TLS_DESCSEQ32 R_ARM

// Value `131` of type `R_ARM`. Compare against `elf.R_ARM_THM_GOT_BREL12`.
const R_ARM_THM_GOT_BREL12 R_ARM

// Value `132` of type `R_ARM`. Compare against `elf.R_ARM_THM_ALU_ABS_G0_NC`.
const R_ARM_THM_ALU_ABS_G0_NC R_ARM

// Value `133` of type `R_ARM`. Compare against `elf.R_ARM_THM_ALU_ABS_G1_NC`.
const R_ARM_THM_ALU_ABS_G1_NC R_ARM

// Value `134` of type `R_ARM`. Compare against `elf.R_ARM_THM_ALU_ABS_G2_NC`.
const R_ARM_THM_ALU_ABS_G2_NC R_ARM

// Value `135` of type `R_ARM`. Compare against `elf.R_ARM_THM_ALU_ABS_G3`.
const R_ARM_THM_ALU_ABS_G3 R_ARM

// Value `160` of type `R_ARM`. Compare against `elf.R_ARM_IRELATIVE`.
const R_ARM_IRELATIVE R_ARM

// Value `249` of type `R_ARM`. Compare against `elf.R_ARM_RXPC25`.
const R_ARM_RXPC25 R_ARM

// Value `250` of type `R_ARM`. Compare against `elf.R_ARM_RSBREL32`.
const R_ARM_RSBREL32 R_ARM

// Value `251` of type `R_ARM`. Compare against `elf.R_ARM_THM_RPC22`.
const R_ARM_THM_RPC22 R_ARM

// Value `252` of type `R_ARM`. Compare against `elf.R_ARM_RREL32`.
const R_ARM_RREL32 R_ARM

// Value `253` of type `R_ARM`. Compare against `elf.R_ARM_RABS32`.
const R_ARM_RABS32 R_ARM

// Value `254` of type `R_ARM`. Compare against `elf.R_ARM_RPC24`.
const R_ARM_RPC24 R_ARM

// Value `255` of type `R_ARM`. Compare against `elf.R_ARM_RBASE`.
const R_ARM_RBASE R_ARM

// Relocation types for 386.
type R_386 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_386) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_386) GoString() string

// No relocation.
const R_386_NONE R_386

// Add symbol value.
const R_386_32 R_386

// Add PC-relative symbol value.
const R_386_PC32 R_386

// Add PC-relative GOT offset.
const R_386_GOT32 R_386

// Add PC-relative PLT offset.
const R_386_PLT32 R_386

// Copy data from shared object.
const R_386_COPY R_386

// Set GOT entry to data address.
const R_386_GLOB_DAT R_386

// Set GOT entry to code address.
const R_386_JMP_SLOT R_386

// Add load address of shared object.
const R_386_RELATIVE R_386

// Add GOT-relative symbol address.
const R_386_GOTOFF R_386

// Add PC-relative GOT table address.
const R_386_GOTPC R_386

// Value `11` of type `R_386`. Compare against `elf.R_386_32PLT`.
const R_386_32PLT R_386

// Negative offset in static TLS block
const R_386_TLS_TPOFF R_386

// Absolute address of GOT for -ve static TLS
const R_386_TLS_IE R_386

// GOT entry for negative static TLS block
const R_386_TLS_GOTIE R_386

// Negative offset relative to static TLS
const R_386_TLS_LE R_386

// 32 bit offset to GOT (index,off) pair
const R_386_TLS_GD R_386

// 32 bit offset to GOT (index,zero) pair
const R_386_TLS_LDM R_386

// Value `20` of type `R_386`. Compare against `elf.R_386_16`.
const R_386_16 R_386

// Value `21` of type `R_386`. Compare against `elf.R_386_PC16`.
const R_386_PC16 R_386

// Value `22` of type `R_386`. Compare against `elf.R_386_8`.
const R_386_8 R_386

// Value `23` of type `R_386`. Compare against `elf.R_386_PC8`.
const R_386_PC8 R_386

// 32 bit offset to GOT (index,off) pair
const R_386_TLS_GD_32 R_386

// pushl instruction for Sun ABI GD sequence
const R_386_TLS_GD_PUSH R_386

// call instruction for Sun ABI GD sequence
const R_386_TLS_GD_CALL R_386

// popl instruction for Sun ABI GD sequence
const R_386_TLS_GD_POP R_386

// 32 bit offset to GOT (index,zero) pair
const R_386_TLS_LDM_32 R_386

// pushl instruction for Sun ABI LD sequence
const R_386_TLS_LDM_PUSH R_386

// call instruction for Sun ABI LD sequence
const R_386_TLS_LDM_CALL R_386

// popl instruction for Sun ABI LD sequence
const R_386_TLS_LDM_POP R_386

// 32 bit offset from start of TLS block
const R_386_TLS_LDO_32 R_386

// 32 bit offset to GOT static TLS offset entry
const R_386_TLS_IE_32 R_386

// 32 bit offset within static TLS block
const R_386_TLS_LE_32 R_386

// GOT entry containing TLS index
const R_386_TLS_DTPMOD32 R_386

// GOT entry containing TLS offset
const R_386_TLS_DTPOFF32 R_386

// GOT entry of -ve static TLS offset
const R_386_TLS_TPOFF32 R_386

// Value `38` of type `R_386`. Compare against `elf.R_386_SIZE32`.
const R_386_SIZE32 R_386

// Value `39` of type `R_386`. Compare against `elf.R_386_TLS_GOTDESC`.
const R_386_TLS_GOTDESC R_386

// Value `40` of type `R_386`. Compare against `elf.R_386_TLS_DESC_CALL`.
const R_386_TLS_DESC_CALL R_386

// Value `41` of type `R_386`. Compare against `elf.R_386_TLS_DESC`.
const R_386_TLS_DESC R_386

// Value `42` of type `R_386`. Compare against `elf.R_386_IRELATIVE`.
const R_386_IRELATIVE R_386

// Value `43` of type `R_386`. Compare against `elf.R_386_GOT32X`.
const R_386_GOT32X R_386

// Relocation types for MIPS.
type R_MIPS struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_MIPS) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_MIPS) GoString() string

// Value `0` of type `R_MIPS`. Compare against `elf.R_MIPS_NONE`.
const R_MIPS_NONE R_MIPS

// Value `1` of type `R_MIPS`. Compare against `elf.R_MIPS_16`.
const R_MIPS_16 R_MIPS

// Value `2` of type `R_MIPS`. Compare against `elf.R_MIPS_32`.
const R_MIPS_32 R_MIPS

// Value `3` of type `R_MIPS`. Compare against `elf.R_MIPS_REL32`.
const R_MIPS_REL32 R_MIPS

// Value `4` of type `R_MIPS`. Compare against `elf.R_MIPS_26`.
const R_MIPS_26 R_MIPS

// high 16 bits of symbol value
const R_MIPS_HI16 R_MIPS

// low 16 bits of symbol value
const R_MIPS_LO16 R_MIPS

// GP-relative reference
const R_MIPS_GPREL16 R_MIPS

// Reference to literal section
const R_MIPS_LITERAL R_MIPS

// Reference to global offset table
const R_MIPS_GOT16 R_MIPS

// 16 bit PC relative reference
const R_MIPS_PC16 R_MIPS

// 16 bit call through glbl offset tbl
const R_MIPS_CALL16 R_MIPS

// Value `12` of type `R_MIPS`. Compare against `elf.R_MIPS_GPREL32`.
const R_MIPS_GPREL32 R_MIPS

// Value `16` of type `R_MIPS`. Compare against `elf.R_MIPS_SHIFT5`.
const R_MIPS_SHIFT5 R_MIPS

// Value `17` of type `R_MIPS`. Compare against `elf.R_MIPS_SHIFT6`.
const R_MIPS_SHIFT6 R_MIPS

// Value `18` of type `R_MIPS`. Compare against `elf.R_MIPS_64`.
const R_MIPS_64 R_MIPS

// Value `19` of type `R_MIPS`. Compare against `elf.R_MIPS_GOT_DISP`.
const R_MIPS_GOT_DISP R_MIPS

// Value `20` of type `R_MIPS`. Compare against `elf.R_MIPS_GOT_PAGE`.
const R_MIPS_GOT_PAGE R_MIPS

// Value `21` of type `R_MIPS`. Compare against `elf.R_MIPS_GOT_OFST`.
const R_MIPS_GOT_OFST R_MIPS

// Value `22` of type `R_MIPS`. Compare against `elf.R_MIPS_GOT_HI16`.
const R_MIPS_GOT_HI16 R_MIPS

// Value `23` of type `R_MIPS`. Compare against `elf.R_MIPS_GOT_LO16`.
const R_MIPS_GOT_LO16 R_MIPS

// Value `24` of type `R_MIPS`. Compare against `elf.R_MIPS_SUB`.
const R_MIPS_SUB R_MIPS

// Value `25` of type `R_MIPS`. Compare against `elf.R_MIPS_INSERT_A`.
const R_MIPS_INSERT_A R_MIPS

// Value `26` of type `R_MIPS`. Compare against `elf.R_MIPS_INSERT_B`.
const R_MIPS_INSERT_B R_MIPS

// Value `27` of type `R_MIPS`. Compare against `elf.R_MIPS_DELETE`.
const R_MIPS_DELETE R_MIPS

// Value `28` of type `R_MIPS`. Compare against `elf.R_MIPS_HIGHER`.
const R_MIPS_HIGHER R_MIPS

// Value `29` of type `R_MIPS`. Compare against `elf.R_MIPS_HIGHEST`.
const R_MIPS_HIGHEST R_MIPS

// Value `30` of type `R_MIPS`. Compare against `elf.R_MIPS_CALL_HI16`.
const R_MIPS_CALL_HI16 R_MIPS

// Value `31` of type `R_MIPS`. Compare against `elf.R_MIPS_CALL_LO16`.
const R_MIPS_CALL_LO16 R_MIPS

// Value `32` of type `R_MIPS`. Compare against `elf.R_MIPS_SCN_DISP`.
const R_MIPS_SCN_DISP R_MIPS

// Value `33` of type `R_MIPS`. Compare against `elf.R_MIPS_REL16`.
const R_MIPS_REL16 R_MIPS

// Value `34` of type `R_MIPS`. Compare against `elf.R_MIPS_ADD_IMMEDIATE`.
const R_MIPS_ADD_IMMEDIATE R_MIPS

// Value `35` of type `R_MIPS`. Compare against `elf.R_MIPS_PJUMP`.
const R_MIPS_PJUMP R_MIPS

// Value `36` of type `R_MIPS`. Compare against `elf.R_MIPS_RELGOT`.
const R_MIPS_RELGOT R_MIPS

// Value `37` of type `R_MIPS`. Compare against `elf.R_MIPS_JALR`.
const R_MIPS_JALR R_MIPS

// Module number 32 bit
const R_MIPS_TLS_DTPMOD32 R_MIPS

// Module-relative offset 32 bit
const R_MIPS_TLS_DTPREL32 R_MIPS

// Module number 64 bit
const R_MIPS_TLS_DTPMOD64 R_MIPS

// Module-relative offset 64 bit
const R_MIPS_TLS_DTPREL64 R_MIPS

// 16 bit GOT offset for GD
const R_MIPS_TLS_GD R_MIPS

// 16 bit GOT offset for LDM
const R_MIPS_TLS_LDM R_MIPS

// Module-relative offset, high 16 bits
const R_MIPS_TLS_DTPREL_HI16 R_MIPS

// Module-relative offset, low 16 bits
const R_MIPS_TLS_DTPREL_LO16 R_MIPS

// 16 bit GOT offset for IE
const R_MIPS_TLS_GOTTPREL R_MIPS

// TP-relative offset, 32 bit
const R_MIPS_TLS_TPREL32 R_MIPS

// TP-relative offset, 64 bit
const R_MIPS_TLS_TPREL64 R_MIPS

// TP-relative offset, high 16 bits
const R_MIPS_TLS_TPREL_HI16 R_MIPS

// TP-relative offset, low 16 bits
const R_MIPS_TLS_TPREL_LO16 R_MIPS

// 32 bit PC relative reference
const R_MIPS_PC32 R_MIPS

// Relocation types for LoongArch.
type R_LARCH struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_LARCH) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_LARCH) GoString() string

// Value `0` of type `R_LARCH`. Compare against `elf.R_LARCH_NONE`.
const R_LARCH_NONE R_LARCH

// Value `1` of type `R_LARCH`. Compare against `elf.R_LARCH_32`.
const R_LARCH_32 R_LARCH

// Value `2` of type `R_LARCH`. Compare against `elf.R_LARCH_64`.
const R_LARCH_64 R_LARCH

// Value `3` of type `R_LARCH`. Compare against `elf.R_LARCH_RELATIVE`.
const R_LARCH_RELATIVE R_LARCH

// Value `4` of type `R_LARCH`. Compare against `elf.R_LARCH_COPY`.
const R_LARCH_COPY R_LARCH

// Value `5` of type `R_LARCH`. Compare against `elf.R_LARCH_JUMP_SLOT`.
const R_LARCH_JUMP_SLOT R_LARCH

// Value `6` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DTPMOD32`.
const R_LARCH_TLS_DTPMOD32 R_LARCH

// Value `7` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DTPMOD64`.
const R_LARCH_TLS_DTPMOD64 R_LARCH

// Value `8` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DTPREL32`.
const R_LARCH_TLS_DTPREL32 R_LARCH

// Value `9` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DTPREL64`.
const R_LARCH_TLS_DTPREL64 R_LARCH

// Value `10` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_TPREL32`.
const R_LARCH_TLS_TPREL32 R_LARCH

// Value `11` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_TPREL64`.
const R_LARCH_TLS_TPREL64 R_LARCH

// Value `12` of type `R_LARCH`. Compare against `elf.R_LARCH_IRELATIVE`.
const R_LARCH_IRELATIVE R_LARCH

// Value `13` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC32`.
const R_LARCH_TLS_DESC32 R_LARCH

// Value `14` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC64`.
const R_LARCH_TLS_DESC64 R_LARCH

// Value `20` of type `R_LARCH`. Compare against `elf.R_LARCH_MARK_LA`.
const R_LARCH_MARK_LA R_LARCH

// Value `21` of type `R_LARCH`. Compare against `elf.R_LARCH_MARK_PCREL`.
const R_LARCH_MARK_PCREL R_LARCH

// Value `22` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_PCREL`.
const R_LARCH_SOP_PUSH_PCREL R_LARCH

// Value `23` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_ABSOLUTE`.
const R_LARCH_SOP_PUSH_ABSOLUTE R_LARCH

// Value `24` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_DUP`.
const R_LARCH_SOP_PUSH_DUP R_LARCH

// Value `25` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_GPREL`.
const R_LARCH_SOP_PUSH_GPREL R_LARCH

// Value `26` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_TLS_TPREL`.
const R_LARCH_SOP_PUSH_TLS_TPREL R_LARCH

// Value `27` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_TLS_GOT`.
const R_LARCH_SOP_PUSH_TLS_GOT R_LARCH

// Value `28` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_TLS_GD`.
const R_LARCH_SOP_PUSH_TLS_GD R_LARCH

// Value `29` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_PUSH_PLT_PCREL`.
const R_LARCH_SOP_PUSH_PLT_PCREL R_LARCH

// Value `30` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_ASSERT`.
const R_LARCH_SOP_ASSERT R_LARCH

// Value `31` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_NOT`.
const R_LARCH_SOP_NOT R_LARCH

// Value `32` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_SUB`.
const R_LARCH_SOP_SUB R_LARCH

// Value `33` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_SL`.
const R_LARCH_SOP_SL R_LARCH

// Value `34` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_SR`.
const R_LARCH_SOP_SR R_LARCH

// Value `35` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_ADD`.
const R_LARCH_SOP_ADD R_LARCH

// Value `36` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_AND`.
const R_LARCH_SOP_AND R_LARCH

// Value `37` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_IF_ELSE`.
const R_LARCH_SOP_IF_ELSE R_LARCH

// Value `38` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_10_5`.
const R_LARCH_SOP_POP_32_S_10_5 R_LARCH

// Value `39` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_U_10_12`.
const R_LARCH_SOP_POP_32_U_10_12 R_LARCH

// Value `40` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_10_12`.
const R_LARCH_SOP_POP_32_S_10_12 R_LARCH

// Value `41` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_10_16`.
const R_LARCH_SOP_POP_32_S_10_16 R_LARCH

// Value `42` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_10_16_S2`.
const R_LARCH_SOP_POP_32_S_10_16_S2 R_LARCH

// Value `43` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_5_20`.
const R_LARCH_SOP_POP_32_S_5_20 R_LARCH

// Value `44` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_0_5_10_16_S2`.
const R_LARCH_SOP_POP_32_S_0_5_10_16_S2 R_LARCH

// Value `45` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_S_0_10_10_16_S2`.
const R_LARCH_SOP_POP_32_S_0_10_10_16_S2 R_LARCH

// Value `46` of type `R_LARCH`. Compare against `elf.R_LARCH_SOP_POP_32_U`.
const R_LARCH_SOP_POP_32_U R_LARCH

// Value `47` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD8`.
const R_LARCH_ADD8 R_LARCH

// Value `48` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD16`.
const R_LARCH_ADD16 R_LARCH

// Value `49` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD24`.
const R_LARCH_ADD24 R_LARCH

// Value `50` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD32`.
const R_LARCH_ADD32 R_LARCH

// Value `51` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD64`.
const R_LARCH_ADD64 R_LARCH

// Value `52` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB8`.
const R_LARCH_SUB8 R_LARCH

// Value `53` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB16`.
const R_LARCH_SUB16 R_LARCH

// Value `54` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB24`.
const R_LARCH_SUB24 R_LARCH

// Value `55` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB32`.
const R_LARCH_SUB32 R_LARCH

// Value `56` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB64`.
const R_LARCH_SUB64 R_LARCH

// Value `57` of type `R_LARCH`. Compare against `elf.R_LARCH_GNU_VTINHERIT`.
const R_LARCH_GNU_VTINHERIT R_LARCH

// Value `58` of type `R_LARCH`. Compare against `elf.R_LARCH_GNU_VTENTRY`.
const R_LARCH_GNU_VTENTRY R_LARCH

// Value `64` of type `R_LARCH`. Compare against `elf.R_LARCH_B16`.
const R_LARCH_B16 R_LARCH

// Value `65` of type `R_LARCH`. Compare against `elf.R_LARCH_B21`.
const R_LARCH_B21 R_LARCH

// Value `66` of type `R_LARCH`. Compare against `elf.R_LARCH_B26`.
const R_LARCH_B26 R_LARCH

// Value `67` of type `R_LARCH`. Compare against `elf.R_LARCH_ABS_HI20`.
const R_LARCH_ABS_HI20 R_LARCH

// Value `68` of type `R_LARCH`. Compare against `elf.R_LARCH_ABS_LO12`.
const R_LARCH_ABS_LO12 R_LARCH

// Value `69` of type `R_LARCH`. Compare against `elf.R_LARCH_ABS64_LO20`.
const R_LARCH_ABS64_LO20 R_LARCH

// Value `70` of type `R_LARCH`. Compare against `elf.R_LARCH_ABS64_HI12`.
const R_LARCH_ABS64_HI12 R_LARCH

// Value `71` of type `R_LARCH`. Compare against `elf.R_LARCH_PCALA_HI20`.
const R_LARCH_PCALA_HI20 R_LARCH

// Value `72` of type `R_LARCH`. Compare against `elf.R_LARCH_PCALA_LO12`.
const R_LARCH_PCALA_LO12 R_LARCH

// Value `73` of type `R_LARCH`. Compare against `elf.R_LARCH_PCALA64_LO20`.
const R_LARCH_PCALA64_LO20 R_LARCH

// Value `74` of type `R_LARCH`. Compare against `elf.R_LARCH_PCALA64_HI12`.
const R_LARCH_PCALA64_HI12 R_LARCH

// Value `75` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT_PC_HI20`.
const R_LARCH_GOT_PC_HI20 R_LARCH

// Value `76` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT_PC_LO12`.
const R_LARCH_GOT_PC_LO12 R_LARCH

// Value `77` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT64_PC_LO20`.
const R_LARCH_GOT64_PC_LO20 R_LARCH

// Value `78` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT64_PC_HI12`.
const R_LARCH_GOT64_PC_HI12 R_LARCH

// Value `79` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT_HI20`.
const R_LARCH_GOT_HI20 R_LARCH

// Value `80` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT_LO12`.
const R_LARCH_GOT_LO12 R_LARCH

// Value `81` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT64_LO20`.
const R_LARCH_GOT64_LO20 R_LARCH

// Value `82` of type `R_LARCH`. Compare against `elf.R_LARCH_GOT64_HI12`.
const R_LARCH_GOT64_HI12 R_LARCH

// Value `83` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE_HI20`.
const R_LARCH_TLS_LE_HI20 R_LARCH

// Value `84` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE_LO12`.
const R_LARCH_TLS_LE_LO12 R_LARCH

// Value `85` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE64_LO20`.
const R_LARCH_TLS_LE64_LO20 R_LARCH

// Value `86` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE64_HI12`.
const R_LARCH_TLS_LE64_HI12 R_LARCH

// Value `87` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE_PC_HI20`.
const R_LARCH_TLS_IE_PC_HI20 R_LARCH

// Value `88` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE_PC_LO12`.
const R_LARCH_TLS_IE_PC_LO12 R_LARCH

// Value `89` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE64_PC_LO20`.
const R_LARCH_TLS_IE64_PC_LO20 R_LARCH

// Value `90` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE64_PC_HI12`.
const R_LARCH_TLS_IE64_PC_HI12 R_LARCH

// Value `91` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE_HI20`.
const R_LARCH_TLS_IE_HI20 R_LARCH

// Value `92` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE_LO12`.
const R_LARCH_TLS_IE_LO12 R_LARCH

// Value `93` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE64_LO20`.
const R_LARCH_TLS_IE64_LO20 R_LARCH

// Value `94` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_IE64_HI12`.
const R_LARCH_TLS_IE64_HI12 R_LARCH

// Value `95` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LD_PC_HI20`.
const R_LARCH_TLS_LD_PC_HI20 R_LARCH

// Value `96` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LD_HI20`.
const R_LARCH_TLS_LD_HI20 R_LARCH

// Value `97` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_GD_PC_HI20`.
const R_LARCH_TLS_GD_PC_HI20 R_LARCH

// Value `98` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_GD_HI20`.
const R_LARCH_TLS_GD_HI20 R_LARCH

// Value `99` of type `R_LARCH`. Compare against `elf.R_LARCH_32_PCREL`.
const R_LARCH_32_PCREL R_LARCH

// Value `100` of type `R_LARCH`. Compare against `elf.R_LARCH_RELAX`.
const R_LARCH_RELAX R_LARCH

// Value `101` of type `R_LARCH`. Compare against `elf.R_LARCH_DELETE`.
const R_LARCH_DELETE R_LARCH

// Value `102` of type `R_LARCH`. Compare against `elf.R_LARCH_ALIGN`.
const R_LARCH_ALIGN R_LARCH

// Value `103` of type `R_LARCH`. Compare against `elf.R_LARCH_PCREL20_S2`.
const R_LARCH_PCREL20_S2 R_LARCH

// Value `104` of type `R_LARCH`. Compare against `elf.R_LARCH_CFA`.
const R_LARCH_CFA R_LARCH

// Value `105` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD6`.
const R_LARCH_ADD6 R_LARCH

// Value `106` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB6`.
const R_LARCH_SUB6 R_LARCH

// Value `107` of type `R_LARCH`. Compare against `elf.R_LARCH_ADD_ULEB128`.
const R_LARCH_ADD_ULEB128 R_LARCH

// Value `108` of type `R_LARCH`. Compare against `elf.R_LARCH_SUB_ULEB128`.
const R_LARCH_SUB_ULEB128 R_LARCH

// Value `109` of type `R_LARCH`. Compare against `elf.R_LARCH_64_PCREL`.
const R_LARCH_64_PCREL R_LARCH

// Value `110` of type `R_LARCH`. Compare against `elf.R_LARCH_CALL36`.
const R_LARCH_CALL36 R_LARCH

// Value `111` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_PC_HI20`.
const R_LARCH_TLS_DESC_PC_HI20 R_LARCH

// Value `112` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_PC_LO12`.
const R_LARCH_TLS_DESC_PC_LO12 R_LARCH

// Value `113` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC64_PC_LO20`.
const R_LARCH_TLS_DESC64_PC_LO20 R_LARCH

// Value `114` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC64_PC_HI12`.
const R_LARCH_TLS_DESC64_PC_HI12 R_LARCH

// Value `115` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_HI20`.
const R_LARCH_TLS_DESC_HI20 R_LARCH

// Value `116` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_LO12`.
const R_LARCH_TLS_DESC_LO12 R_LARCH

// Value `117` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC64_LO20`.
const R_LARCH_TLS_DESC64_LO20 R_LARCH

// Value `118` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC64_HI12`.
const R_LARCH_TLS_DESC64_HI12 R_LARCH

// Value `119` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_LD`.
const R_LARCH_TLS_DESC_LD R_LARCH

// Value `120` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_CALL`.
const R_LARCH_TLS_DESC_CALL R_LARCH

// Value `121` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE_HI20_R`.
const R_LARCH_TLS_LE_HI20_R R_LARCH

// Value `122` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE_ADD_R`.
const R_LARCH_TLS_LE_ADD_R R_LARCH

// Value `123` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LE_LO12_R`.
const R_LARCH_TLS_LE_LO12_R R_LARCH

// Value `124` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_LD_PCREL20_S2`.
const R_LARCH_TLS_LD_PCREL20_S2 R_LARCH

// Value `125` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_GD_PCREL20_S2`.
const R_LARCH_TLS_GD_PCREL20_S2 R_LARCH

// Value `126` of type `R_LARCH`. Compare against `elf.R_LARCH_TLS_DESC_PCREL20_S2`.
const R_LARCH_TLS_DESC_PCREL20_S2 R_LARCH

// Relocation types for PowerPC.
type R_PPC struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_PPC) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_PPC) GoString() string

// R_POWERPC_NONE
const R_PPC_NONE R_PPC

// R_POWERPC_ADDR32
const R_PPC_ADDR32 R_PPC

// R_POWERPC_ADDR24
const R_PPC_ADDR24 R_PPC

// R_POWERPC_ADDR16
const R_PPC_ADDR16 R_PPC

// R_POWERPC_ADDR16_LO
const R_PPC_ADDR16_LO R_PPC

// R_POWERPC_ADDR16_HI
const R_PPC_ADDR16_HI R_PPC

// R_POWERPC_ADDR16_HA
const R_PPC_ADDR16_HA R_PPC

// R_POWERPC_ADDR14
const R_PPC_ADDR14 R_PPC

// R_POWERPC_ADDR14_BRTAKEN
const R_PPC_ADDR14_BRTAKEN R_PPC

// R_POWERPC_ADDR14_BRNTAKEN
const R_PPC_ADDR14_BRNTAKEN R_PPC

// R_POWERPC_REL24
const R_PPC_REL24 R_PPC

// R_POWERPC_REL14
const R_PPC_REL14 R_PPC

// R_POWERPC_REL14_BRTAKEN
const R_PPC_REL14_BRTAKEN R_PPC

// R_POWERPC_REL14_BRNTAKEN
const R_PPC_REL14_BRNTAKEN R_PPC

// R_POWERPC_GOT16
const R_PPC_GOT16 R_PPC

// R_POWERPC_GOT16_LO
const R_PPC_GOT16_LO R_PPC

// R_POWERPC_GOT16_HI
const R_PPC_GOT16_HI R_PPC

// R_POWERPC_GOT16_HA
const R_PPC_GOT16_HA R_PPC

// Value `18` of type `R_PPC`. Compare against `elf.R_PPC_PLTREL24`.
const R_PPC_PLTREL24 R_PPC

// R_POWERPC_COPY
const R_PPC_COPY R_PPC

// R_POWERPC_GLOB_DAT
const R_PPC_GLOB_DAT R_PPC

// R_POWERPC_JMP_SLOT
const R_PPC_JMP_SLOT R_PPC

// R_POWERPC_RELATIVE
const R_PPC_RELATIVE R_PPC

// Value `23` of type `R_PPC`. Compare against `elf.R_PPC_LOCAL24PC`.
const R_PPC_LOCAL24PC R_PPC

// R_POWERPC_UADDR32
const R_PPC_UADDR32 R_PPC

// R_POWERPC_UADDR16
const R_PPC_UADDR16 R_PPC

// R_POWERPC_REL32
const R_PPC_REL32 R_PPC

// R_POWERPC_PLT32
const R_PPC_PLT32 R_PPC

// R_POWERPC_PLTREL32
const R_PPC_PLTREL32 R_PPC

// R_POWERPC_PLT16_LO
const R_PPC_PLT16_LO R_PPC

// R_POWERPC_PLT16_HI
const R_PPC_PLT16_HI R_PPC

// R_POWERPC_PLT16_HA
const R_PPC_PLT16_HA R_PPC

// Value `32` of type `R_PPC`. Compare against `elf.R_PPC_SDAREL16`.
const R_PPC_SDAREL16 R_PPC

// R_POWERPC_SECTOFF
const R_PPC_SECTOFF R_PPC

// R_POWERPC_SECTOFF_LO
const R_PPC_SECTOFF_LO R_PPC

// R_POWERPC_SECTOFF_HI
const R_PPC_SECTOFF_HI R_PPC

// R_POWERPC_SECTOFF_HA
const R_PPC_SECTOFF_HA R_PPC

// R_POWERPC_TLS
const R_PPC_TLS R_PPC

// R_POWERPC_DTPMOD32
const R_PPC_DTPMOD32 R_PPC

// R_POWERPC_TPREL16
const R_PPC_TPREL16 R_PPC

// R_POWERPC_TPREL16_LO
const R_PPC_TPREL16_LO R_PPC

// R_POWERPC_TPREL16_HI
const R_PPC_TPREL16_HI R_PPC

// R_POWERPC_TPREL16_HA
const R_PPC_TPREL16_HA R_PPC

// R_POWERPC_TPREL32
const R_PPC_TPREL32 R_PPC

// R_POWERPC_DTPREL16
const R_PPC_DTPREL16 R_PPC

// R_POWERPC_DTPREL16_LO
const R_PPC_DTPREL16_LO R_PPC

// R_POWERPC_DTPREL16_HI
const R_PPC_DTPREL16_HI R_PPC

// R_POWERPC_DTPREL16_HA
const R_PPC_DTPREL16_HA R_PPC

// R_POWERPC_DTPREL32
const R_PPC_DTPREL32 R_PPC

// R_POWERPC_GOT_TLSGD16
const R_PPC_GOT_TLSGD16 R_PPC

// R_POWERPC_GOT_TLSGD16_LO
const R_PPC_GOT_TLSGD16_LO R_PPC

// R_POWERPC_GOT_TLSGD16_HI
const R_PPC_GOT_TLSGD16_HI R_PPC

// R_POWERPC_GOT_TLSGD16_HA
const R_PPC_GOT_TLSGD16_HA R_PPC

// R_POWERPC_GOT_TLSLD16
const R_PPC_GOT_TLSLD16 R_PPC

// R_POWERPC_GOT_TLSLD16_LO
const R_PPC_GOT_TLSLD16_LO R_PPC

// R_POWERPC_GOT_TLSLD16_HI
const R_PPC_GOT_TLSLD16_HI R_PPC

// R_POWERPC_GOT_TLSLD16_HA
const R_PPC_GOT_TLSLD16_HA R_PPC

// R_POWERPC_GOT_TPREL16
const R_PPC_GOT_TPREL16 R_PPC

// R_POWERPC_GOT_TPREL16_LO
const R_PPC_GOT_TPREL16_LO R_PPC

// R_POWERPC_GOT_TPREL16_HI
const R_PPC_GOT_TPREL16_HI R_PPC

// R_POWERPC_GOT_TPREL16_HA
const R_PPC_GOT_TPREL16_HA R_PPC

// Value `101` of type `R_PPC`. Compare against `elf.R_PPC_EMB_NADDR32`.
const R_PPC_EMB_NADDR32 R_PPC

// Value `102` of type `R_PPC`. Compare against `elf.R_PPC_EMB_NADDR16`.
const R_PPC_EMB_NADDR16 R_PPC

// Value `103` of type `R_PPC`. Compare against `elf.R_PPC_EMB_NADDR16_LO`.
const R_PPC_EMB_NADDR16_LO R_PPC

// Value `104` of type `R_PPC`. Compare against `elf.R_PPC_EMB_NADDR16_HI`.
const R_PPC_EMB_NADDR16_HI R_PPC

// Value `105` of type `R_PPC`. Compare against `elf.R_PPC_EMB_NADDR16_HA`.
const R_PPC_EMB_NADDR16_HA R_PPC

// Value `106` of type `R_PPC`. Compare against `elf.R_PPC_EMB_SDAI16`.
const R_PPC_EMB_SDAI16 R_PPC

// Value `107` of type `R_PPC`. Compare against `elf.R_PPC_EMB_SDA2I16`.
const R_PPC_EMB_SDA2I16 R_PPC

// Value `108` of type `R_PPC`. Compare against `elf.R_PPC_EMB_SDA2REL`.
const R_PPC_EMB_SDA2REL R_PPC

// Value `109` of type `R_PPC`. Compare against `elf.R_PPC_EMB_SDA21`.
const R_PPC_EMB_SDA21 R_PPC

// Value `110` of type `R_PPC`. Compare against `elf.R_PPC_EMB_MRKREF`.
const R_PPC_EMB_MRKREF R_PPC

// Value `111` of type `R_PPC`. Compare against `elf.R_PPC_EMB_RELSEC16`.
const R_PPC_EMB_RELSEC16 R_PPC

// Value `112` of type `R_PPC`. Compare against `elf.R_PPC_EMB_RELST_LO`.
const R_PPC_EMB_RELST_LO R_PPC

// Value `113` of type `R_PPC`. Compare against `elf.R_PPC_EMB_RELST_HI`.
const R_PPC_EMB_RELST_HI R_PPC

// Value `114` of type `R_PPC`. Compare against `elf.R_PPC_EMB_RELST_HA`.
const R_PPC_EMB_RELST_HA R_PPC

// Value `115` of type `R_PPC`. Compare against `elf.R_PPC_EMB_BIT_FLD`.
const R_PPC_EMB_BIT_FLD R_PPC

// Value `116` of type `R_PPC`. Compare against `elf.R_PPC_EMB_RELSDA`.
const R_PPC_EMB_RELSDA R_PPC

// Relocation types for 64-bit PowerPC or Power Architecture processors.
type R_PPC64 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_PPC64) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_PPC64) GoString() string

// R_POWERPC_NONE
const R_PPC64_NONE R_PPC64

// R_POWERPC_ADDR32
const R_PPC64_ADDR32 R_PPC64

// R_POWERPC_ADDR24
const R_PPC64_ADDR24 R_PPC64

// R_POWERPC_ADDR16
const R_PPC64_ADDR16 R_PPC64

// R_POWERPC_ADDR16_LO
const R_PPC64_ADDR16_LO R_PPC64

// R_POWERPC_ADDR16_HI
const R_PPC64_ADDR16_HI R_PPC64

// R_POWERPC_ADDR16_HA
const R_PPC64_ADDR16_HA R_PPC64

// R_POWERPC_ADDR14
const R_PPC64_ADDR14 R_PPC64

// R_POWERPC_ADDR14_BRTAKEN
const R_PPC64_ADDR14_BRTAKEN R_PPC64

// R_POWERPC_ADDR14_BRNTAKEN
const R_PPC64_ADDR14_BRNTAKEN R_PPC64

// R_POWERPC_REL24
const R_PPC64_REL24 R_PPC64

// R_POWERPC_REL14
const R_PPC64_REL14 R_PPC64

// R_POWERPC_REL14_BRTAKEN
const R_PPC64_REL14_BRTAKEN R_PPC64

// R_POWERPC_REL14_BRNTAKEN
const R_PPC64_REL14_BRNTAKEN R_PPC64

// R_POWERPC_GOT16
const R_PPC64_GOT16 R_PPC64

// R_POWERPC_GOT16_LO
const R_PPC64_GOT16_LO R_PPC64

// R_POWERPC_GOT16_HI
const R_PPC64_GOT16_HI R_PPC64

// R_POWERPC_GOT16_HA
const R_PPC64_GOT16_HA R_PPC64

// R_POWERPC_COPY
const R_PPC64_COPY R_PPC64

// R_POWERPC_GLOB_DAT
const R_PPC64_GLOB_DAT R_PPC64

// R_POWERPC_JMP_SLOT
const R_PPC64_JMP_SLOT R_PPC64

// R_POWERPC_RELATIVE
const R_PPC64_RELATIVE R_PPC64

// R_POWERPC_UADDR32
const R_PPC64_UADDR32 R_PPC64

// R_POWERPC_UADDR16
const R_PPC64_UADDR16 R_PPC64

// R_POWERPC_REL32
const R_PPC64_REL32 R_PPC64

// R_POWERPC_PLT32
const R_PPC64_PLT32 R_PPC64

// R_POWERPC_PLTREL32
const R_PPC64_PLTREL32 R_PPC64

// R_POWERPC_PLT16_LO
const R_PPC64_PLT16_LO R_PPC64

// R_POWERPC_PLT16_HI
const R_PPC64_PLT16_HI R_PPC64

// R_POWERPC_PLT16_HA
const R_PPC64_PLT16_HA R_PPC64

// R_POWERPC_SECTOFF
const R_PPC64_SECTOFF R_PPC64

// R_POWERPC_SECTOFF_LO
const R_PPC64_SECTOFF_LO R_PPC64

// R_POWERPC_SECTOFF_HI
const R_PPC64_SECTOFF_HI R_PPC64

// R_POWERPC_SECTOFF_HA
const R_PPC64_SECTOFF_HA R_PPC64

// R_POWERPC_ADDR30
const R_PPC64_REL30 R_PPC64

// Value `38` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR64`.
const R_PPC64_ADDR64 R_PPC64

// Value `39` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHER`.
const R_PPC64_ADDR16_HIGHER R_PPC64

// Value `40` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHERA`.
const R_PPC64_ADDR16_HIGHERA R_PPC64

// Value `41` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHEST`.
const R_PPC64_ADDR16_HIGHEST R_PPC64

// Value `42` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHESTA`.
const R_PPC64_ADDR16_HIGHESTA R_PPC64

// Value `43` of type `R_PPC64`. Compare against `elf.R_PPC64_UADDR64`.
const R_PPC64_UADDR64 R_PPC64

// Value `44` of type `R_PPC64`. Compare against `elf.R_PPC64_REL64`.
const R_PPC64_REL64 R_PPC64

// Value `45` of type `R_PPC64`. Compare against `elf.R_PPC64_PLT64`.
const R_PPC64_PLT64 R_PPC64

// Value `46` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTREL64`.
const R_PPC64_PLTREL64 R_PPC64

// Value `47` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16`.
const R_PPC64_TOC16 R_PPC64

// Value `48` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16_LO`.
const R_PPC64_TOC16_LO R_PPC64

// Value `49` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16_HI`.
const R_PPC64_TOC16_HI R_PPC64

// Value `50` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16_HA`.
const R_PPC64_TOC16_HA R_PPC64

// Value `51` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC`.
const R_PPC64_TOC R_PPC64

// Value `52` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT16`.
const R_PPC64_PLTGOT16 R_PPC64

// Value `53` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT16_LO`.
const R_PPC64_PLTGOT16_LO R_PPC64

// Value `54` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT16_HI`.
const R_PPC64_PLTGOT16_HI R_PPC64

// Value `55` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT16_HA`.
const R_PPC64_PLTGOT16_HA R_PPC64

// Value `56` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_DS`.
const R_PPC64_ADDR16_DS R_PPC64

// Value `57` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_LO_DS`.
const R_PPC64_ADDR16_LO_DS R_PPC64

// Value `58` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT16_DS`.
const R_PPC64_GOT16_DS R_PPC64

// Value `59` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT16_LO_DS`.
const R_PPC64_GOT16_LO_DS R_PPC64

// Value `60` of type `R_PPC64`. Compare against `elf.R_PPC64_PLT16_LO_DS`.
const R_PPC64_PLT16_LO_DS R_PPC64

// Value `61` of type `R_PPC64`. Compare against `elf.R_PPC64_SECTOFF_DS`.
const R_PPC64_SECTOFF_DS R_PPC64

// Value `62` of type `R_PPC64`. Compare against `elf.R_PPC64_SECTOFF_LO_DS`.
const R_PPC64_SECTOFF_LO_DS R_PPC64

// Value `63` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16_DS`.
const R_PPC64_TOC16_DS R_PPC64

// Value `64` of type `R_PPC64`. Compare against `elf.R_PPC64_TOC16_LO_DS`.
const R_PPC64_TOC16_LO_DS R_PPC64

// Value `65` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT16_DS`.
const R_PPC64_PLTGOT16_DS R_PPC64

// Value `66` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTGOT_LO_DS`.
const R_PPC64_PLTGOT_LO_DS R_PPC64

// R_POWERPC_TLS
const R_PPC64_TLS R_PPC64

// R_POWERPC_DTPMOD64
const R_PPC64_DTPMOD64 R_PPC64

// R_POWERPC_TPREL16
const R_PPC64_TPREL16 R_PPC64

// R_POWERPC_TPREL16_LO
const R_PPC64_TPREL16_LO R_PPC64

// R_POWERPC_TPREL16_HI
const R_PPC64_TPREL16_HI R_PPC64

// R_POWERPC_TPREL16_HA
const R_PPC64_TPREL16_HA R_PPC64

// R_POWERPC_TPREL64
const R_PPC64_TPREL64 R_PPC64

// R_POWERPC_DTPREL16
const R_PPC64_DTPREL16 R_PPC64

// R_POWERPC_DTPREL16_LO
const R_PPC64_DTPREL16_LO R_PPC64

// R_POWERPC_DTPREL16_HI
const R_PPC64_DTPREL16_HI R_PPC64

// R_POWERPC_DTPREL16_HA
const R_PPC64_DTPREL16_HA R_PPC64

// R_POWERPC_DTPREL64
const R_PPC64_DTPREL64 R_PPC64

// R_POWERPC_GOT_TLSGD16
const R_PPC64_GOT_TLSGD16 R_PPC64

// R_POWERPC_GOT_TLSGD16_LO
const R_PPC64_GOT_TLSGD16_LO R_PPC64

// R_POWERPC_GOT_TLSGD16_HI
const R_PPC64_GOT_TLSGD16_HI R_PPC64

// R_POWERPC_GOT_TLSGD16_HA
const R_PPC64_GOT_TLSGD16_HA R_PPC64

// R_POWERPC_GOT_TLSLD16
const R_PPC64_GOT_TLSLD16 R_PPC64

// R_POWERPC_GOT_TLSLD16_LO
const R_PPC64_GOT_TLSLD16_LO R_PPC64

// R_POWERPC_GOT_TLSLD16_HI
const R_PPC64_GOT_TLSLD16_HI R_PPC64

// R_POWERPC_GOT_TLSLD16_HA
const R_PPC64_GOT_TLSLD16_HA R_PPC64

// R_POWERPC_GOT_TPREL16_DS
const R_PPC64_GOT_TPREL16_DS R_PPC64

// R_POWERPC_GOT_TPREL16_LO_DS
const R_PPC64_GOT_TPREL16_LO_DS R_PPC64

// R_POWERPC_GOT_TPREL16_HI
const R_PPC64_GOT_TPREL16_HI R_PPC64

// R_POWERPC_GOT_TPREL16_HA
const R_PPC64_GOT_TPREL16_HA R_PPC64

// R_POWERPC_GOT_DTPREL16_DS
const R_PPC64_GOT_DTPREL16_DS R_PPC64

// R_POWERPC_GOT_DTPREL16_LO_DS
const R_PPC64_GOT_DTPREL16_LO_DS R_PPC64

// R_POWERPC_GOT_DTPREL16_HI
const R_PPC64_GOT_DTPREL16_HI R_PPC64

// R_POWERPC_GOT_DTPREL16_HA
const R_PPC64_GOT_DTPREL16_HA R_PPC64

// Value `95` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_DS`.
const R_PPC64_TPREL16_DS R_PPC64

// Value `96` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_LO_DS`.
const R_PPC64_TPREL16_LO_DS R_PPC64

// Value `97` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGHER`.
const R_PPC64_TPREL16_HIGHER R_PPC64

// Value `98` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGHERA`.
const R_PPC64_TPREL16_HIGHERA R_PPC64

// Value `99` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGHEST`.
const R_PPC64_TPREL16_HIGHEST R_PPC64

// Value `100` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGHESTA`.
const R_PPC64_TPREL16_HIGHESTA R_PPC64

// Value `101` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_DS`.
const R_PPC64_DTPREL16_DS R_PPC64

// Value `102` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_LO_DS`.
const R_PPC64_DTPREL16_LO_DS R_PPC64

// Value `103` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGHER`.
const R_PPC64_DTPREL16_HIGHER R_PPC64

// Value `104` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGHERA`.
const R_PPC64_DTPREL16_HIGHERA R_PPC64

// Value `105` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGHEST`.
const R_PPC64_DTPREL16_HIGHEST R_PPC64

// Value `106` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGHESTA`.
const R_PPC64_DTPREL16_HIGHESTA R_PPC64

// Value `107` of type `R_PPC64`. Compare against `elf.R_PPC64_TLSGD`.
const R_PPC64_TLSGD R_PPC64

// Value `108` of type `R_PPC64`. Compare against `elf.R_PPC64_TLSLD`.
const R_PPC64_TLSLD R_PPC64

// Value `109` of type `R_PPC64`. Compare against `elf.R_PPC64_TOCSAVE`.
const R_PPC64_TOCSAVE R_PPC64

// Value `110` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGH`.
const R_PPC64_ADDR16_HIGH R_PPC64

// Value `111` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHA`.
const R_PPC64_ADDR16_HIGHA R_PPC64

// Value `112` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGH`.
const R_PPC64_TPREL16_HIGH R_PPC64

// Value `113` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL16_HIGHA`.
const R_PPC64_TPREL16_HIGHA R_PPC64

// Value `114` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGH`.
const R_PPC64_DTPREL16_HIGH R_PPC64

// Value `115` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL16_HIGHA`.
const R_PPC64_DTPREL16_HIGHA R_PPC64

// Value `116` of type `R_PPC64`. Compare against `elf.R_PPC64_REL24_NOTOC`.
const R_PPC64_REL24_NOTOC R_PPC64

// Value `117` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR64_LOCAL`.
const R_PPC64_ADDR64_LOCAL R_PPC64

// Value `118` of type `R_PPC64`. Compare against `elf.R_PPC64_ENTRY`.
const R_PPC64_ENTRY R_PPC64

// Value `119` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTSEQ`.
const R_PPC64_PLTSEQ R_PPC64

// Value `120` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTCALL`.
const R_PPC64_PLTCALL R_PPC64

// Value `121` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTSEQ_NOTOC`.
const R_PPC64_PLTSEQ_NOTOC R_PPC64

// Value `122` of type `R_PPC64`. Compare against `elf.R_PPC64_PLTCALL_NOTOC`.
const R_PPC64_PLTCALL_NOTOC R_PPC64

// Value `123` of type `R_PPC64`. Compare against `elf.R_PPC64_PCREL_OPT`.
const R_PPC64_PCREL_OPT R_PPC64

// Value `124` of type `R_PPC64`. Compare against `elf.R_PPC64_REL24_P9NOTOC`.
const R_PPC64_REL24_P9NOTOC R_PPC64

// Value `128` of type `R_PPC64`. Compare against `elf.R_PPC64_D34`.
const R_PPC64_D34 R_PPC64

// Value `129` of type `R_PPC64`. Compare against `elf.R_PPC64_D34_LO`.
const R_PPC64_D34_LO R_PPC64

// Value `130` of type `R_PPC64`. Compare against `elf.R_PPC64_D34_HI30`.
const R_PPC64_D34_HI30 R_PPC64

// Value `131` of type `R_PPC64`. Compare against `elf.R_PPC64_D34_HA30`.
const R_PPC64_D34_HA30 R_PPC64

// Value `132` of type `R_PPC64`. Compare against `elf.R_PPC64_PCREL34`.
const R_PPC64_PCREL34 R_PPC64

// Value `133` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT_PCREL34`.
const R_PPC64_GOT_PCREL34 R_PPC64

// Value `134` of type `R_PPC64`. Compare against `elf.R_PPC64_PLT_PCREL34`.
const R_PPC64_PLT_PCREL34 R_PPC64

// Value `135` of type `R_PPC64`. Compare against `elf.R_PPC64_PLT_PCREL34_NOTOC`.
const R_PPC64_PLT_PCREL34_NOTOC R_PPC64

// Value `136` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHER34`.
const R_PPC64_ADDR16_HIGHER34 R_PPC64

// Value `137` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHERA34`.
const R_PPC64_ADDR16_HIGHERA34 R_PPC64

// Value `138` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHEST34`.
const R_PPC64_ADDR16_HIGHEST34 R_PPC64

// Value `139` of type `R_PPC64`. Compare against `elf.R_PPC64_ADDR16_HIGHESTA34`.
const R_PPC64_ADDR16_HIGHESTA34 R_PPC64

// Value `140` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHER34`.
const R_PPC64_REL16_HIGHER34 R_PPC64

// Value `141` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHERA34`.
const R_PPC64_REL16_HIGHERA34 R_PPC64

// Value `142` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHEST34`.
const R_PPC64_REL16_HIGHEST34 R_PPC64

// Value `143` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHESTA34`.
const R_PPC64_REL16_HIGHESTA34 R_PPC64

// Value `144` of type `R_PPC64`. Compare against `elf.R_PPC64_D28`.
const R_PPC64_D28 R_PPC64

// Value `145` of type `R_PPC64`. Compare against `elf.R_PPC64_PCREL28`.
const R_PPC64_PCREL28 R_PPC64

// Value `146` of type `R_PPC64`. Compare against `elf.R_PPC64_TPREL34`.
const R_PPC64_TPREL34 R_PPC64

// Value `147` of type `R_PPC64`. Compare against `elf.R_PPC64_DTPREL34`.
const R_PPC64_DTPREL34 R_PPC64

// Value `148` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT_TLSGD_PCREL34`.
const R_PPC64_GOT_TLSGD_PCREL34 R_PPC64

// Value `149` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT_TLSLD_PCREL34`.
const R_PPC64_GOT_TLSLD_PCREL34 R_PPC64

// Value `150` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT_TPREL_PCREL34`.
const R_PPC64_GOT_TPREL_PCREL34 R_PPC64

// Value `151` of type `R_PPC64`. Compare against `elf.R_PPC64_GOT_DTPREL_PCREL34`.
const R_PPC64_GOT_DTPREL_PCREL34 R_PPC64

// Value `240` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGH`.
const R_PPC64_REL16_HIGH R_PPC64

// Value `241` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHA`.
const R_PPC64_REL16_HIGHA R_PPC64

// Value `242` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHER`.
const R_PPC64_REL16_HIGHER R_PPC64

// Value `243` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHERA`.
const R_PPC64_REL16_HIGHERA R_PPC64

// Value `244` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHEST`.
const R_PPC64_REL16_HIGHEST R_PPC64

// Value `245` of type `R_PPC64`. Compare against `elf.R_PPC64_REL16_HIGHESTA`.
const R_PPC64_REL16_HIGHESTA R_PPC64

// R_POWERPC_REL16DX_HA
const R_PPC64_REL16DX_HA R_PPC64

// Value `247` of type `R_PPC64`. Compare against `elf.R_PPC64_JMP_IREL`.
const R_PPC64_JMP_IREL R_PPC64

// R_POWERPC_IRELATIVE
const R_PPC64_IRELATIVE R_PPC64

// R_POWERPC_REL16
const R_PPC64_REL16 R_PPC64

// R_POWERPC_REL16_LO
const R_PPC64_REL16_LO R_PPC64

// R_POWERPC_REL16_HI
const R_PPC64_REL16_HI R_PPC64

// R_POWERPC_REL16_HA
const R_PPC64_REL16_HA R_PPC64

// Value `253` of type `R_PPC64`. Compare against `elf.R_PPC64_GNU_VTINHERIT`.
const R_PPC64_GNU_VTINHERIT R_PPC64

// Value `254` of type `R_PPC64`. Compare against `elf.R_PPC64_GNU_VTENTRY`.
const R_PPC64_GNU_VTENTRY R_PPC64

// Relocation types for RISC-V processors.
type R_RISCV struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_RISCV) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_RISCV) GoString() string

// No relocation.
const R_RISCV_NONE R_RISCV

// Add 32 bit zero extended symbol value
const R_RISCV_32 R_RISCV

// Add 64 bit symbol value.
const R_RISCV_64 R_RISCV

// Add load address of shared object.
const R_RISCV_RELATIVE R_RISCV

// Copy data from shared object.
const R_RISCV_COPY R_RISCV

// Set GOT entry to code address.
const R_RISCV_JUMP_SLOT R_RISCV

// 32 bit ID of module containing symbol
const R_RISCV_TLS_DTPMOD32 R_RISCV

// ID of module containing symbol
const R_RISCV_TLS_DTPMOD64 R_RISCV

// 32 bit relative offset in TLS block
const R_RISCV_TLS_DTPREL32 R_RISCV

// Relative offset in TLS block
const R_RISCV_TLS_DTPREL64 R_RISCV

// 32 bit relative offset in static TLS block
const R_RISCV_TLS_TPREL32 R_RISCV

// Relative offset in static TLS block
const R_RISCV_TLS_TPREL64 R_RISCV

// PC-relative branch
const R_RISCV_BRANCH R_RISCV

// PC-relative jump
const R_RISCV_JAL R_RISCV

// PC-relative call
const R_RISCV_CALL R_RISCV

// PC-relative call (PLT)
const R_RISCV_CALL_PLT R_RISCV

// PC-relative GOT reference
const R_RISCV_GOT_HI20 R_RISCV

// PC-relative TLS IE GOT offset
const R_RISCV_TLS_GOT_HI20 R_RISCV

// PC-relative TLS GD reference
const R_RISCV_TLS_GD_HI20 R_RISCV

// PC-relative reference
const R_RISCV_PCREL_HI20 R_RISCV

// PC-relative reference
const R_RISCV_PCREL_LO12_I R_RISCV

// PC-relative reference
const R_RISCV_PCREL_LO12_S R_RISCV

// Absolute address
const R_RISCV_HI20 R_RISCV

// Absolute address
const R_RISCV_LO12_I R_RISCV

// Absolute address
const R_RISCV_LO12_S R_RISCV

// TLS LE thread offset
const R_RISCV_TPREL_HI20 R_RISCV

// TLS LE thread offset
const R_RISCV_TPREL_LO12_I R_RISCV

// TLS LE thread offset
const R_RISCV_TPREL_LO12_S R_RISCV

// TLS LE thread usage
const R_RISCV_TPREL_ADD R_RISCV

// 8-bit label addition
const R_RISCV_ADD8 R_RISCV

// 16-bit label addition
const R_RISCV_ADD16 R_RISCV

// 32-bit label addition
const R_RISCV_ADD32 R_RISCV

// 64-bit label addition
const R_RISCV_ADD64 R_RISCV

// 8-bit label subtraction
const R_RISCV_SUB8 R_RISCV

// 16-bit label subtraction
const R_RISCV_SUB16 R_RISCV

// 32-bit label subtraction
const R_RISCV_SUB32 R_RISCV

// 64-bit label subtraction
const R_RISCV_SUB64 R_RISCV

// GNU C++ vtable hierarchy
const R_RISCV_GNU_VTINHERIT R_RISCV

// GNU C++ vtable member usage
const R_RISCV_GNU_VTENTRY R_RISCV

// Alignment statement
const R_RISCV_ALIGN R_RISCV

// PC-relative branch offset
const R_RISCV_RVC_BRANCH R_RISCV

// PC-relative jump offset
const R_RISCV_RVC_JUMP R_RISCV

// Absolute address
const R_RISCV_RVC_LUI R_RISCV

// GP-relative reference
const R_RISCV_GPREL_I R_RISCV

// GP-relative reference
const R_RISCV_GPREL_S R_RISCV

// TP-relative TLS LE load
const R_RISCV_TPREL_I R_RISCV

// TP-relative TLS LE store
const R_RISCV_TPREL_S R_RISCV

// Instruction pair can be relaxed
const R_RISCV_RELAX R_RISCV

// Local label subtraction
const R_RISCV_SUB6 R_RISCV

// Local label subtraction
const R_RISCV_SET6 R_RISCV

// Local label subtraction
const R_RISCV_SET8 R_RISCV

// Local label subtraction
const R_RISCV_SET16 R_RISCV

// Local label subtraction
const R_RISCV_SET32 R_RISCV

// 32-bit PC relative
const R_RISCV_32_PCREL R_RISCV

// Relocation types for s390x processors.
type R_390 struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_390) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_390) GoString() string

// Value `0` of type `R_390`. Compare against `elf.R_390_NONE`.
const R_390_NONE R_390

// Value `1` of type `R_390`. Compare against `elf.R_390_8`.
const R_390_8 R_390

// Value `2` of type `R_390`. Compare against `elf.R_390_12`.
const R_390_12 R_390

// Value `3` of type `R_390`. Compare against `elf.R_390_16`.
const R_390_16 R_390

// Value `4` of type `R_390`. Compare against `elf.R_390_32`.
const R_390_32 R_390

// Value `5` of type `R_390`. Compare against `elf.R_390_PC32`.
const R_390_PC32 R_390

// Value `6` of type `R_390`. Compare against `elf.R_390_GOT12`.
const R_390_GOT12 R_390

// Value `7` of type `R_390`. Compare against `elf.R_390_GOT32`.
const R_390_GOT32 R_390

// Value `8` of type `R_390`. Compare against `elf.R_390_PLT32`.
const R_390_PLT32 R_390

// Value `9` of type `R_390`. Compare against `elf.R_390_COPY`.
const R_390_COPY R_390

// Value `10` of type `R_390`. Compare against `elf.R_390_GLOB_DAT`.
const R_390_GLOB_DAT R_390

// Value `11` of type `R_390`. Compare against `elf.R_390_JMP_SLOT`.
const R_390_JMP_SLOT R_390

// Value `12` of type `R_390`. Compare against `elf.R_390_RELATIVE`.
const R_390_RELATIVE R_390

// Value `13` of type `R_390`. Compare against `elf.R_390_GOTOFF`.
const R_390_GOTOFF R_390

// Value `14` of type `R_390`. Compare against `elf.R_390_GOTPC`.
const R_390_GOTPC R_390

// Value `15` of type `R_390`. Compare against `elf.R_390_GOT16`.
const R_390_GOT16 R_390

// Value `16` of type `R_390`. Compare against `elf.R_390_PC16`.
const R_390_PC16 R_390

// Value `17` of type `R_390`. Compare against `elf.R_390_PC16DBL`.
const R_390_PC16DBL R_390

// Value `18` of type `R_390`. Compare against `elf.R_390_PLT16DBL`.
const R_390_PLT16DBL R_390

// Value `19` of type `R_390`. Compare against `elf.R_390_PC32DBL`.
const R_390_PC32DBL R_390

// Value `20` of type `R_390`. Compare against `elf.R_390_PLT32DBL`.
const R_390_PLT32DBL R_390

// Value `21` of type `R_390`. Compare against `elf.R_390_GOTPCDBL`.
const R_390_GOTPCDBL R_390

// Value `22` of type `R_390`. Compare against `elf.R_390_64`.
const R_390_64 R_390

// Value `23` of type `R_390`. Compare against `elf.R_390_PC64`.
const R_390_PC64 R_390

// Value `24` of type `R_390`. Compare against `elf.R_390_GOT64`.
const R_390_GOT64 R_390

// Value `25` of type `R_390`. Compare against `elf.R_390_PLT64`.
const R_390_PLT64 R_390

// Value `26` of type `R_390`. Compare against `elf.R_390_GOTENT`.
const R_390_GOTENT R_390

// Value `27` of type `R_390`. Compare against `elf.R_390_GOTOFF16`.
const R_390_GOTOFF16 R_390

// Value `28` of type `R_390`. Compare against `elf.R_390_GOTOFF64`.
const R_390_GOTOFF64 R_390

// Value `29` of type `R_390`. Compare against `elf.R_390_GOTPLT12`.
const R_390_GOTPLT12 R_390

// Value `30` of type `R_390`. Compare against `elf.R_390_GOTPLT16`.
const R_390_GOTPLT16 R_390

// Value `31` of type `R_390`. Compare against `elf.R_390_GOTPLT32`.
const R_390_GOTPLT32 R_390

// Value `32` of type `R_390`. Compare against `elf.R_390_GOTPLT64`.
const R_390_GOTPLT64 R_390

// Value `33` of type `R_390`. Compare against `elf.R_390_GOTPLTENT`.
const R_390_GOTPLTENT R_390

// Value `34` of type `R_390`. Compare against `elf.R_390_GOTPLTOFF16`.
const R_390_GOTPLTOFF16 R_390

// Value `35` of type `R_390`. Compare against `elf.R_390_GOTPLTOFF32`.
const R_390_GOTPLTOFF32 R_390

// Value `36` of type `R_390`. Compare against `elf.R_390_GOTPLTOFF64`.
const R_390_GOTPLTOFF64 R_390

// Value `37` of type `R_390`. Compare against `elf.R_390_TLS_LOAD`.
const R_390_TLS_LOAD R_390

// Value `38` of type `R_390`. Compare against `elf.R_390_TLS_GDCALL`.
const R_390_TLS_GDCALL R_390

// Value `39` of type `R_390`. Compare against `elf.R_390_TLS_LDCALL`.
const R_390_TLS_LDCALL R_390

// Value `40` of type `R_390`. Compare against `elf.R_390_TLS_GD32`.
const R_390_TLS_GD32 R_390

// Value `41` of type `R_390`. Compare against `elf.R_390_TLS_GD64`.
const R_390_TLS_GD64 R_390

// Value `42` of type `R_390`. Compare against `elf.R_390_TLS_GOTIE12`.
const R_390_TLS_GOTIE12 R_390

// Value `43` of type `R_390`. Compare against `elf.R_390_TLS_GOTIE32`.
const R_390_TLS_GOTIE32 R_390

// Value `44` of type `R_390`. Compare against `elf.R_390_TLS_GOTIE64`.
const R_390_TLS_GOTIE64 R_390

// Value `45` of type `R_390`. Compare against `elf.R_390_TLS_LDM32`.
const R_390_TLS_LDM32 R_390

// Value `46` of type `R_390`. Compare against `elf.R_390_TLS_LDM64`.
const R_390_TLS_LDM64 R_390

// Value `47` of type `R_390`. Compare against `elf.R_390_TLS_IE32`.
const R_390_TLS_IE32 R_390

// Value `48` of type `R_390`. Compare against `elf.R_390_TLS_IE64`.
const R_390_TLS_IE64 R_390

// Value `49` of type `R_390`. Compare against `elf.R_390_TLS_IEENT`.
const R_390_TLS_IEENT R_390

// Value `50` of type `R_390`. Compare against `elf.R_390_TLS_LE32`.
const R_390_TLS_LE32 R_390

// Value `51` of type `R_390`. Compare against `elf.R_390_TLS_LE64`.
const R_390_TLS_LE64 R_390

// Value `52` of type `R_390`. Compare against `elf.R_390_TLS_LDO32`.
const R_390_TLS_LDO32 R_390

// Value `53` of type `R_390`. Compare against `elf.R_390_TLS_LDO64`.
const R_390_TLS_LDO64 R_390

// Value `54` of type `R_390`. Compare against `elf.R_390_TLS_DTPMOD`.
const R_390_TLS_DTPMOD R_390

// Value `55` of type `R_390`. Compare against `elf.R_390_TLS_DTPOFF`.
const R_390_TLS_DTPOFF R_390

// Value `56` of type `R_390`. Compare against `elf.R_390_TLS_TPOFF`.
const R_390_TLS_TPOFF R_390

// Value `57` of type `R_390`. Compare against `elf.R_390_20`.
const R_390_20 R_390

// Value `58` of type `R_390`. Compare against `elf.R_390_GOT20`.
const R_390_GOT20 R_390

// Value `59` of type `R_390`. Compare against `elf.R_390_GOTPLT20`.
const R_390_GOTPLT20 R_390

// Value `60` of type `R_390`. Compare against `elf.R_390_TLS_GOTIE20`.
const R_390_TLS_GOTIE20 R_390

// Relocation types for SPARC.
type R_SPARC struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v R_SPARC) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v R_SPARC) GoString() string

// Value `0` of type `R_SPARC`. Compare against `elf.R_SPARC_NONE`.
const R_SPARC_NONE R_SPARC

// Value `1` of type `R_SPARC`. Compare against `elf.R_SPARC_8`.
const R_SPARC_8 R_SPARC

// Value `2` of type `R_SPARC`. Compare against `elf.R_SPARC_16`.
const R_SPARC_16 R_SPARC

// Value `3` of type `R_SPARC`. Compare against `elf.R_SPARC_32`.
const R_SPARC_32 R_SPARC

// Value `4` of type `R_SPARC`. Compare against `elf.R_SPARC_DISP8`.
const R_SPARC_DISP8 R_SPARC

// Value `5` of type `R_SPARC`. Compare against `elf.R_SPARC_DISP16`.
const R_SPARC_DISP16 R_SPARC

// Value `6` of type `R_SPARC`. Compare against `elf.R_SPARC_DISP32`.
const R_SPARC_DISP32 R_SPARC

// Value `7` of type `R_SPARC`. Compare against `elf.R_SPARC_WDISP30`.
const R_SPARC_WDISP30 R_SPARC

// Value `8` of type `R_SPARC`. Compare against `elf.R_SPARC_WDISP22`.
const R_SPARC_WDISP22 R_SPARC

// Value `9` of type `R_SPARC`. Compare against `elf.R_SPARC_HI22`.
const R_SPARC_HI22 R_SPARC

// Value `10` of type `R_SPARC`. Compare against `elf.R_SPARC_22`.
const R_SPARC_22 R_SPARC

// Value `11` of type `R_SPARC`. Compare against `elf.R_SPARC_13`.
const R_SPARC_13 R_SPARC

// Value `12` of type `R_SPARC`. Compare against `elf.R_SPARC_LO10`.
const R_SPARC_LO10 R_SPARC

// Value `13` of type `R_SPARC`. Compare against `elf.R_SPARC_GOT10`.
const R_SPARC_GOT10 R_SPARC

// Value `14` of type `R_SPARC`. Compare against `elf.R_SPARC_GOT13`.
const R_SPARC_GOT13 R_SPARC

// Value `15` of type `R_SPARC`. Compare against `elf.R_SPARC_GOT22`.
const R_SPARC_GOT22 R_SPARC

// Value `16` of type `R_SPARC`. Compare against `elf.R_SPARC_PC10`.
const R_SPARC_PC10 R_SPARC

// Value `17` of type `R_SPARC`. Compare against `elf.R_SPARC_PC22`.
const R_SPARC_PC22 R_SPARC

// Value `18` of type `R_SPARC`. Compare against `elf.R_SPARC_WPLT30`.
const R_SPARC_WPLT30 R_SPARC

// Value `19` of type `R_SPARC`. Compare against `elf.R_SPARC_COPY`.
const R_SPARC_COPY R_SPARC

// Value `20` of type `R_SPARC`. Compare against `elf.R_SPARC_GLOB_DAT`.
const R_SPARC_GLOB_DAT R_SPARC

// Value `21` of type `R_SPARC`. Compare against `elf.R_SPARC_JMP_SLOT`.
const R_SPARC_JMP_SLOT R_SPARC

// Value `22` of type `R_SPARC`. Compare against `elf.R_SPARC_RELATIVE`.
const R_SPARC_RELATIVE R_SPARC

// Value `23` of type `R_SPARC`. Compare against `elf.R_SPARC_UA32`.
const R_SPARC_UA32 R_SPARC

// Value `24` of type `R_SPARC`. Compare against `elf.R_SPARC_PLT32`.
const R_SPARC_PLT32 R_SPARC

// Value `25` of type `R_SPARC`. Compare against `elf.R_SPARC_HIPLT22`.
const R_SPARC_HIPLT22 R_SPARC

// Value `26` of type `R_SPARC`. Compare against `elf.R_SPARC_LOPLT10`.
const R_SPARC_LOPLT10 R_SPARC

// Value `27` of type `R_SPARC`. Compare against `elf.R_SPARC_PCPLT32`.
const R_SPARC_PCPLT32 R_SPARC

// Value `28` of type `R_SPARC`. Compare against `elf.R_SPARC_PCPLT22`.
const R_SPARC_PCPLT22 R_SPARC

// Value `29` of type `R_SPARC`. Compare against `elf.R_SPARC_PCPLT10`.
const R_SPARC_PCPLT10 R_SPARC

// Value `30` of type `R_SPARC`. Compare against `elf.R_SPARC_10`.
const R_SPARC_10 R_SPARC

// Value `31` of type `R_SPARC`. Compare against `elf.R_SPARC_11`.
const R_SPARC_11 R_SPARC

// Value `32` of type `R_SPARC`. Compare against `elf.R_SPARC_64`.
const R_SPARC_64 R_SPARC

// Value `33` of type `R_SPARC`. Compare against `elf.R_SPARC_OLO10`.
const R_SPARC_OLO10 R_SPARC

// Value `34` of type `R_SPARC`. Compare against `elf.R_SPARC_HH22`.
const R_SPARC_HH22 R_SPARC

// Value `35` of type `R_SPARC`. Compare against `elf.R_SPARC_HM10`.
const R_SPARC_HM10 R_SPARC

// Value `36` of type `R_SPARC`. Compare against `elf.R_SPARC_LM22`.
const R_SPARC_LM22 R_SPARC

// Value `37` of type `R_SPARC`. Compare against `elf.R_SPARC_PC_HH22`.
const R_SPARC_PC_HH22 R_SPARC

// Value `38` of type `R_SPARC`. Compare against `elf.R_SPARC_PC_HM10`.
const R_SPARC_PC_HM10 R_SPARC

// Value `39` of type `R_SPARC`. Compare against `elf.R_SPARC_PC_LM22`.
const R_SPARC_PC_LM22 R_SPARC

// Value `40` of type `R_SPARC`. Compare against `elf.R_SPARC_WDISP16`.
const R_SPARC_WDISP16 R_SPARC

// Value `41` of type `R_SPARC`. Compare against `elf.R_SPARC_WDISP19`.
const R_SPARC_WDISP19 R_SPARC

// Value `42` of type `R_SPARC`. Compare against `elf.R_SPARC_GLOB_JMP`.
const R_SPARC_GLOB_JMP R_SPARC

// Value `43` of type `R_SPARC`. Compare against `elf.R_SPARC_7`.
const R_SPARC_7 R_SPARC

// Value `44` of type `R_SPARC`. Compare against `elf.R_SPARC_5`.
const R_SPARC_5 R_SPARC

// Value `45` of type `R_SPARC`. Compare against `elf.R_SPARC_6`.
const R_SPARC_6 R_SPARC

// Value `46` of type `R_SPARC`. Compare against `elf.R_SPARC_DISP64`.
const R_SPARC_DISP64 R_SPARC

// Value `47` of type `R_SPARC`. Compare against `elf.R_SPARC_PLT64`.
const R_SPARC_PLT64 R_SPARC

// Value `48` of type `R_SPARC`. Compare against `elf.R_SPARC_HIX22`.
const R_SPARC_HIX22 R_SPARC

// Value `49` of type `R_SPARC`. Compare against `elf.R_SPARC_LOX10`.
const R_SPARC_LOX10 R_SPARC

// Value `50` of type `R_SPARC`. Compare against `elf.R_SPARC_H44`.
const R_SPARC_H44 R_SPARC

// Value `51` of type `R_SPARC`. Compare against `elf.R_SPARC_M44`.
const R_SPARC_M44 R_SPARC

// Value `52` of type `R_SPARC`. Compare against `elf.R_SPARC_L44`.
const R_SPARC_L44 R_SPARC

// Value `53` of type `R_SPARC`. Compare against `elf.R_SPARC_REGISTER`.
const R_SPARC_REGISTER R_SPARC

// Value `54` of type `R_SPARC`. Compare against `elf.R_SPARC_UA64`.
const R_SPARC_UA64 R_SPARC

// Value `55` of type `R_SPARC`. Compare against `elf.R_SPARC_UA16`.
const R_SPARC_UA16 R_SPARC

// Magic number for the elf trampoline, chosen wisely to be an immediate value.
const ARM_MAGIC_TRAMP_NUMBER

// ELF32 File header.
type Header32 struct{}

  // File identification.
  Ident [EI_NIDENT]byte

  // File type.
  Type uint16

  // Machine architecture.
  Machine uint16

  // ELF format version.
  Version uint32

  // Entry point.
  Entry uint32

  // Program header file offset.
  Phoff uint32

  // Section header file offset.
  Shoff uint32

  // Architecture-specific flags.
  Flags uint32

  // Size of ELF header in bytes.
  Ehsize uint16

  // Size of program header entry.
  Phentsize uint16

  // Number of program header entries.
  Phnum uint16

  // Size of section header entry.
  Shentsize uint16

  // Number of section header entries.
  Shnum uint16

  // Section name strings section.
  Shstrndx uint16

// ELF32 Section header.
type Section32 struct{}

  // Section name (index into the section header string table).
  Name uint32

  // Section type.
  Type uint32

  // Section flags.
  Flags uint32

  // Address in memory image.
  Addr uint32

  // Offset in file.
  Off uint32

  // Size in bytes.
  Size uint32

  // Index of a related section.
  Link uint32

  // Depends on section type.
  Info uint32

  // Alignment in bytes.
  Addralign uint32

  // Size of each entry in section.
  Entsize uint32

// ELF32 Program header.
type Prog32 struct{}

  // Entry type.
  Type uint32

  // File offset of contents.
  Off uint32

  // Virtual address in memory image.
  Vaddr uint32

  // Physical address (not used).
  Paddr uint32

  // Size of contents in file.
  Filesz uint32

  // Size of contents in memory.
  Memsz uint32

  // Access permission flags.
  Flags uint32

  // Alignment in memory and file.
  Align uint32

// ELF32 Dynamic structure. The ".dynamic" section contains an array of them.
type Dyn32 struct{}

  // Entry type.
  Tag int32

  // Integer/Address value.
  Val uint32

// ELF32 Compression header.
type Chdr32 struct{}

  // Type in the ELF `Chdr32` record. Stored in a 32-bit unsigned field.
  Type uint32

  // Size in the ELF `Chdr32` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Alignment constraint on the section address, in bytes. Zero and one impose no alignment requirement.
  Addralign uint32

// ELF32 Relocations that don't need an addend field.
type Rel32 struct{}

  // Location to be relocated.
  Off uint32

  // Relocation type and symbol index.
  Info uint32

// ELF32 Relocations that need an addend field.
type Rela32 struct{}

  // Location to be relocated.
  Off uint32

  // Relocation type and symbol index.
  Info uint32

  // Addend.
  Addend int32

// Extract the symbol table index from the ELF32 relocation information field.
func R_SYM32(info uint32) uint32

// Extract the relocation type from the ELF32 relocation information field.
func R_TYPE32(info uint32) uint32

// Pack the symbol index and relocation type into the ELF32 relocation information field.
func R_INFO32(sym, typ uint32) uint32

// ELF32 Symbol.
type Sym32 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name uint32

  // Value in the ELF `Sym32` record. Stored in a 32-bit unsigned field.
  Value uint32

  // Size in the ELF `Sym32` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Info in the ELF `Sym32` record. Stored in a 8-bit unsigned field.
  Info uint8

  // Other in the ELF `Sym32` record. Stored in a 8-bit unsigned field.
  Other uint8

  // Section table index associated with this ELF symbol. Special values indicate undefined or absolute symbols.
  Shndx uint16

// Sym32 size identifier in `debug/elf`. Refer to it as `elf.Sym32Size` in comparisons.
const Sym32Size

// Extract the binding from the high four bits of an ELF symbol’s `Info` field.
func ST_BIND(info uint8) SymBind

// Extract the symbol type from the low four bits of `Info`.
func ST_TYPE(info uint8) SymType

// Pack the symbol binding and type into the `Info` byte of a symbol entry.
func ST_INFO(bind SymBind, typ SymType) uint8

// Extract the visibility bits from the ELF symbol’s `Other` byte.
func ST_VISIBILITY(other uint8) SymVis

// ELF64 file header.
type Header64 struct{}

  // File identification.
  Ident [EI_NIDENT]byte

  // File type.
  Type uint16

  // Machine architecture.
  Machine uint16

  // ELF format version.
  Version uint32

  // Entry point.
  Entry uint64

  // Program header file offset.
  Phoff uint64

  // Section header file offset.
  Shoff uint64

  // Architecture-specific flags.
  Flags uint32

  // Size of ELF header in bytes.
  Ehsize uint16

  // Size of program header entry.
  Phentsize uint16

  // Number of program header entries.
  Phnum uint16

  // Size of section header entry.
  Shentsize uint16

  // Number of section header entries.
  Shnum uint16

  // Section name strings section.
  Shstrndx uint16

// ELF64 Section header.
type Section64 struct{}

  // Section name (index into the section header string table).
  Name uint32

  // Section type.
  Type uint32

  // Section flags.
  Flags uint64

  // Address in memory image.
  Addr uint64

  // Offset in file.
  Off uint64

  // Size in bytes.
  Size uint64

  // Index of a related section.
  Link uint32

  // Depends on section type.
  Info uint32

  // Alignment in bytes.
  Addralign uint64

  // Size of each entry in section.
  Entsize uint64

// ELF64 Program header.
type Prog64 struct{}

  // Entry type.
  Type uint32

  // Access permission flags.
  Flags uint32

  // File offset of contents.
  Off uint64

  // Virtual address in memory image.
  Vaddr uint64

  // Physical address (not used).
  Paddr uint64

  // Size of contents in file.
  Filesz uint64

  // Size of contents in memory.
  Memsz uint64

  // Alignment in memory and file.
  Align uint64

// ELF64 Dynamic structure. The ".dynamic" section contains an array of them.
type Dyn64 struct{}

  // Entry type.
  Tag int64

  // Integer/address value
  Val uint64

// ELF64 Compression header.
type Chdr64 struct{}

  // Type in the ELF `Chdr64` record. Stored in a 32-bit unsigned field.
  Type uint32

  // Size in the ELF `Chdr64` record. Stored in a 64-bit unsigned field.
  Size uint64

  // Alignment constraint on the section address, in bytes. Zero and one impose no alignment requirement.
  Addralign uint64

// ELF64 relocations that don't need an addend field.
type Rel64 struct{}

  // Location to be relocated.
  Off uint64

  // Relocation type and symbol index.
  Info uint64

// ELF64 relocations that need an addend field.
type Rela64 struct{}

  // Location to be relocated.
  Off uint64

  // Relocation type and symbol index.
  Info uint64

  // Addend.
  Addend int64

// Extract the symbol table index from the ELF64 relocation information field.
func R_SYM64(info uint64) uint32

// Extract the relocation type from the ELF64 relocation information field.
func R_TYPE64(info uint64) uint32

// Pack the symbol index and relocation type into the ELF64 relocation information field.
func R_INFO(sym, typ uint32) uint64

// ELF64 symbol table entries.
type Sym64 struct{}

  // String table index of name.
  Name uint32

  // Type and binding information.
  Info uint8

  // Reserved (not used).
  Other uint8

  // Section index of symbol.
  Shndx uint16

  // Symbol value.
  Value uint64

  // Size of associated object.
  Size uint64

// Sym64 size identifier in `debug/elf`. Refer to it as `elf.Sym64Size` in comparisons.
const Sym64Size

// Dynamic version flags.
type DynamicVersionFlag struct{}

// Version definition of the file.
const VER_FLG_BASE DynamicVersionFlag

// Weak version identifier.
const VER_FLG_WEAK DynamicVersionFlag

// Reference exists for informational purposes.
const VER_FLG_INFO DynamicVersionFlag

// A FileHeader represents an ELF file header.
type FileHeader struct{}

  // Class in the ELF `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  Class Class

  // Data in the ELF `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  Data Data

  // Version in the ELF `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  Version Version

  // Osabi in the ELF `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  OSABI OSABI

  // Abi version in the ELF `FileHeader` record. Stored in a 8-bit unsigned field.
  ABIVersion uint8

  // Byte order used for multi-byte fields. Use this when decoding section data.
  ByteOrder binary.ByteOrder

  // Type in the ELF `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Target machine architecture encoded in the COFF file header.
  Machine Machine

  // Virtual address at which the loader begins execution.
  Entry uint64

// A File represents an open ELF file.
type File struct{}

  // Embedded field `FileHeader`. Access it with `v.FileHeader` to select this component explicitly.
  FileHeader FileHeader

  // Section headers and their contents in file order. Use `Section` to look up a section by name.
  Sections []*Section

  // Progs in the ELF `File` record. Inspect this field after decoding the corresponding file entry.
  Progs []*Prog

  // Close closes the [File]. If the [File] was created using [NewFile] directly instead of [Open], Close has no effect.
  func (v File) Close() error

  // SectionByType returns the first section in f with the given type, or nil if there is no such section.
  func (v File) SectionByType(typ SectionType) *Section

  // Section returns a section with the given name, or nil if no such section exists.
  func (v File) Section(name string) *Section

  // Read the embedded DWARF debugging sections and return data suitable for source-level inspection.
  func (v File) DWARF() (*dwarf.Data, error)

  // Symbols returns the symbol table for f. The symbols will be listed in the order they appear in f.
  func (v File) Symbols() ([]Symbol, error)

  // DynamicSymbols returns the dynamic symbol table for f. The symbols will be listed in the order they appear in f.
  func (v File) DynamicSymbols() ([]Symbol, error)

  // ImportedSymbols returns the names of all symbols referred to by the binary f that are expected to be satisfied by other libraries at dynamic load time. It does not return weak symbols.
  func (v File) ImportedSymbols() ([]ImportedSymbol, error)

  // DynamicVersions returns version information for a dynamic object.
  func (v File) DynamicVersions() ([]DynamicVersion, error)

  // DynamicVersionNeeds returns version dependencies for a dynamic object.
  func (v File) DynamicVersionNeeds() ([]DynamicVersionNeed, error)

  // ImportedLibraries returns the names of all libraries referred to by the binary f that are expected to be linked with the binary at dynamic link time.
  func (v File) ImportedLibraries() ([]string, error)

  // DynString returns the strings listed for the given tag in the file's dynamic section.
  func (v File) DynString(tag DynTag) ([]string, error)

  // DynValue returns the values listed for the given tag in the file's dynamic section.
  func (v File) DynValue(tag DynTag) ([]uint64, error)

// A SectionHeader represents a single ELF section header.
type SectionHeader struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Type in the ELF `SectionHeader` record. Inspect this field after decoding the corresponding file entry.
  Type SectionType

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags SectionFlag

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint64

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint64

  // Size in the ELF `SectionHeader` record. Stored in a 64-bit unsigned field.
  Size uint64

  // Index of the related section. The section type determines how to interpret this link.
  Link uint32

  // Info in the ELF `SectionHeader` record. Stored in a 32-bit unsigned field.
  Info uint32

  // Alignment constraint on the section address, in bytes. Zero and one impose no alignment requirement.
  Addralign uint64

  // Size of one fixed-length table entry in bytes, or zero when entries have variable length.
  Entsize uint64

  // FileSize is the size of this section in the file in bytes. If a section is compressed, FileSize is the size of the compressed data, while Size (above) is the size of the uncompressed data.
  FileSize uint64

// A Section represents a single section in an ELF file.
type Section struct{}

  // Embedded field `SectionHeader`. Access it with `v.SectionHeader` to select this component explicitly.
  SectionHeader SectionHeader

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Data reads and returns the contents of the ELF section. Even if the section is stored compressed in the ELF file, Data returns uncompressed data.
  func (v Section) Data() ([]byte, error)

  // Open returns a new ReadSeeker reading the ELF section. Even if the section is stored compressed in the ELF file, the ReadSeeker reads uncompressed data.
  func (v Section) Open() io.ReadSeeker

// A ProgHeader represents a single ELF program header.
type ProgHeader struct{}

  // Type in the ELF `ProgHeader` record. Inspect this field after decoding the corresponding file entry.
  Type ProgType

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags ProgFlag

  // Off in the ELF `ProgHeader` record. Stored in a 64-bit unsigned field.
  Off uint64

  // Vaddr in the ELF `ProgHeader` record. Stored in a 64-bit unsigned field.
  Vaddr uint64

  // Reserved space preserving the binary layout of `ProgHeader`. Leave this field at its zero value.
  Paddr uint64

  // Size in bytes of this segment’s data in the file. The in-memory extent may be larger.
  Filesz uint64

  // Number of bytes occupied by the segment in memory, including zero-filled space.
  Memsz uint64

  // Required alignment expressed as a power of two for this Mach-O entry.
  Align uint64

// A Prog represents a single ELF program header in an ELF binary.
type Prog struct{}

  // Embedded field `ProgHeader`. Access it with `v.ProgHeader` to select this component explicitly.
  ProgHeader ProgHeader

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Open returns a new ReadSeeker reading the ELF program body.
  func (v Prog) Open() io.ReadSeeker

// A Symbol represents an entry in an ELF symbol table section.
type Symbol struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Info in the ELF `Symbol` record. Inspect this field after decoding the corresponding file entry.
  Info byte

  // Other in the ELF `Symbol` record. Inspect this field after decoding the corresponding file entry.
  Other byte

  // HasVersion reports whether the symbol has any version information. This will only be true for the dynamic symbol table.
  HasVersion bool

  // VersionIndex is the symbol's version index. Use the methods of the [VersionIndex] type to access it. This field is only meaningful if HasVersion is true.
  VersionIndex VersionIndex

  // Section in the ELF `Symbol` record. Inspect this field after decoding the corresponding file entry.
  Section SectionIndex

  // Value in the ELF `Symbol` record. Stored in a 64-bit unsigned field.
  Value uint64

  // Size in the ELF `Symbol` record. Stored in a 64-bit unsigned field.
  Size uint64

  // These fields are present only for the dynamic symbol table.
  Version string

  // Name of the shared library that provides this imported symbol.
  Library string

// Reports format error in `debug/elf`. Inspect it with `errors.As` to recover typed failure details.
type FormatError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v FormatError) Error() string

// Open opens the named file using [os.Open] and prepares it for use as an ELF binary.
func Open(name string) (*File, error)

// NewFile creates a new [File] for accessing an ELF binary in an underlying reader. The ELF binary is expected to start at position 0 in the ReaderAt.
func NewFile(r io.ReaderAt) (*File, error)

// ErrNoSymbols is returned by [File.Symbols] and [File.DynamicSymbols] if there is no such section in the File.
var ErrNoSymbols

// Imported symbol representation used by `debug/elf`. Returned by `elf.File.ImportedSymbols()`.
type ImportedSymbol struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Version in the ELF `ImportedSymbol` record. Inspect this field after decoding the corresponding file entry.
  Version string

  // Name of the shared library that provides this imported symbol.
  Library string

// VersionIndex is the type of a [Symbol] version index.
type VersionIndex struct{}

  // IsHidden reports whether the symbol is hidden within the version. This means that the symbol can only be seen by specifying the exact version.
  func (v VersionIndex) IsHidden() bool

  // Index returns the version index. If this is the value 0, it means that the symbol is local, and is not visible externally. If this is the value 1, it means that the symbol is in the base version, and has no specific version; it may or may not match a [DynamicVersion.Index] in the slice returned by [File.DynamicVersions]. Other values will match either [DynamicVersion.Index] in the slice returned by [File.DynamicVersions], or [DynamicVersionDep.Index] in the Needs field of the elements of the slice returned by [File.DynamicVersionNeeds]. In general, a defined symbol will have an index referring to DynamicVersions, and an undefined symbol will have an index referring to some version in DynamicVersionNeeds.
  func (v VersionIndex) Index() uint16

// DynamicVersion is a version defined by a dynamic object. This describes entries in the ELF SHT_GNU_verdef section. We assume that the vd_version field is 1. Note that the name of the version appears here; it is not in the first Deps entry as it is in the ELF file.
type DynamicVersion struct{}

  // Name of version defined by this index.
  Name string

  // Version index.
  Index uint16

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags DynamicVersionFlag

  // Names of versions that this version depends upon.
  Deps []string

// DynamicVersionNeed describes a shared library needed by a dynamic object, with a list of the versions needed from that shared library. This describes entries in the ELF SHT_GNU_verneed section. We assume that the vn_version field is 1.
type DynamicVersionNeed struct{}

  // Shared library name.
  Name string

  // Dependencies.
  Needs []DynamicVersionDep

// DynamicVersionDep is a version needed from some shared library.
type DynamicVersionDep struct{}

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags DynamicVersionFlag

  // Version index.
  Index uint16

  // Name of required version.
  Dep string
