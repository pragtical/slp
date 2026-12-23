## Framebuffer pass attachment description (used by `RenderingDevice`).
class RDFramebufferPass extends RefCounted:

  ## Color attachments in order starting from 0. If this attachment is not used by the shader, pass ATTACHMENT_UNUSED to skip.
  var color_attachments: PackedInt32Array

  ## Depth attachment. ATTACHMENT_UNUSED should be used if no depth buffer is required for this pass.
  var depth_attachment: int

  ## Used for multipass framebuffers (more than one render pass). Converts an attachment to an input. Make sure to also supply it properly in the `RDUniform` for the uniform set.
  var input_attachments: PackedInt32Array

  ## Attachments to preserve in this pass (otherwise they are erased).
  var preserve_attachments: PackedInt32Array

  ## If the color attachments are multisampled, non-multisampled resolve attachments can be provided.
  var resolve_attachments: PackedInt32Array

  ## Attachment is unused.
  const ATTACHMENT_UNUSED = -1
