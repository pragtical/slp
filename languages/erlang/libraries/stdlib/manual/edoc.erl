-doc """
Erlang/OTP edoc module. Call its exports as `edoc:Function(Args)`.
""".
-module(edoc).

  -doc """
  Equivalent to application(Application, []).
  """.
  -spec application(atom()) -> ok.

  -doc """
  Run EDoc on an application in its default app-directory. See application/3 for details.
  Types: `App :: atom(), Options :: proplist()`.
  """.
  -spec application(App, Options) -> ok.

  -doc """
  Run EDoc on an application located in the specified directory. Tries to automatically set up good defaults. Unless the user specifies otherwise:
  Types: `App :: atom(), Dir :: filename(), Options :: proplist()`.
  """.
  -spec application(App, Dir, Options) -> ok.

  -doc """
  Equivalent to file(Name, []).
  """.
  -spec file(filename()) -> ok.

  -doc """
  Reads a source code file and outputs formatted documentation to a corresponding file.
  Types: `Name :: filename(), Options :: proplist()`.
  """.
  -spec file(Name, Options) -> ok.

  -doc """
  Equivalent to run(Files, Options).
  """.
  -spec files([filename()]) -> ok.

  -doc """
  Equivalent to run(Files, Options).
  Types: `Files :: [filename()], Options :: proplist()`.
  """.
  -spec files(Files, Options) -> ok.

  -doc """
  Equivalent to get_doc(File, []).
  """.
  -spec get_doc(filename()) -> {module(), edoc_module()}.

  -doc """
  Reads a source code file and extracts EDoc documentation data. Note that without an environment parameter (see get_doc/3), hypertext links may not be correct.
  Types: `File :: filename(), Options :: proplist(), R :: {module(), edoc_module()} | {module(), edoc_module(), [entry()]}`.
  """.
  -spec get_doc(File, Options) -> R.

  -doc """
  Like get_doc/2, but for a given environment parameter. Env is an environment created by edoc_lib:get_doc_env/3.
  Types: `File :: filename(), Env :: env(), Options :: proplist(), R :: {module(), edoc_module()} | {module(), edoc_module(), [entry()]}`.
  """.
  -spec get_doc(File, Env, Options) -> R.

  -doc """
  Equivalent to layout(Doc, []).
  """.
  -spec layout(edoc_module()) -> string().

  -doc """
  Transforms EDoc module documentation data to text. The default layout creates an HTML document.
  Types: `Doc :: edoc_module(), Opts :: proplist()`.
  """.
  -spec layout(Doc, Opts) -> term().

  -doc """
  Equivalent to read(File, []).
  """.
  -spec read(filename()) -> string().

  -doc """
  Reads and processes a source file and returns the resulting EDoc-text as a string. See get_doc/2 and layout/2 for options.
  Types: `File :: filename(), Opts :: proplist()`.
  """.
  -spec read(File, Opts) -> string().

  -doc """
  Equivalent to read_comments(File, []).
  """.
  -spec read_comments(filename()) -> [comment()].

  -doc """
  Extracts comments from an Erlang source code file. See the module erl_comment_scan for details on the representation of comments. Currently, no options are available.
  Types: `File :: filename(), Opts :: proplist()`.
  """.
  -spec read_comments(File, Opts) -> [comment()].

  -doc """
  Equivalent to read_source(File, []).
  """.
  -spec read_source(filename()) -> [syntaxTree()].

  -doc """
  Reads an Erlang source file and returns the list of "source code form" syntax trees.
  Types: `File :: filename(), Opts :: proplist()`.
  """.
  -spec read_source(File, Opts) -> [syntaxTree()].

  -doc """
  Runs EDoc on a given set of source files. Note that the doclet plugin module has its own particular options; see the doclet option below.
  Types: `Files :: [filename()], Opts :: proplist()`.
  """.
  -spec run(Files, Opts) -> ok.
