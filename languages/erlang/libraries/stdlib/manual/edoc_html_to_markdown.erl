-doc """
Erlang/OTP edoc module. Call its exports as `edoc_html_to_markdown:Function(Args)`.
""".
-module(edoc_html_to_markdown).

  -doc """
  Convert application/html+erlang (shell_docs:chunk_element()) to Markdown suitable for usage with ExDoc.
  """.
  -spec convert_html(Application :: atom(), Module :: module(), Html :: shell_docs:chunk_elements()) -> unicode:chardata().
