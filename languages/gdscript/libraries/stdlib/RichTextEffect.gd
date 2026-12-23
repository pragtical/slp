## A custom effect for a `RichTextLabel`.
class RichTextEffect extends Resource:

  ## Override this method to modify properties in `char_fx`. The method must return `true` if the character could be transformed successfully. If the method returns `false`, it will skip transformation to avoid displaying broken text.
  func _process_custom_fx(char_fx: CharFXTransform) -> bool: pass
