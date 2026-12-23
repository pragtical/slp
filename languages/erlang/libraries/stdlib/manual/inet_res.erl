-doc """
Erlang/OTP kernel module. Call its exports as `inet_res:Function(Args)`.
""".
-module(inet_res).

  -doc """
  Equivalent to getbyname(Name, Type, [], infinity).
  Types: `Name :: dns_name(), Type :: dns_rr_type(), Hostent :: inet:hostent() | hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec getbyname(Name, Type) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Equivalent to getbyname(Name, Type, [], Timeout).
  Types: `Name :: dns_name(), Type :: dns_rr_type(), Timeout :: timeout(), Hostent :: inet:hostent() | hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec getbyname(Name, Type, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Resolve a DNS query.
  Types: `Name :: dns_name(), Type :: dns_rr_type(), Opts :: [Opt], Opt :: res_option() | verbose | atom(), Timeout :: timeout(), Hostent :: inet:hostent() | hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec getbyname(Name, Type, Opts, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Equivalent to gethostbyaddr(Address, infinity).
  Types: `Address :: inet:ip_address(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyaddr(Address) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Backend function used by inet:gethostbyaddr/1.
  Types: `Address :: inet:ip_address(), Timeout :: timeout(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyaddr(Address, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Backend function used by inet:gethostbyaddr/1.
  Types: `Address :: inet:ip_address(), Opts :: [Opt], Opt :: res_option() | verbose | atom(), Timeout :: timeout(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyaddr(Address, Opts, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Backend functions used by inet:gethostbyname/1,2.
  Types: `Name :: dns_name(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyname(Name) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Equivalent to gethostbyname(Name, Family, infinity).
  Types: `Name :: dns_name(), Family :: inet:address_family(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyname(Name, Family) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Equivalent to gethostbyname(Name, Family, [], Timeout).
  Types: `Name :: dns_name(), Family :: inet:address_family(), Timeout :: timeout(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyname(Name, Family, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Backend functions used by inet:gethostbyname/1,2.
  Types: `Name :: dns_name(), Family :: inet:address_family(), Opts :: [Opt], Opt :: res_option() | verbose | atom(), Timeout :: timeout(), Hostent :: inet:hostent(), Reason :: inet:posix() | res_error()`.
  """.
  -spec gethostbyname(Name, Family, Opts, Timeout) -> {ok, Hostent} | {error, Reason}.

  -doc """
  Equivalent to lookup(Name, Class, Type, [], infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type()`.
  """.
  -spec lookup(Name, Class, Type) -> [dns_data()].

  -doc """
  Equivalent to lookup(Name, Class, Type, Opts, infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Opts :: [res_option() | verbose]`.
  """.
  -spec lookup(Name, Class, Type, Opts) -> [dns_data()].

  -doc """
  Look up DNS data.
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Opts :: [res_option() | verbose], Timeout :: timeout()`.
  """.
  -spec lookup(Name, Class, Type, Opts, Timeout) -> [dns_data()].

  -doc """
  Equivalent to nnslookup(Name, Class, Type, NSs, infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Nameservers :: [nameserver()], Reason :: inet:posix()`.
  """.
  -spec nnslookup(Name, Class, Type, Nameservers) -> {ok, dns_msg()} | {error, Reason}.

  -doc """
  Resolve a DNS query.
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Timeout :: timeout(), Nameservers :: [nameserver()], Reason :: inet:posix()`.
  """.
  -spec nnslookup(Name, Class, Type, Nameservers, Timeout) -> {ok, dns_msg()} | {error, Reason}.

  -doc """
  Equivalent to nslookup(Name, Class, Type, infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Reason :: inet:posix() | res_error()`.
  """.
  -spec nslookup(Name, Class, Type) -> {ok, dns_msg()} | {error, Reason}.

  -doc """
  Resolve a DNS query.
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Timeout :: timeout(), Reason :: inet:posix() | res_error(); (Name, Class, Type, Nameservers) -> {ok, dns_msg()} | {error, Reason} when Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Nameservers :: [nameserver()], Reason :: inet:posix() | res_error()`.
  """.
  -spec nslookup(Name, Class, Type, Timeout) -> {ok, dns_msg()} | {error, Reason}.

  -doc """
  Equivalent to resolve(Name, Class, Type, [], infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Error :: {error, Reason} | {error, {Reason, dns_msg()}}, Reason :: inet:posix() | res_error()`.
  """.
  -spec resolve(Name, Class, Type) -> {ok, dns_msg()} | Error.

  -doc """
  Equivalent to resolve(Name, Class, Type, Opts, infinity).
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Opts :: [Opt], Opt :: res_option() | verbose | atom(), Error :: {error, Reason} | {error, {Reason, dns_msg()}}, Reason :: inet:posix() | res_error()`.
  """.
  -spec resolve(Name, Class, Type, Opts) -> {ok, dns_msg()} | Error.

  -doc """
  Resolve a DNS query.
  Types: `Name :: dns_name() | inet:ip_address(), Class :: dns_class(), Type :: dns_rr_type(), Opts :: [Opt], Opt :: res_option() | verbose | atom(), Timeout :: timeout(), Error :: {error, Reason} | {error, {Reason, dns_msg()}}, Reason :: inet:posix() | res_error()`.
  """.
  -spec resolve(Name, Class, Type, Opts, Timeout) -> {ok, dns_msg()} | Error.
