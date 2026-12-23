## Attachment format (used by `RenderingDevice`).
class RDAttachmentFormat extends RefCounted:

  ## The attachment's data format.
  var format: int

  ## The number of samples used when sampling the attachment.
  var samples: int

  ## The attachment's usage flags, which determine what can be done with it.
  var usage_flags: int
