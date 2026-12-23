import 'dart:html';

/// Use `Permissions` from `dart:html` as a class type.
class Permissions {

  /// Declared by `dart:html`. Use `Future<PermissionStatus> query(Map permission);` on `Permissions`.
  Future<PermissionStatus> query(Map permission);

  /// Declared by `dart:html`. Use `Future<PermissionStatus> request(Map permissions);` on `Permissions`.
  Future<PermissionStatus> request(Map permissions);

  /// Declared by `dart:html`. Use `Future<PermissionStatus> requestAll(List<Map> permissions);` on `Permissions`.
  Future<PermissionStatus> requestAll(List<Map> permissions);

  /// Declared by `dart:html`. Use `Future<PermissionStatus> revoke(Map permission);` on `Permissions`.
  Future<PermissionStatus> revoke(Map permission);

}
