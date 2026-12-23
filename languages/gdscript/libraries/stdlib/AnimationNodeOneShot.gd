## Plays an animation once in an `AnimationNodeBlendTree`.
class AnimationNodeOneShot extends AnimationNodeSync:

  ## If `true`, the sub-animation will abort if resumed with a reset after a prior interruption.
  var abort_on_reset: bool

  ## If `true`, the sub-animation will restart automatically after finishing.
  var autorestart: bool

  ## The delay after which the automatic restart is triggered, in seconds.
  var autorestart_delay: float

  ## If `autorestart` is `true`, a random additional delay (in seconds) between 0 and this value will be added to `autorestart_delay`.
  var autorestart_random_delay: float

  ## If `true`, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
  var break_loop_at_end: bool

  ## Determines how cross-fading between animations is eased. If empty, the transition will be linear. Should be a unit `Curve`.
  var fadein_curve: Curve

  ## The fade-in duration. For example, setting this to `1.0` for a 5 second length animation will produce a cross-fade that starts at 0 second and ends at 1 second during the animation.
  var fadein_time: float

  ## Determines how cross-fading between animations is eased. If empty, the transition will be linear. Should be a unit `Curve`.
  var fadeout_curve: Curve

  ## The fade-out duration. For example, setting this to `1.0` for a 5 second length animation will produce a cross-fade that starts at 4 second and ends at 5 second during the animation.
  var fadeout_time: float

  ## The blend type.
  var mix_mode: int

  ## The default state of the request. Nothing is done.
  const ONE_SHOT_REQUEST_NONE = 0

  ## The request to play the animation connected to "shot" port.
  const ONE_SHOT_REQUEST_FIRE = 1

  ## The request to stop the animation connected to "shot" port.
  const ONE_SHOT_REQUEST_ABORT = 2

  ## The request to fade out the animation connected to "shot" port.
  const ONE_SHOT_REQUEST_FADE_OUT = 3

  ## Blends two animations. See also `AnimationNodeBlend2`.
  const MIX_MODE_BLEND = 0

  ## Blends two animations additively. See also `AnimationNodeAdd2`.
  const MIX_MODE_ADD = 1
