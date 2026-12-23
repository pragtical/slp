-doc """
Erlang/OTP edoc module. Call its exports as `edoc_extract:Function(Args)`.
""".
-module(edoc_extract).

  -doc """
  Reads a text file and returns the list of tags in the file. Any lines of text before the first tag are ignored. Env is an environment created by edoc_lib:get_doc_env/3. Upon error, Reason is an atom returned from the call to file:read_file/1 or the atom 'invalid_unicode'.
  Types: `File :: filename(), Context :: context(), Env :: edoc:env(), Opts :: proplist(), Tags :: [term()], Reason :: term()`.
  """.
  -spec file(File, Context, Env, Opts) -> {ok, Tags} | {error, Reason}.

  -doc """
  Similar to header/5, but reads the syntax tree and the comments from the specified file.
  Types: `File :: filename(), Env :: edoc:env(), Opts :: proplist()`.
  """.
  -spec header(File, Env, Opts) -> edoc:entry_data().

  -doc """
  Extracts EDoc documentation from commented header file syntax trees. Similar to source/5, but ignores any documentation that occurs before a module declaration or a function definition. (Warning messages are printed if content may be ignored.) Env is assumed to already be set up with a suitable module context.
  Types: `Forms :: erl_syntax:forms(), File :: filename(), Env :: edoc:env(), Opts :: proplist()`.
  """.
  -spec header(Forms, File, Env, Opts) -> edoc:entry_data().

  -doc """
  Similar to header/4, but first inserts the given comments in the syntax trees. The syntax trees must contain valid position information. (Cf. edoc:read_comments/2.)
  Types: `Forms :: erl_syntax:forms(), Comments :: [edoc:comment()], File :: filename(), Env :: edoc:env(), Opts :: proplist()`.
  """.
  -spec header(Forms, Comments, File, Env, Opts) -> edoc:entry_data().

  -doc """
  Like source/5, but reads the syntax tree and the comments from the specified file.
  Types: `File :: filename(), Env :: edoc:env(), Opts :: proplist(), R :: {module(), edoc:edoc_module()} | {module(), edoc:edoc_module(), [edoc:entry()]}`.
  """.
  -spec source(File, Env, Opts) -> R.

  -doc """
  Extracts EDoc documentation from commented source code syntax trees. The given Forms must be a single syntax tree of type form_list, or a list of syntax trees representing "program forms" (cf. edoc:read_source/2. Env is an environment created by edoc_lib:get_doc_env/3. The File argument is used for error reporting and output file name generation only.
  Types: `Forms :: erl_syntax:forms(), File :: filename(), Env :: edoc:env(), Opts :: proplist(), R :: {module(), edoc:edoc_module()} | {module(), edoc:edoc_module(), [edoc:entry()]}`.
  """.
  -spec source(Forms, File, Env, Opts) -> R.

  -doc """
  Like source/4, but first inserts the given comments in the syntax trees. The syntax trees must contain valid position information. (Cf. edoc:read_comments/2.)
  Types: `Forms :: erl_syntax:forms(), Comments :: [edoc:comment()], File :: filename(), Env :: edoc:env(), Opts :: proplist(), R :: {module(), edoc:edoc_module()} | {module(), edoc:edoc_module(), [edoc:entry()]}`.
  """.
  -spec source(Forms, Comments, File, Env, Opts) -> R.

  -doc """
  Returns the list of tags in the text. Any lines of text before the first tag are ignored. Env is an environment created by edoc_lib:get_doc_env/3.
  Types: `Text :: string(), Context :: context(), Env :: edoc:env(), Opts :: proplist(), Tags :: [term()]`.
  """.
  -spec text(Text, Context, Env, Opts) -> Tags.
