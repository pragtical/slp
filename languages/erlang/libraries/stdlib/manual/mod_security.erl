-doc """
Erlang/OTP inets module. Call its exports as `mod_security:Function(Args)`.
""".
-module(mod_security).

  -doc """
  Equivalent to block_user/5.
  Types: `User :: string(), Port :: inet:port_number(), Dir :: string(), Seconds :: non_neg_integer() | infinity, Reason :: no_such_directory`.
  """.
  -spec block_user(User, Port, Dir, Seconds) -> true | {error, Reason}.

  -doc """
  block_user/4 and block_user/5 each blocks the user User from directory Dir for a specified amount of time.
  Types: `User :: string(), Port :: inet:port_number(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Dir :: string(), Seconds :: non_neg_integer() | infinity, Reason :: no_such_directory`.
  """.
  -spec block_user(User, Address, Port, Dir, Seconds) -> true | {error, Reason}.

  -doc """
  Equivalent to list_auth_users/3.
  Types: `Port :: inet:port_number(), Users :: [string()]`.
  """.
  -spec list_auth_users(Port) -> Users | [].

  -doc """
  Equivalent to list_auth_users/3.
  Types: `Port :: inet:port_number(), Directory :: string(), Users :: [string()]; (Address, Port) -> Users | [] when Port :: inet:port_number(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Users :: [string()]`.
  """.
  -spec list_auth_users(Port, Directory) -> Users | [].

  -doc """
  list_auth_users/1, list_auth_users/2, and list_auth_users/3 each returns a list of users that are currently authenticated. Authentications are stored for SecurityAuthTimeout seconds, and then discarded.
  Types: `Port :: inet:port_number(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Dir :: string(), Users :: [string()]`.
  """.
  -spec list_auth_users(Address, Port, Dir) -> Users | [].

  -doc """
  Equivalent to list_blocked_users/3.
  Types: `Port :: integer(), Users :: [{blocked_user, term(), term(), term(), term()}]`.
  """.
  -spec list_blocked_users(Port) -> Users | [].

  -doc """
  Equivalent to list_blocked_users/3.
  Types: `Port :: integer(), Directory :: string(), Users :: [{blocked_user, term(), term(), term(), term()}]; (Address, Port) -> Users | [] when Port :: integer(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Users :: [{blocked_user, term(), term(), term(), term()}]`.
  """.
  -spec list_blocked_users(Port, Directory) -> Users | [].

  -doc """
  list_blocked_users/1, list_blocked_users/2, and list_blocked_users/3 each returns a list of users that are currently blocked from access.
  Types: `Port :: integer(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Dir :: string(), Users :: [{blocked_user, term(), term(), term(), term()}]`.
  """.
  -spec list_blocked_users(Address, Port, Dir) -> Users | [].

  -doc """
  Equivalent to unblock_user/4.
  Types: `User :: string(), Port :: integer(), Reason :: term()`.
  """.
  -spec unblock_user(User, Port) -> true | {error, Reason}.

  -doc """
  Equivalent to unblock_user/4.
  Types: `User :: string(), Port :: integer(), Directory :: string(), Reason :: term(); (User, Address, Port) -> true | {error, Reason} when User :: string(), Port :: integer(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Reason :: term()`.
  """.
  -spec unblock_user(User, Port, Directory) -> true | {error, Reason}.

  -doc """
  unblock_user/2, unblock_user/3, and unblock_user/4 each removes the user User from the list of blocked users for Port (and Dir).
  Types: `User :: string(), Port :: integer(), Address :: inet:ip4_address() | inet:ip6_address() | string() | undefined, Dir :: string(), Reason :: term()`.
  """.
  -spec unblock_user(User, Address, Port, Dir) -> true | {error, Reason}.
