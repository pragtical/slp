-doc """
Erlang/OTP common_test module. Call its exports as `ct:Function(Args)`.
""".
-module(ct).

  -doc """
  Aborts the currently executing test case. The user must know with certainty which test case is currently executing. The function is therefore only safe to call from a function that has been called (or synchronously invoked) by the test case.
  Types: `Reason :: term(), ErrorReason :: no_testcase_running | parallel_group`.
  """.
  -spec abort_current_testcase(Reason) -> ok | {error, ErrorReason}.

  -doc """
  Loads configuration variables using the specified callback module and configuration string. The callback module is to be either loaded or present in the code path. Loaded configuration variables can later be removed using function ct:remove_config/2.
  Types: `Callback :: atom(), Config :: string(), Reason :: term()`.
  """.
  -spec add_config(Callback, Config) -> ok | {error, Reason}.

  -doc """
  Cancels any active timetrap and pauses the execution of the current test case until the user calls function continue/0. The user can then interact with the Erlang node running the tests, for example, for debugging purposes or for manually executing a part of the test case. If a parallel group is executing, ct:break/2 is to be called instead.
  Types: `Comment :: string(), Reason :: {multiple_cases_running, TestCases} | 'enable break with release_shell option', TestCases :: [atom()]`.
  """.
  -spec break(Comment) -> ok | {error, Reason}.

  -doc """
  Works the same way as ct:break/1, only argument TestCase makes it possible to pause a test case executing in a parallel group. Function ct:continue/1 is to be used to resume execution of TestCase.
  Types: `TestCase :: atom(), Comment :: string(), Reason :: 'test case not running' | 'enable break with release_shell option'`.
  """.
  -spec break(TestCase, Comment) -> ok | {error, Reason}.

  -doc """
  Equivalent to capture_get([default]).
  Types: `ListOfStrings :: [string()]`.
  """.
  -spec capture_get() -> ListOfStrings.

  -doc """
  Returns and purges the list of text strings buffered during the latest session of capturing printouts to stdout. Log categories that are to be ignored in ListOfStrings can be specified with ExclCategories. If ExclCategories = [], no filtering takes place.
  Types: `ExclCategories :: [atom()], ListOfStrings :: [string()]`.
  """.
  -spec capture_get(ExclCategories) -> ListOfStrings.

  -doc """
  Starts capturing all text strings printed to stdout during execution of the test case.
  """.
  -spec capture_start() -> ok.

  -doc """
  Stops capturing text strings (a session started with capture_start/0).
  """.
  -spec capture_stop() -> ok.

  -doc """
  Prints the specified Comment in the comment field in the table on the test suite result page.
  Types: `Comment :: term()`.
  """.
  -spec comment(Comment) -> ok.

  -doc """
  Prints the formatted string in the comment field in the table on the test suite result page.
  Types: `Format :: string(), Args :: list()`.
  """.
  -spec comment(Format, Args) -> ok.

  -doc """
  This function must be called to continue after a test case (not executing in a parallel group) has called function ct:break/1.
  """.
  -spec continue() -> ok.

  -doc """
  This function must be called to continue after a test case has called ct:break/2. If the paused test case, TestCase, executes in a parallel group, this function, rather than continue/0, must be used to let the test case proceed.
  Types: `TestCase :: atom()`.
  """.
  -spec continue(TestCase) -> ok.

  -doc """
  Decrypts EncryptFileName, previously generated with ct:encrypt_config_file/2,3. The original file contents is saved in the target file. The encryption key, a string, must be available in a text file named .ct_config.crypt, either in the current directory, or the home directory of the user (it is searched for in that order).
  Types: `EncryptFileName :: string(), TargetFileName :: string(), Reason :: term()`.
  """.
  -spec decrypt_config_file(EncryptFileName, TargetFileName) -> ok | {error, Reason}.

  -doc """
  Decrypts EncryptFileName, previously generated with ct:encrypt_config_file/2,3. The original file contents is saved in the target file. The key must have the same value as that used for encryption.
  Types: `EncryptFileName :: string(), TargetFileName :: string(), KeyOrFile :: {key, string()} | {file, string()}, Reason :: term()`.
  """.
  -spec decrypt_config_file(EncryptFileName, TargetFileName, KeyOrFile) -> ok | {error, Reason}.

  -doc """
  Encrypts the source configuration file with DES3 and saves the result in file EncryptFileName. The key, a string, must be available in a text file named .ct_config.crypt, either in the current directory, or the home directory of the user (it is searched for in that order).
  Types: `SrcFileName :: string(), EncryptFileName :: string(), Reason :: term()`.
  """.
  -spec encrypt_config_file(SrcFileName, EncryptFileName) -> ok | {error, Reason}.

  -doc """
  Encrypts the source configuration file with DES3 and saves the result in the target file EncryptFileName. The encryption key to use is either the value in {key,Key} or the value stored in the file specified by {file,File}.
  Types: `SrcFileName :: string(), EncryptFileName :: string(), KeyOrFile :: {key, string()} | {file, string()}, Reason :: term()`.
  """.
  -spec encrypt_config_file(SrcFileName, EncryptFileName, KeyOrFile) -> ok | {error, Reason}.

  -doc """
  Terminates a test case with the specified error Reason.
  Types: `Reason :: term()`.
  """.
  -spec fail(Reason) -> no_return().

  -doc """
  Terminates a test case with an error message specified by a format string and a list of values (used as arguments to io_lib:format/2).
  Types: `Format :: io:format(), Args :: [term()]`.
  """.
  -spec fail(Format, Args) -> no_return().

  -doc """
  Equivalent to get_config(Required, undefined, []).
  Types: `Required :: KeyOrName | {KeyOrName, SubKey} | {KeyOrName, SubKey, SubKey}, KeyOrName :: key_or_name(), SubKey :: atom(), Value :: term()`.
  """.
  -spec get_config(Required) -> Value.

  -doc """
  Equivalent to get_config(Required, Default, []).
  Types: `Required :: KeyOrName | {KeyOrName, SubKey} | {KeyOrName, SubKey, SubKey}, KeyOrName :: key_or_name(), SubKey :: atom(), Default :: term(), Value :: term()`.
  """.
  -spec get_config(Required, Default) -> Value.

  -doc """
  Reads configuration data values.
  Types: `Required :: KeyOrName | {KeyOrName, SubKey} | {KeyOrName, SubKey, SubKey}, KeyOrName :: key_or_name(), SubKey :: atom(), Default :: term(), Opts :: [Opt], Opt :: element | all, ValueOrElement :: term() | Default`.
  """.
  -spec get_config(Required, Default, Opts) -> ValueOrElement.

  -doc """
  Gets a reference to the Common Test event manager. The reference can be used to, for example, add a user-specific event handler while tests are running.
  Types: `EvMgrRef :: atom()`.
  """.
  -spec get_event_mgr_ref() -> EvMgrRef.

  -doc """
  Returns the command used to start this Erlang instance. If this information could not be found, the string "no_prog_name" is returned.
  """.
  -spec get_progname() -> string().

  -doc """
  Returns status of ongoing test. The returned list contains information about which test case is executing (a list of cases when a parallel test case group is executing), as well as counters for successful, failed, skipped, and total test cases so far.
  Types: `TestStatus :: [StatusElem], StatusElem :: {current, TestCaseInfo} | {successful, Successful} | {failed, Failed} | {skipped, Skipped} | {total, Total}, TestCaseInfo :: {Suite, TestCase} | [{Suite, TestCase}], Suite :: atom(), TestCase :: atom(), Successful :: integer(), Failed :: integer(), Skipped :: {UserSkipped, AutoSkipped}, UserSkipped :: integer(), AutoSkipped :: integer(), Total :: integer(), Reason :: term()`.
  """.
  -spec get_status() -> TestStatus | {error, Reason} | no_tests_running.

  -doc """
  Returns the name of the target that the specified connection belongs to.
  Types: `Handle :: handle(), TargetName :: target_name(), Reason :: term()`.
  """.
  -spec get_target_name(Handle) -> {ok, TargetName} | {error, Reason}.

  -doc """
  Gets a list of all test specification terms used to configure and run this test.
  Types: `TestSpecTerms :: [{Tag, Value}], Tag :: atom(), Value :: [term()]`.
  """.
  -spec get_testspec_terms() -> TestSpecTerms | undefined.

  -doc """
  Reads one or more terms from the test specification used to configure and run this test. Tag is any valid test specification tag, for example, label, config, or logdir. User-specific terms are also available to read if option allow_user_terms is set.
  Types: `Tags :: [Tag] | Tag, Tag :: atom(), TestSpecTerms :: [{Tag, Value}] | {Tag, Value}, Value :: [{Node, term()}] | [term()], Node :: atom()`.
  """.
  -spec get_testspec_terms(Tags) -> TestSpecTerms | undefined.

  -doc """
  Reads information about the timetrap set for the current test case. Scaling indicates if Common Test will attempt to compensate timetraps automatically for runtime delays introduced by, for example, tools like cover. ScaleVal is the value of the current scaling multiplier (always 1 if scaling is disabled). Note the Time is not the scaled result.
  Types: `Time :: timeout(), Scaling :: boolean(), ScaleVal :: integer()`.
  """.
  -spec get_timetrap_info() -> {Time, {Scaling, ScaleVal}}.

  -doc """
  This function returns the verbosity level for the specified logging category. See the User's Guide for details. Use the value default to read the general verbosity level.
  Types: `Category :: default | atom(), Level :: integer()`.
  """.
  -spec get_verbosity(Category) -> Level | undefined.

  -doc """
  Installs configuration files and event handlers.
  Types: `Opts :: [Opt], Opt :: {config, ConfigFiles} | {event_handler, Modules} | {decrypt, KeyOrFile}, ConfigFiles :: [ConfigFile], ConfigFile :: string(), Modules :: [atom()], KeyOrFile :: {key, Key} | {file, KeyFile}, Key :: string(), KeyFile :: string(), Reason :: term()`.
  """.
  -spec install(Opts) -> ok | {error, Reason}.

  -doc """
  Performs command listenv on the specified Telnet connection and returns the result as a list of key-value pairs.
  Types: `Telnet :: ct_telnet:connection(), Env :: {Key, Value}, Key :: string(), Value :: string(), Reason :: term()`.
  """.
  -spec listenv(Telnet) -> {ok, [Env]} | {error, Reason}.

  -doc """
  Equivalent to log(default, ?STD_IMPORTANCE, Format, [], []).
  Types: `Format :: string()`.
  """.
  -spec log(Format) -> ok.

  -doc """
  Equivalent to log(Category, Importance, Format, FormatArgs, []).
  Types: `X1 :: Category | Importance | Format, X2 :: Format | FormatArgs, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list()`.
  """.
  -spec log(X1, X2) -> ok.

  -doc """
  Equivalent to log(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs | Opts, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()} | no_css | esc_chars`.
  """.
  -spec log(X1, X2, X3) -> ok.

  -doc """
  Equivalent to log(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs, X4 :: FormatArgs | Opts, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()} | no_css | esc_chars`.
  """.
  -spec log(X1, X2, X3, X4) -> ok.

  -doc """
  Prints from a test case to the log file.
  Types: `Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()} | no_css | esc_chars`.
  """.
  -spec log(Category, Importance, Format, FormatArgs, Opts) -> ok.

  -doc """
  If the test is started with option create_priv_dir set to manual_per_tc, in order for the test case to use the private directory, it must first create it by calling this function.
  Types: `Reason :: term()`.
  """.
  -spec make_priv_dir() -> ok | {error, Reason}.

  -doc """
  Sends an asynchronous notification of type Name with Datato the Common Test event manager. This can later be caught by any installed event manager.
  Types: `Name :: atom(), Data :: term()`.
  """.
  -spec notify(Name, Data) -> ok.

  -doc """
  Equivalent to pal(default, ?STD_IMPORTANCE, Format, []).
  Types: `Format :: string()`.
  """.
  -spec pal(Format) -> ok.

  -doc """
  Equivalent to pal(Category, Importance, Format, FormatArgs, []).
  Types: `X1 :: Category | Importance | Format, X2 :: Format | FormatArgs, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list()`.
  """.
  -spec pal(X1, X2) -> ok.

  -doc """
  Equivalent to pal(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs | Opt, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opt :: {heading, string()} | no_css`.
  """.
  -spec pal(X1, X2, X3) -> ok.

  -doc """
  Equivalent to pal(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs, X4 :: FormatArgs | Opts, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()} | no_css`.
  """.
  -spec pal(X1, X2, X3, X4) -> ok.

  -doc """
  Prints and logs from a test case.
  Types: `Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()} | no_css`.
  """.
  -spec pal(Category, Importance, Format, FormatArgs, Opts) -> ok.

  -doc """
  Parses the printout from an SQL table and returns a list of tuples.
  Types: `Data :: [string()], Heading :: tuple(), Table :: [tuple()]`.
  """.
  -spec parse_table(Data) -> {Heading, Table}.

  -doc """
  Equivalent to print(default, ?STD_IMPORTANCE, Format, [], []).
  Types: `Format :: string()`.
  """.
  -spec print(Format) -> ok.

  -doc """
  Equivalent to print(Category, Importance, Format, FormatArgs, []).
  Types: `X1 :: Category | Importance | Format, X2 :: Format | FormatArgs, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list()`.
  """.
  -spec print(X1, X2) -> ok.

  -doc """
  Equivalent to print(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs | Opts, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()}`.
  """.
  -spec print(X1, X2, X3) -> ok.

  -doc """
  Equivalent to print(Category, Importance, Format, FormatArgs, Opts).
  Types: `X1 :: Category | Importance, X2 :: Importance | Format, X3 :: Format | FormatArgs, X4 :: FormatArgs | Opts, Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()}`.
  """.
  -spec print(X1, X2, X3, X4) -> ok.

  -doc """
  Prints from a test case to the console.
  Types: `Category :: atom() | integer() | string(), Importance :: integer(), Format :: string(), FormatArgs :: list(), Opts :: [Opt], Opt :: {heading, string()}`.
  """.
  -spec print(Category, Importance, Format, FormatArgs, Opts) -> ok.

  -doc """
  Reloads configuration file containing specified configuration key.
  Types: `Required :: KeyOrName | {KeyOrName, SubKey} | {KeyOrName, SubKey, SubKey}, KeyOrName :: key_or_name(), SubKey :: atom(), ValueOrElement :: term(), Reason :: term()`.
  """.
  -spec reload_config(Required) -> ValueOrElement | {error, Reason}.

  -doc """
  This function will return the identity of test- and group leader processes that are still running at the time of this call. TestProcs are processes in the system that have a Common Test IO process as group leader. SharedGL is the central Common Test IO process, responsible for printing to log files for configuration functions and sequentially executing test cases. OtherGLs are Common Test IO processes that print to log files for test cases in parallel test case groups.
  Types: `TestProcs :: [{pid(), GL}], GL :: pid(), SharedGL :: pid(), OtherGLs :: [pid()]`.
  """.
  -spec remaining_test_procs() -> {TestProcs, SharedGL, OtherGLs}.

  -doc """
  Removes configuration variables (together with their aliases) that were loaded with specified callback module and configuration string.
  Types: `Callback :: atom(), Config :: string()`.
  """.
  -spec remove_config(Callback, Config) -> ok.

  -doc """
  Checks if the required configuration is available. Arbitrarily deep tuples can be specified as Required. Only the last element of the tuple can be a list of SubKeys.
  Types: `Required :: Key | {Key, SubKeys} | {Key, SubKey, SubKeys}, Key :: atom(), SubKeys :: SubKey | [SubKey], SubKey :: atom(), Reason :: term()`.
  """.
  -spec require(Required) -> ok | {error, Reason}.

  -doc """
  Checks if the required configuration is available and gives it a name. The semantics for Required is the same as in ct:require/1 except that a list of SubKeys cannot be specified.
  Types: `Name :: atom(), Required :: Key | {Key, SubKey} | {Key, SubKey, SubKey}, SubKey :: Key, Key :: atom(), Reason :: term()`.
  """.
  -spec require(Name, Required) -> ok | {error, Reason}.

  -doc """
  Runs all test cases in all suites in the specified directories.
  Types: `TestDirs :: TestDir | [TestDir], TestDir :: string(), Result :: [TestResult] | {error, Reason}, TestResult :: term(), Reason :: term()`.
  """.
  -spec run(TestDirs) -> Result.

  -doc """
  Runs all test cases in the specified suite.
  Types: `TestDir :: string(), Suite :: atom(), Result :: [TestResult] | {error, Reason}, TestResult :: term(), Reason :: term()`.
  """.
  -spec run(TestDir, Suite) -> Result.

  -doc """
  Runs the specified test cases.
  Types: `TestDir :: string(), Suite :: atom(), Cases :: atom() | [atom()], Result :: [TestResult] | {error, Reason}, TestResult :: term(), Reason :: term()`.
  """.
  -spec run(TestDir, Suite, Cases) -> Result.

  -doc """
  Runs tests as specified by the combination of options in Opts. The options are the same as those used with program ct_run, see Run Tests from Command Line in the ct_run manual page.
  Types: `Opts :: [OptTuples], OptTuples :: {dir, TestDirs} | {suite, Suites} | {group, Groups} | {testcase, Cases} | {spec, TestSpecs} | {join_specs, boolean()} | {label, Label} | {config, CfgFiles} | {userconfig, UserConfig} | {allow_user_terms, boolean()} | {logdir, LogDir} | {silent_connections, Conns} | {stylesheet, CSSFile} | {cover, CoverSpecFile} | {cover_stop, boolean()} | {step, StepOpts} | {event_handler, EventHandlers} | {include, InclDirs} | {auto_compile, boolean()} | {abort_if_missing_suites, boolean()} | {create_priv_dir, CreatePrivDir} | {multiply_timetraps, M} | {scale_timetraps, boolean()} | {repeat, N} | {duration, DurTime} | {until, StopTime} | {force_stop, ForceStop} | {decrypt, DecryptKeyOrFile} | {refresh_logs, LogDir} | {logopts, LogOpts} | {verbosity, VLevels} | {basic_html, boolean()} | {esc_chars, boolean()} | {keep_logs, KeepSpec} | {ct_hooks, CTHs} | {ct_hooks_order, CTHsOrder} | {enable_builtin_hooks, boolean()} | {release_shell, boolean()}, TestDirs :: [string()] | string(), Suites :: [string()] | [atom()] | string() | atom(), Cases :: [atom()] | atom(), Groups :: GroupNameOrPath | [GroupNameOrPath], GroupNameOrPath :: [atom()] | atom() | all, TestSpecs :: [string()] | string(), Label :: string() | atom(), CfgFiles :: [string()] | string(), UserConfig :: [{CallbackMod, CfgStrings}] | {CallbackMod, CfgStrings}, CallbackMod :: atom(), CfgStrings :: [string()] | string(), LogDir :: string(), Conns :: all | [atom()], CSSFile :: string(), CoverSpecFile :: string(), StepOpts :: [StepOpt], StepOpt :: config | keep_inactive, EventHandlers :: EH | [EH], EH :: atom() | {atom(), InitArgs} | {[atom()], InitArgs}, InitArgs :: [term()], InclDirs :: [string()] | string(), CreatePrivDir :: auto_per_run | auto_per_tc | manual_per_tc, M :: integer(), N :: integer(), DurTime :: HHMMSS, HHMMSS :: string(), StopTime :: YYMoMoDDHHMMSS | HHMMSS, YYMoMoDDHHMMSS :: string(), ForceStop :: skip_rest | boolean(), DecryptKeyOrFile :: {key, DecryptKey} | {file, DecryptFile}, DecryptKey :: string(), DecryptFile :: string(), LogOpts :: [LogOpt], LogOpt :: no_nl | no_src, VLevels :: VLevel | [{Category, VLevel}], VLevel :: integer(), Category :: atom(), KeepSpec :: all | pos_integer(), CTHs :: [CTHModule | {CTHModule, CTHInitArgs}], CTHsOrder :: atom(), CTHModule :: atom(), CTHInitArgs :: term(), Result :: {Ok, Failed, {UserSkipped, AutoSkipped}} | TestRunnerPid | {error, Reason}, Ok :: integer(), Failed :: integer(), UserSkipped :: integer(), AutoSkipped :: integer(), TestRunnerPid :: pid(), Reason :: term()`.
  """.
  -spec run_test(Opts) -> Result.

  -doc """
  Runs a test specified by TestSpec. The same terms are used as in test specification files.
  Types: `TestSpec :: [term()], Result :: {Ok, Failed, {UserSkipped, AutoSkipped}} | {error, Reason}, Ok :: integer(), Failed :: integer(), UserSkipped :: integer(), AutoSkipped :: integer(), Reason :: term()`.
  """.
  -spec run_testspec(TestSpec) -> Result.

  -doc """
  Use this function to set, or modify, the verbosity level for a logging category. See the User's Guide for details. Use the value default to set the general verbosity level.
  Types: `Category :: default | atom(), Level :: integer()`.
  """.
  -spec set_verbosity(Category, Level) -> ok.

  -doc """
  This function, similar to timer:sleep/1 in STDLIB, suspends the test case for a specified time. However, this function also multiplies Time with the multiply_timetraps value (if set) and under certain circumstances also scales up the time automatically if scale_timetraps is set to true (default is false).
  Types: `Time :: {hours, Hours} | {minutes, Mins} | {seconds, Secs} | Millisecs, Hours :: integer(), Mins :: integer(), Secs :: integer(), Millisecs :: timeout() | float()`.
  """.
  -spec sleep(Time) -> ok.

  -doc """
  Starts Common Test in interactive mode.
  """.
  -spec start_interactive() -> ok.

  -doc """
  Steps through a test case with the debugger.
  Types: `TestDir :: string(), Suite :: atom(), Case :: atom(), Result :: term()`.
  """.
  -spec step(TestDir, Suite, Case) -> Result.

  -doc """
  Steps through a test case with the debugger. If option config has been specified, breakpoints are also set on the configuration functions in Suite.
  Types: `TestDir :: string(), Suite :: atom(), Case :: atom(), Opts :: [Opt], Opt :: config | keep_inactive, Result :: term()`.
  """.
  -spec step(TestDir, Suite, Case, Opts) -> Result.

  -doc """
  Exits the interactive mode.
  """.
  -spec stop_interactive() -> ok.

  -doc """
  Sends a synchronous notification of type Name with Data to the Common Test event manager. This can later be caught by any installed event manager.
  Types: `Name :: atom(), Data :: term()`.
  """.
  -spec sync_notify(Name, Data) -> ok.

  -doc """
  Returns all test cases in the specified suite.
  Types: `TestDir :: string(), Suite :: atom(), Testcases :: list(), Reason :: term()`.
  """.
  -spec testcases(TestDir, Suite) -> Testcases | {error, Reason}.

  -doc """
  Sets a new timetrap for the running test case.
  Types: `Time :: {hours, Hours} | {minutes, Mins} | {seconds, Secs} | timeout() | Func, Hours :: integer(), Mins :: integer(), Secs :: integer(), Func :: {M, F, A} | function(), M :: atom(), F :: atom(), A :: list()`.
  """.
  -spec timetrap(Time) -> infinity | pid().

  -doc """
  Returns any data specified with tag userdata in the list of tuples returned from suite/0.
  Types: `TestDir :: string(), Suite :: atom(), SuiteUserData :: [term()], Reason :: term()`.
  """.
  -spec userdata(TestDir, Suite) -> SuiteUserData | {error, Reason}.

  -doc """
  Returns any data specified with tag userdata in the list of tuples returned from Suite:group(GroupName) or Suite:Case().
  Types: `TestDir :: string(), Suite :: atom(), GroupOrCase :: {group, GroupName} | atom(), GroupName :: atom(), TCUserData :: [term()], Reason :: term()`.
  """.
  -spec userdata(TestDir, Suite, Case :: GroupOrCase) -> TCUserData | {error, Reason}.
