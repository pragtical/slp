## A tracked object.
class XRTracker extends RefCounted:

  ## The description of this tracker.
  var description: String

  ## The unique name of this tracker. The trackers that are available differ between various XR runtimes and can often be configured by the user. Godot maintains a number of reserved names that it expects the `XRInterface` to implement if applicable:
  var name: StringName

  ## The type of tracker.
  var type: int
