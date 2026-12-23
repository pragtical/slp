## Stores information about the audio buses.
class AudioBusLayout extends Resource:

  ## Clears and generates the layout based on the current buses of the `AudioServer`.
  func generate_from_server_bus_layout() -> void: pass

  ## Applies the layout to the `AudioServer` buses.
  func set_server_bus_layout() -> void: pass
