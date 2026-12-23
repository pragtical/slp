## Parent class for camera settings.
class CameraAttributes extends Resource:

  ## If `true`, enables the tonemapping auto exposure mode of the scene renderer. If `true`, the renderer will automatically determine the exposure setting to adapt to the scene's illumination and the observed light.
  var auto_exposure_enabled: bool

  ## The scale of the auto exposure effect. Affects the intensity of auto exposure.
  var auto_exposure_scale: float

  ## The speed of the auto exposure effect. Affects the time needed for the camera to perform auto exposure.
  var auto_exposure_speed: float

  ## Multiplier for the exposure amount. A higher value results in a brighter image.
  var exposure_multiplier: float

  ## Sensitivity of camera sensors, measured in ISO. A higher sensitivity results in a brighter image.
  var exposure_sensitivity: float
