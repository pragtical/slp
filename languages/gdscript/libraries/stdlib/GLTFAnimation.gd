## Animation data held in a glTF document during import or export.
class GLTFAnimation extends Resource:

  ## Gets additional arbitrary data in this `GLTFAnimation` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func get_additional_data(extension_name: StringName) -> Variant: pass

  ## Sets additional arbitrary data in this `GLTFAnimation` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func set_additional_data(extension_name: StringName, additional_data: Variant) -> void: pass

  ## Enable repeated playback of the animation.
  var loop: bool

  ## The original name of the animation.
  var original_name: String
