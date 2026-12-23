## An internal editor class intended for keeping the data of unrecognized nodes.
class MissingNode extends Node:

  ## The name of the class this node was supposed to be (see `Object.get_class`).
  var original_class: String

  ## Returns the path of the scene this node was instance of originally.
  var original_scene: String

  ## If `true`, allows new properties to be set along with existing ones. If `false`, only existing properties' values can be set, and new properties cannot be added.
  var recording_properties: bool

  ## If `true`, allows new signals to be connected to along with existing ones. If `false`, only existing signals can be connected to, and new signals cannot be added.
  var recording_signals: bool
