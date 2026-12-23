## An internal editor class intended for keeping the data of unrecognized resources.
class MissingResource extends Resource:

  ## The name of the class this resource was supposed to be (see `Object.get_class`).
  var original_class: String

  ## If set to `true`, allows new properties to be added on top of the existing ones with `Object.set`.
  var recording_properties: bool
