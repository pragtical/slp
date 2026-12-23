-doc """
Erlang/OTP megaco module. Call its exports as `megaco_codec_mstone1:Function(Args)`.
""".
-module(megaco_codec_mstone1).

  -doc """
  Equivalent to start/2.
  """.
  -spec start() -> term().

  -doc """
  This function is intended to be called from the mstone1 script, which uses the '-s' arguments to run the function (argument order; message package, run time (in minutes in the example) and factor):
  """.
  -spec start([MessagePackage, RunTime, Factor]) -> term().

  -doc """
  This function starts the mstone1 performance test with all codec configs. Factor (defaults to 1) processes are started for every supported codec config.
  Types: `RunTime :: pos_integer(), Factor :: default | pos_integer(); (MessagePackage, Factor) -> ok when MessagePackage :: atom(), Factor :: pos_integer()`.
  """.
  -spec start(RunTime, Factor) -> ok.

  -doc """
  Equivalent to start_flex/2.
  """.
  -spec start_flex() -> term().

  -doc """
  This function is intended to be called from the mstone1 script, which uses the '-s' arguments to run the function (argument order; message package, run time (in minutes in the example) and factor):
  """.
  -spec start_flex([MessagePackage, RunTime, Factor]) -> term().

  -doc """
  This function starts the mstone1 performance test with only the flex codec configs (i.e. pretty and compact with flex). The same number of processes are started as when running the standard test (using the start/0,1 function). Each process encodes and decodes their messages. The number of messages processed in total (for all processes) is the mstone value.
  Types: `MessagePackage :: atom(), Factor :: pos_integer()`.
  """.
  -spec start_flex(MessagePackage, Factor) -> ok.

  -doc """
  Equivalent to start_no_drv/2.
  """.
  -spec start_no_drv() -> term().

  -doc """
  This function is intended to be called from the mstone1 script, which uses the '-s' arguments to run the function (argument order; message package, run time (in minutes in the example) and factor):
  """.
  -spec start_no_drv([MessagePackage, RunTime, Factor]) -> term().

  -doc """
  This function starts the mstone1 performance test with codec configs not using any drivers (i.e. pretty and compact without flex, ber and per without driver and erlang without compressed). The same number of processes are started as when running the standard test (using the start/0,1 function). Each process encodes and decodes their messages. The number of messages processed in total (for all processes) is the mstone value.
  Types: `MessagePackage :: atom(), Factor :: pos_integer()`.
  """.
  -spec start_no_drv(MessagePackage, Factor) -> ok.

  -doc """
  Equivalent to start_only_drv/2.
  """.
  -spec start_only_drv() -> term().

  -doc """
  start_no_drv([MessagePackage, RunTime, Factor])
  """.
  -spec start_only_drv(Arg1) -> term().

  -doc """
  This function starts the mstone1 performance test with only the driver using codec configs (i.e. pretty and compact with flex, and ber and per with driver and erlang with compressed). The same number of processes are started as when running the standard test (using the start/0,1 function). Each process encodes and decodes their messages. The number of messages processed in total (for all processes) is the mstone value.
  Types: `MessagePackage :: atom(), Factor :: pos_integer()`.
  """.
  -spec start_only_drv(MessagePackage, Factor) -> ok.
