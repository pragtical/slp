import 'dart:io';

/// Information about the environment in which the current program is running.
///
/// Platform provides information such as the operating system, the hostname of the computer, the value of environment variables, the path to the running program, and other global properties of the program being run.
class Platform {

  /// The environment for this process as a map from string key to string value.
  ///
  /// The map is unmodifiable, and its content is retrieved from the operating system on its first use.
  Map<String, String> environment;

  /// The path of the executable used to run the script in this isolate. Usually `dart` when running on the Dart VM or the compiled script name (`script_name.exe`).
  ///
  /// The literal path used to identify the executable. This path might be relative or just be a name from which the executable was found by searching the system path.
  String executable;

  /// The flags passed to the executable used to run the script in this isolate.
  ///
  /// These are the command-line flags to the executable that precedes the script name. Provides a new list every time the value is read.
  List<String> executableArguments;

  /// Whether the operating system is a version of Android.
  bool isAndroid;

  /// Whether the operating system is a version of Fuchsia.
  bool isFuchsia;

  /// Whether the operating system is a version of iOS.
  bool isIOS;

  /// Whether the operating system is a version of Linux.
  ///
  /// This value is `false` if the operating system is a specialized version of Linux that identifies itself by a different name, for example Android (see isAndroid).
  bool isLinux;

  /// Whether the operating system is a version of macOS.
  bool isMacOS;

  /// Whether the operating system is a version of Microsoft Windows.
  bool isWindows;

  /// The current operating system's default line terminator.
  ///
  /// The default character sequence that the operating system uses to separate or terminate text lines.
  String lineTerminator;

  /// The local hostname for the system.
  ///
  /// For example: "mycomputer.corp.example.com" "mycomputer"
  String localHostname;

  /// Get the name of the current locale.
  ///
  /// The result usually consists of
  String localeName;

  /// The number of individual execution units of the machine.
  int numberOfProcessors;

  /// A string representing the operating system or platform.
  ///
  /// Possible values include:
  String operatingSystem;

  /// A string representing the version of the operating system or platform.
  ///
  /// The format of this string will vary by operating system, platform and version and is not suitable for parsing. For example: "Linux 5.11.0-1018-gcp #20~20.04.2-Ubuntu SMP Fri Sep 3 01:01:37 UTC 2021" "Version 14.5 (Build 18E182)" '"Windows 10 Pro" 10.0 (Build 19043)'
  String operatingSystemVersion;

  /// The `--packages` flag passed to the executable used to run the script in this isolate.
  ///
  /// If present, it specifies a file describing how Dart packages are looked up.
  String? packageConfig;

  /// The path separator used by the operating system to separate components in file paths.
  String pathSeparator;

  /// The path of the executable used to run the script in this isolate after it has been resolved by the OS.
  ///
  /// This is the absolute path, with all symlinks resolved, to the executable used to run the script.
  String resolvedExecutable;

  /// The absolute URI of the script being run in this isolate.
  ///
  /// If the script argument on the command line is relative, it is resolved to an absolute URI before fetching the script, and that absolute URI is returned.
  Uri script;

  /// The version of the current Dart runtime.
  ///
  /// The value is a semantic versioning string representing the version of the current Dart runtime, possibly followed by whitespace and other version and build details.
  String version;

}
