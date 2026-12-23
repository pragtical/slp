import 'dart:io';

/// Facilities for overriding various APIs of `dart:io` with mock implementations.
///
/// This abstract base class should be extended with overrides for the operations needed to construct mocks. The implementations in this base class default to the actual `dart:io` implementation. For example:
class IOOverrides {

  /// Declared by `dart:io`. Use `IOOverrides();` on `IOOverrides`.
  IOOverrides();

  /// Creates a new Directory object for the given `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `new Directory()` and `new Directory.fromUri()`.
  Directory createDirectory(String path);

  /// Creates a new File object for the given `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `new File()` and `new File.fromUri()`.
  File createFile(String path);

  /// Returns a new Link object for the given `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `new Link()` and `new Link.fromUri()`.
  Link createLink(String path);

  /// Declared by `dart:io`. Use `IOOverrides? current;` on `IOOverrides`.
  IOOverrides? current;

  /// Exit the Dart VM process immediately with the given exit code.
  ///
  /// When this override is installed, this function overrides the behavior of `exit(...)`.
  ///
  /// Available since Dart 3.10.
  Never exit(int code);

  /// Returns a Stream of FileSystemEvents.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.watch()`.
  Stream<FileSystemEvent> fsWatch(String path, int events, bool recursive);

  /// Returns `true` when FileSystemEntity.watch is supported.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.isWatchSupported`.
  bool fsWatchIsSupported();

  /// Asynchronously returns the FileSystemEntityType for `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.type`.
  Future<FileSystemEntityType> fseGetType(String path, bool followLinks);

  /// Returns the FileSystemEntityType for `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.typeSync`.
  FileSystemEntityType fseGetTypeSync(String path, bool followLinks);

  /// Asynchronously returns `true` if `path1` and `path2` are paths to the same file system object.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.identical`.
  Future<bool> fseIdentical(String path1, String path2);

  /// Returns `true` if `path1` and `path2` are paths to the same file system object.
  ///
  /// When this override is installed, this function overrides the behavior of `FileSystemEntity.identicalSync`.
  bool fseIdenticalSync(String path1, String path2);

  /// Returns the current working directory.
  ///
  /// When this override is installed, this function overrides the behavior of the static getter `Directory.current`
  Directory getCurrentDirectory();

  /// Returns the system temporary directory.
  ///
  /// When this override is installed, this function overrides the behavior of `Directory.systemTemp`.
  Directory getSystemTempDirectory();

  /// The IOOverrides to use in the root Zone.
  ///
  /// These are the IOOverrides that will be used in the root Zone, and in Zone's that do not set IOOverrides and whose ancestors up to the root Zone also do not set IOOverrides.
  set global;

  /// Runs `body` in a fresh Zone using the overrides found in `overrides`.
  ///
  /// Note that `overrides` should be an instance of a class that extends IOOverrides.
  static R runWithIOOverrides<R>(R body(), IOOverrides overrides);

  /// Runs `body` in a fresh Zone using the provided overrides.
  ///
  /// See the documentation on the corresponding methods of IOOverrides for information about what the optional arguments do.
  ///
  /// Available since Dart 3.10.
  static R runZoned<R>(R body(), { Directory createDirectory( String )?, Directory getCurrentDirectory()?, void setCurrentDirectory( String )?, Directory getSystemTempDirectory()?, File createFile( String )?, Future<FileStat> stat( String )?, FileStat statSync( String )?, Future<bool> fseIdentical( String, String )?, bool fseIdenticalSync( String, String )?, Future<FileSystemEntityType> fseGetType( String, bool )?, FileSystemEntityType fseGetTypeSync( String, bool )?, Stream<FileSystemEvent> fsWatch( String, int, bool )?, bool fsWatchIsSupported()?, Link createLink( String )?, Future<Socket> socketConnect( dynamic, int, { dynamic sourceAddress, int sourcePort, Duration? timeout, })?, Future<ConnectionTask<Socket>> socketStartConnect( dynamic, int, { dynamic sourceAddress, int sourcePort, })?, Future<ServerSocket> serverSocketBind( dynamic, int, { int backlog, bool shared, bool v6Only, })?, Stdin stdin()?, Stdout stdout()?, Stdout stderr()?, @Since.new("3.10") Never exit( int )?, });

  /// Asynchronously returns a ServerSocket that connects to the given address and port when successful.
  ///
  /// When this override is installed, this function overrides the behavior of `ServerSocket.bind(...)`.
  Future<ServerSocket> serverSocketBind(dynamic address, int port, { int backlog = 0, bool v6Only = false, bool shared = false, });

  /// Sets the current working directory to be `path`.
  ///
  /// When this override is installed, this function overrides the behavior of the setter `Directory.current`.
  void setCurrentDirectory(String path);

  /// Asynchronously returns a Socket connected to the given host and port.
  ///
  /// When this override is installed, this function overrides the behavior of `Socket.connect(...)`.
  Future<Socket> socketConnect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, Duration? timeout, });

  /// Asynchronously returns a ConnectionTask that connects to the given host and port when successful.
  ///
  /// When this override is installed, this function overrides the behavior of `Socket.startConnect(...)`.
  Future<ConnectionTask<Socket>> socketStartConnect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, });

  /// Asynchronously returns FileStat information for `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `FileStat.stat()`.
  Future<FileStat> stat(String path);

  /// Returns FileStat information for `path`.
  ///
  /// When this override is installed, this function overrides the behavior of `FileStat.statSync()`.
  FileStat statSync(String path);

  /// The standard output stream of errors written by this program.
  ///
  /// When this override is installed, this getter overrides the behavior of the top-level `stderr` getter.
  Stdout stderr;

  /// The standard input stream of data read by this program.
  ///
  /// When this override is installed, this getter overrides the behavior of the top-level `stdin` getter.
  Stdin stdin;

  /// The standard output stream of data written by this program.
  ///
  /// When this override is installed, this getter overrides the behavior of the top-level `stdout` getter.
  Stdout stdout;

}
