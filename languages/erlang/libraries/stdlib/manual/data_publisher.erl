-doc """
Erlang/OTP kernel module. Call its exports as `data_publisher:Function(Args)`.
""".
-module(data_publisher).

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec handle_call({update, update()}, gen_server:from(), state()) -> {reply, ok, state()}; ({subscribe, subscription()}, gen_server:from(), state()) -> {reply, {reference(), subscribe_result()}, state()}; ({unsubscribe, reference()}, gen_server:from(), state()) -> {reply, ok, state()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  Types: `Message :: {local_data, pid(), version(), local_data()} | dynamic()`.
  """.
  -spec handle_cast(Message, state()) -> {noreply, state()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  Types: `Message :: {discover, pid(), version()} | {local_data, pid(), version(), local_data()} | {update, pid(), update()} | {nodeup, node()} | {nodedown, node()} | {{'DOWN', subscribe}, reference(), process, pid(), dynamic()} | {{'DOWN', peer}, reference(), process, pid(), dynamic()} | dynamic()`.
  """.
  -spec handle_info(Message, state()) -> {noreply, state()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec init({scope(), module(), options()}) -> {ok, state()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec start(scope(), module()) -> {ok, pid()} | {error, term()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec start(scope(), module(), options()) -> {ok, pid()} | {error, term()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec start_link(scope(), module()) -> {ok, pid()} | {error, term()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec start_link(scope(), module(), options()) -> {ok, pid()} | {error, term()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec subscribe(scope(), subscription()) -> {reference(), subscribe_result()}.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec terminate(dynamic(), state()) -> term().

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec unsubscribe(scope(), reference()) -> ok.

  -doc """
  &copy; 2010&ndash;2026 Ericsson ABLicensed under the Apache License, Version 2.0.
  """.
  -spec update(scope(), update()) -> ok.
