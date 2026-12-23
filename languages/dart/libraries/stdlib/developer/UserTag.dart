import 'dart:developer';

/// A UserTag can be used to group samples in the DevTools CPU profiler.
class UserTag {

  /// Declared by `dart:developer`. Use `UserTag(String label);` on `UserTag`.
  UserTag(String label);

  /// The default UserTag with label 'Default'.
  UserTag defaultTag;

  /// Label of this UserTag.
  String label;

  /// Make this UserTag the current tag for the isolate. Returns the current tag before setting.
  UserTag makeCurrent();

  /// The maximum number of UserTag instances that can be created by a program.
  static const int maxUserTags;

}
