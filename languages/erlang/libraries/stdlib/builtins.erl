-doc """
Read the length of the sequence.
""".
-spec length(List) -> non_neg_integer().

-doc """
Return the first item of a nonempty list. An empty list raises `badarg`.
""".
-spec hd(List) -> term().

-doc """
Return the tail of a nonempty list. The tail of a singleton proper list is `[]`.
""".
-spec tl(List) -> list().

-doc """
Return the caller's process identifier. Pass it to a worker so the worker can send a reply.
""".
-spec self() -> pid().

-doc """
Start a new process running a zero-argument function. The result is its pid, independent of the function's return value.
""".
-spec spawn(Fun) -> pid().

-doc """
Test whether a term is an atom. Both `true` and `false` are atoms. This test is allowed in guards.
""".
-spec is_atom(Term) -> boolean().

-doc """
Check for a list term in a guard before matching its head and tail. The empty list also passes.
""".
-spec is_list(Term) -> boolean().

-doc """
Read a tuple field by one-based index. The index must be positive and no larger than the tuple's size.
""".
-spec element(N, Tuple) -> term().
