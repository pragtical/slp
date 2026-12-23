-doc """
Erlang/OTP stdlib module. Call its exports as `digraph:Function(Args)`.
""".
-module(digraph).

  -doc """
  Equivalent to add_edge(G, V1, V2, []).
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex()`.
  """.
  -spec add_edge(G, V1, V2) -> edge() | {error, add_edge_err_rsn()}.

  -doc """
  Equivalent to add_edge(G, E, V1, V2, Label), where E is a created edge.
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex(), Label :: label()`.
  """.
  -spec add_edge(G, V1, V2, Label) -> edge() | {error, add_edge_err_rsn()}.

  -doc """
  Creates (or modifies) an edge with the identifier E of digraph G, using Label as the (new) label of the edge. The edge is emanating from V1 and incident on V2. Returns E.
  Types: `G :: graph(), E :: edge(), V1 :: vertex(), V2 :: vertex(), Label :: label()`.
  """.
  -spec add_edge(G, E, V1, V2, Label) -> edge() | {error, add_edge_err_rsn()}.

  -doc """
  Creates a vertex using the empty list as label, and returns the created vertex.
  Types: `G :: graph()`.
  """.
  -spec add_vertex(G) -> vertex().

  -doc """
  Equivalent to add_vertex(G, V, []).
  Types: `G :: graph(), V :: vertex()`.
  """.
  -spec add_vertex(G, V) -> vertex().

  -doc """
  Creates (or modifies) vertex V of digraph G, using Label as the (new) label of the vertex. Returns the new vertex V.
  Types: `G :: graph(), V :: vertex(), Label :: label()`.
  """.
  -spec add_vertex(G, V, Label) -> vertex().

  -doc """
  Deletes edge E from digraph G.
  Types: `G :: graph(), E :: edge()`.
  """.
  -spec del_edge(G, E) -> true.

  -doc """
  Deletes the edges in list Edges from digraph G.
  Types: `G :: graph(), Edges :: [edge()]`.
  """.
  -spec del_edges(G, Edges) -> true.

  -doc """
  Deletes edges from digraph G until there are no paths from vertex V1 to vertex V2.
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex()`.
  """.
  -spec del_path(G, V1, V2) -> true.

  -doc """
  Deletes vertex V from digraph G. Any edges emanating from V or incident on V are also deleted.
  Types: `G :: graph(), V :: vertex()`.
  """.
  -spec del_vertex(G, V) -> true.

  -doc """
  Deletes the vertices in list Vertices from digraph G.
  Types: `G :: graph(), Vertices :: [vertex()]`.
  """.
  -spec del_vertices(G, Vertices) -> true.

  -doc """
  Deletes digraph G. This call is important as digraphs are implemented with ETS. There is no garbage collection of ETS tables. However, the digraph is deleted if the process that created the digraph terminates.
  Types: `G :: graph()`.
  """.
  -spec delete(G) -> true.

  -doc """
  Returns {E, V1, V2, Label}, where Label is the label of edge E emanating from V1 and incident on V2 of digraph G. If no edge E of digraph G exists, false is returned.
  Types: `G :: graph(), E :: edge(), V1 :: vertex(), V2 :: vertex(), Label :: label()`.
  """.
  -spec edge(G, E) -> {E, V1, V2, Label} | false.

  -doc """
  Returns a list of all edges of digraph G, in some unspecified order.
  Types: `G :: graph(), Edges :: [edge()]`.
  """.
  -spec edges(G) -> Edges.

  -doc """
  Returns a list of all edges emanating from or incident on V of digraph G, in some unspecified order.
  Types: `G :: graph(), V :: vertex(), Edges :: [edge()]`.
  """.
  -spec edges(G, V) -> Edges.

  -doc """
  If a simple cycle of length two or more exists through vertex V, the cycle is returned as a list [V, ..., V] of vertices. If a loop through V exists, the loop is returned as a list [V]. If no cycles through V exist, false is returned.
  Types: `G :: graph(), V :: vertex(), Vertices :: [vertex(), ...]`.
  """.
  -spec get_cycle(G, V) -> Vertices | false.

  -doc """
  Tries to find a simple path from vertex V1 to vertex V2 of digraph G. Returns the path as a list [V1, ..., V2] of vertices, or false if no simple path from V1 to V2 of length one or more exists.
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex(), Vertices :: [vertex(), ...]`.
  """.
  -spec get_path(G, V1, V2) -> Vertices | false.

  -doc """
  Tries to find an as short as possible simple cycle through vertex V of digraph G. Returns the cycle as a list [V, ..., V] of vertices, or false if no simple cycle through V exists. Notice that a loop through V is returned as list [V, V].
  Types: `G :: graph(), V :: vertex(), Vertices :: [vertex(), ...]`.
  """.
  -spec get_short_cycle(G, V) -> Vertices | false.

  -doc """
  Tries to find an as short as possible simple path from vertex V1 to vertex V2 of digraph G. Returns the path as a list [V1, ..., V2] of vertices, or false if no simple path from V1 to V2 of length one or more exists.
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex(), Vertices :: [vertex(), ...]`.
  """.
  -spec get_short_path(G, V1, V2) -> Vertices | false.

  -doc """
  Returns the in-degree of vertex V of digraph G.
  Types: `G :: graph(), V :: vertex()`.
  """.
  -spec in_degree(G, V) -> non_neg_integer().

  -doc """
  Returns a list of all edges incident on V of digraph G, in some unspecified order.
  Types: `G :: graph(), V :: vertex(), Edges :: [edge()]`.
  """.
  -spec in_edges(G, V) -> Edges.

  -doc """
  Returns a list of all in-neighbors of V of digraph G, in some unspecified order.
  Types: `G :: graph(), V :: vertex(), Vertex :: [vertex()]`.
  """.
  -spec in_neighbours(G, V) -> Vertex.

  -doc """
  Returns a list of {Tag, Value} pairs describing digraph G. The following pairs are returned:
  Types: `G :: graph(), InfoList :: [{cyclicity, Cyclicity :: d_cyclicity()} | {memory, NoWords :: non_neg_integer()} | {protection, Protection :: d_protection()}]`.
  """.
  -spec info(G) -> InfoList.

  -doc """
  Equivalent to new([]).
  """.
  -spec new() -> graph().

  -doc """
  Returns an empty digraph with properties according to the options in Type:
  Types: `Type :: [d_type()]`.
  """.
  -spec new(Type) -> graph().

  -doc """
  Returns the number of edges of digraph G.
  Types: `G :: graph()`.
  """.
  -spec no_edges(G) -> non_neg_integer().

  -doc """
  Returns the number of vertices of digraph G.
  Types: `G :: graph()`.
  """.
  -spec no_vertices(G) -> non_neg_integer().

  -doc """
  Returns the out-degree of vertex V of digraph G.
  Types: `G :: graph(), V :: vertex()`.
  """.
  -spec out_degree(G, V) -> non_neg_integer().

  -doc """
  Returns a list of all edges emanating from V of digraph G, in some unspecified order.
  Types: `G :: graph(), V :: vertex(), Edges :: [edge()]`.
  """.
  -spec out_edges(G, V) -> Edges.

  -doc """
  Returns a list of all out-neighbors of V of digraph G, in some unspecified order.
  Types: `G :: graph(), V :: vertex(), Vertices :: [vertex()]`.
  """.
  -spec out_neighbours(G, V) -> Vertices.

  -doc """
  Returns a list of all vertices of graph G with out-degree zero.
  """.
  -spec sink_vertices(graph()) -> [vertex()].

  -doc """
  Returns a list of all vertices of graph G with in-degree zero.
  """.
  -spec source_vertices(graph()) -> [vertex()].

  -doc """
  Returns {V, Label}, where Label is the label of the vertex V of digraph G, or false if no vertex V of digraph G exists.
  Types: `G :: graph(), V :: vertex(), Label :: label()`.
  """.
  -spec vertex(G, V) -> {V, Label} | false.

  -doc """
  Returns a list of all vertices of digraph G, in some unspecified order.
  Types: `G :: graph(), Vertices :: [vertex()]`.
  """.
  -spec vertices(G) -> Vertices.
