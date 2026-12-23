-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_sax_parser:Function(Args)`.
""".
-module(xmerl_sax_parser).

  -doc """
  Parse a file containing an XML document.
  Types: `Name :: file:filename(), Options :: options(), EventState :: event_state(), Rest :: unicode_binary() | latin1_binary(), ErrorOrUserReturn :: {Tag, Location, Reason, EndTags, EventState} | {error, {Name, Reason}}, Tag :: fatal_error | atom(), Location :: event_location(), Reason :: term(), EndTags :: term()`.
  """.
  -spec file(Name, Options) -> {ok, EventState, Rest} | ErrorOrUserReturn.

  -doc """
  Parse a stream containing an XML document.
  Types: `Xml :: unicode_binary() | latin1_binary() | [unicode_char], Options :: options(), EventState :: event_state(), Rest :: unicode_binary() | latin1_binary(), ErrorOrUserReturn :: {Tag, Location, Reason, EndTags, EventState}, Tag :: fatal_error | atom(), Location :: event_location(), Reason :: term(), EndTags :: term()`.
  """.
  -spec stream(Xml, Options) -> {ok, EventState, Rest} | ErrorOrUserReturn.
