## Helper node that will automatically manage displaying render models.
class OpenXRRenderModelManager extends Node3D:

  ## Emitted when a render model node is added as a child to this node.
  signal render_model_added(render_model: OpenXRRenderModel)

  ## Emitted when a render model child node is about to be removed from this node.
  signal render_model_removed(render_model: OpenXRRenderModel)

  ## Position render models local to this pose (this will adjust the position of the render models container node).
  var make_local_to_pose: String

  ## Limits render models to the specified tracker. Include: 0 = All render models, 1 = Render models not related to a tracker, 2 = Render models related to the left hand tracker, 3 = Render models related to the right hand tracker.
  var tracker: int

  ## All active render models are shown regardless of what tracker they relate to.
  const RENDER_MODEL_TRACKER_ANY = 0

  ## Only active render models are shown that are not related to any tracker we manage.
  const RENDER_MODEL_TRACKER_NONE_SET = 1

  ## Only active render models are shown that are related to the left hand tracker.
  const RENDER_MODEL_TRACKER_LEFT_HAND = 2

  ## Only active render models are shown that are related to the right hand tracker.
  const RENDER_MODEL_TRACKER_RIGHT_HAND = 3
