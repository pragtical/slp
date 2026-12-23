## A helper to handle dictionaries which look like JSONRPC documents.
class JSONRPC extends Object:

  ## Returns a dictionary in the form of a JSON-RPC notification. Notifications are one-shot messages which do not expect a response.
  func make_notification(method: String, params: Variant) -> Dictionary: pass

  ## Returns a dictionary in the form of a JSON-RPC request. Requests are sent to a server with the expectation of a response. The ID field is used for the server to specify which exact request it is responding to.
  func make_request(method: String, params: Variant, id: Variant) -> Dictionary: pass

  ## When a server has received and processed a request, it is expected to send a response. If you did not want a response then you need to have sent a Notification instead.
  func make_response(result: Variant, id: Variant) -> Dictionary: pass

  ## Creates a response which indicates a previous reply has failed in some way.
  func make_response_error(code: int, message: String, id: Variant = null) -> Dictionary: pass

  ## Given a Dictionary which takes the form of a JSON-RPC request: unpack the request and run it. Methods are resolved by looking at the field called "method" and looking for an equivalently named function in the JSONRPC object. If one is found that method is called.
  func process_action(action: Variant, recurse: bool = false) -> Variant: pass
  ## Engine callback for process string in `JSONRPC`. Provide the result as `String`.
  func process_string(action: String) -> String: pass

  ## Registers a callback for the given method name.
  func set_method(name: String, callback: Callable) -> void: pass

  ## The request could not be parsed as it was not valid by JSON standard (`JSON.parse` failed).
  const PARSE_ERROR = -32700

  ## A method call was requested but the request's format is not valid.
  const INVALID_REQUEST = -32600

  ## A method call was requested but no function of that name existed in the JSONRPC subclass.
  const METHOD_NOT_FOUND = -32601

  ## A method call was requested but the given method parameters are not valid. Not used by the built-in JSONRPC.
  const INVALID_PARAMS = -32602

  ## An internal error occurred while processing the request. Not used by the built-in JSONRPC.
  const INTERNAL_ERROR = -32603
