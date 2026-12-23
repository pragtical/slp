import 'dart:ffi';

/// An application binary interface (ABI).
///
/// An ABI defines the memory layout of data and the function call protocol for native code. It is usually defined by the an operating system for each architecture that operating system runs on.
class Abi {

  /// The ABI the Dart VM is currently running on.
  Abi.current();

  /// The application binary interface for Android on the Arm architecture.
  static const Abi androidArm;

  /// The application binary interface for Android on the Arm64 architecture.
  static const Abi androidArm64;

  /// The application binary interface for Android on the IA32 architecture.
  static const Abi androidIA32;

  /// The application binary interface for Android on 64-bit RISC-V.
  static const Abi androidRiscv64;

  /// The application binary interface for Android on the X64 architecture.
  static const Abi androidX64;

  /// The application binary interface for Fuchsia on the Arm64 architecture.
  static const Abi fuchsiaArm64;

  /// The application binary interface for Fuchsia on the Riscv64 architecture.
  static const Abi fuchsiaRiscv64;

  /// The application binary interface for Fuchsia on the X64 architecture.
  static const Abi fuchsiaX64;

  /// The application binary interface for iOS on the Arm architecture.
  static const Abi iosArm;

  /// The application binary interface for iOS on the Arm64 architecture.
  static const Abi iosArm64;

  /// The application binary interface for iOS on the Arm64e architecture with pointer authentication.
  static const Abi iosArm64e;

  /// The application binary interface for iOS on the X64 architecture.
  static const Abi iosX64;

  /// The application binary interface for Linux on the Arm architecture.
  ///
  /// Does not distinguish between hard and soft fp. Currently, no uses of Abi require this distinction.
  static const Abi linuxArm;

  /// The application binary interface for linux on the Arm64 architecture.
  static const Abi linuxArm64;

  /// The application binary interface for linux on the IA32 architecture.
  static const Abi linuxIA32;

  /// The application binary interface for linux on 32-bit RISC-V.
  static const Abi linuxRiscv32;

  /// The application binary interface for linux on 64-bit RISC-V.
  static const Abi linuxRiscv64;

  /// The application binary interface for linux on the X64 architecture.
  static const Abi linuxX64;

  /// The application binary interface for MacOS on the Arm64 architecture.
  static const Abi macosArm64;

  /// The application binary interface for MacOS on the Arm64 architecture with pointer authentication.
  static const Abi macosArm64e;

  /// The application binary interface for MacOS on the X64 architecture.
  static const Abi macosX64;

  /// A string representation of this ABI.
  ///
  /// The string is equal to the 'on' part from `Platform.version` and `dart --version`.
  String toString();

  /// The ABIs that the DartVM can run on.
  static const List<Abi> values;

  /// The application binary interface for Windows on the Arm64 architecture.
  static const Abi windowsArm64;

  /// The application binary interface for Windows on the IA32 architecture.
  static const Abi windowsIA32;

  /// The application binary interface for Windows on the X64 architecture.
  static const Abi windowsX64;

}
