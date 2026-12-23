"""
------------------------------------------------.
"""

class ContentManager:
  """
  Base class for content managers.  Provides the standard registry mechanisms to register converters between MIME content and other representations, as well as the `get_content` and `set_content` dispatch methods.
  """

  def get_content(self, msg: Message, *args: Any, **kw: Any) -> Any:
    """
    Look up a handler function based on the `mimetype` of *msg* (see next paragraph), call it, passing through all arguments, and return the result of the call.  The expectation is that the handler will extract the payload from *msg* and return an object that encodes information about the extracted data.
    """
    ...

  def set_content(self, msg: Message, obj: Any, *args: Any, **kw: Any) -> Any:
    """
    If the `maintype` is `multipart`, raise a `TypeError`; otherwise look up a handler function based on the type of *obj* (see next paragraph), call `email.message.EmailMessage.clear_content` on the *msg*, and call the handler function, passing through all arguments.  The expectation is that the handler will transform and store *obj* into *msg*, possibly making other changes to *msg* as well, such as adding various MIME headers to encode information needed to interpret the stored data.
    """
    ...

  def add_get_handler(self, key: str, handler: Callable[..., Any]) -> None:
    """
    Record the function *handler* as the handler for *key*.  For the possible values of *key*, see `get_content`.
    """
    ...

  def add_set_handler(self, typekey: type, handler: Callable[..., Any]) -> None:
    """
    Record *handler* as the function to call when an object of a type matching *typekey* is passed to `set_content`.  For the possible values of *typekey*, see `set_content`.
    """
    ...

raw_data_manager: ContentManager
"""
This content manager provides only a minimum interface beyond that provided by `email.message.Message` itself:  it deals only with text, raw bytes, and `email.message.Message` objects.
"""
