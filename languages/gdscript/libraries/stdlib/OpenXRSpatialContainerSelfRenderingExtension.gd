## OpenXR extension that defines "self rendering" for spatial containers.
class OpenXRSpatialContainerSelfRenderingExtension extends OpenXRExtensionWrapper:

  ## Returns `true` if spatial container self rendering is enabled in the project settings and available on the current runtime.
  func is_enabled() -> bool: pass
