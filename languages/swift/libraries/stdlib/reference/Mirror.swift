/// Operations declared on `Mirror` by the Swift standard library.
extension Mirror {

  /// A mirror of the subject's superclass, if one exists.
  var superclassMirror: Mirror?

  /// Returns a specific descendant of the reflected subject, or `nil` if no such descendant exists.
  func descendant(_ first: MirrorPath, _ rest: MirrorPath...) -> Any?

  /// Read the property `Mirror.description` for a value of type `String`.
  var description: String

  /// Read the property `Mirror.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

}
