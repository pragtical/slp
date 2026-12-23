-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl:Function(Args)`.
""".
-module(xmerl).

  -doc """
  Find the list of inherited callback modules for a given module.
  """.
  -spec callbacks(Module :: module()) -> [module()].

  -doc """
  Equivalent to export(Content, Callback, []).
  """.
  -spec export(Content :: term(), Callback :: term()) -> ExportedFormat :: term().

  -doc """
  Export XML content.
  Types: `Content :: [Element], Element :: element(), Callback :: callback(), RootAttributes :: [simple_attribute()]`.
  """.
  -spec export(Content, Callback, RootAttributes) -> ExportedFormat :: term().

  -doc """
  Export normal XML content directly, without further context.
  Types: `Content :: [element()], Callbacks :: [module()]`.
  """.
  -spec export_content(Content, Callbacks) -> _.

  -doc """
  Exports a normal XML element directly, without further context.
  Types: `Element :: element(), Callback :: callback()`.
  """.
  -spec export_element(Element, Callback) -> _.

  -doc """
  For on-the-fly exporting during parsing (SAX style) of the XML document.
  Types: `Element :: element(), Callback :: callback(), CallbackState :: term(), ExportedFormat :: term()`.
  """.
  -spec export_element(Element, Callback, CallbackState) -> ExportedFormat.

  -doc """
  Equivalent to export_simple(Content, Callback, []).
  Types: `Content :: [Element], Element :: simple_element(), Callback :: callback()`.
  """.
  -spec export_simple(Content, Callback) -> ExportedFormat :: term().

  -doc """
  Export "simple-form" XML content.
  Types: `Content :: [Element], Element :: simple_element(), Callback :: callback(), RootAttributes :: [simple_attribute()]`.
  """.
  -spec export_simple(Content, Callback, RootAttributes) -> ExportedFormat :: term().

  -doc """
  Exports simple XML content directly, without further context.
  Types: `Content :: [simple_element()], Callback :: callback()`.
  """.
  -spec export_simple_content(Content, Callback) -> _.

  -doc """
  Export a simple XML element directly, without further context.
  Types: `Element :: simple_element(), Callback :: callback()`.
  """.
  -spec export_simple_element(Element, Callback) -> _.
