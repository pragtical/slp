-doc """
Erlang/OTP stdlib module. Call its exports as `graph:Function(Args)`.
""".
-module(graph).

  -doc """
  Equivalent to add_edge(G, V1, V2, []).
  """.
  -spec add_edge(graph(), vertex(), vertex()) -> graph().

  -doc """
  Creates an edge {V1, V2, L} in graph G.
  Types: `G :: graph(), V1 :: vertex(), V2 :: vertex(), L :: label()`.
  """.
  -spec add_edge(G, V1, V2, L) -> graph().

  -doc """
  Adds a new vertex to graph G, returning the created vertex id.
  """.
  -spec add_vertex(graph()) -> {vertex(), graph()}.

  -doc """
  Equivalent to add_vertex(G, V, []).
  """.
  -spec add_vertex(graph(), vertex()) -> graph().

  -doc """
  Creates or modifies vertex V of graph G, using L as the (new) label of the vertex.
  """.
  -spec add_vertex(graph(), vertex(), label()) -> graph().

  -doc """
  Returns {yes, V} if G is an arborescence (a directed tree) with vertex V as the root, otherwise no.
  """.
  -spec arborescence_root(graph()) -> no | {yes, vertex()}.

  -doc """
  Returns a list of connected components.
  """.
  -spec components(graph()) -> [[vertex()]].

  -doc """
  Creates a graph where the vertices are the strongly connected components of G as returned by strong_components/1.
  """.
  -spec condensation(graph()) -> graph().

  -doc """
  Returns a list of cyclic strongly connected components.
  """.
  -spec cyclic_strong_components(graph()) -> [[vertex()]].

  -doc """
  Deletes edge E from graph G.
  """.
  -spec del_edge(G :: graph(), E :: edge()) -> graph().

  -doc """
  Deletes the edges in list Es from graph G.
  """.
  -spec del_edges(graph(), [edge()]) -> graph().

  -doc """
  Deletes all edges from vertex V1 to vertex V2 in graph G.
  """.
  -spec del_edges(graph(), vertex(), vertex()) -> graph().

  -doc """
  Deletes edges from graph G until there are no paths from vertex V1 to vertex V2.
  """.
  -spec del_path(graph(), vertex(), vertex()) -> graph().

  -doc """
  Deletes vertex V from graph G.
  """.
  -spec del_vertex(graph(), vertex()) -> graph().

  -doc """
  Deletes the vertices in list Vs from graph G.
  """.
  -spec del_vertices(G :: graph(), Vs :: [vertex()]) -> graph().

  -doc """
  Returns a list of all edges of graph G, in some unspecified order.
  """.
  -spec edges(G :: graph()) -> [edge()].

  -doc """
  Returns a list of all edges emanating from or incident on V of graph G, in some unspecified order.
  """.
  -spec edges(G :: graph(), V :: vertex()) -> [edge()].

  -doc """
  Returns the ordered set of edges from V1 to V2.
  """.
  -spec edges(G :: graph(), V1 :: vertex(), V2 :: vertex()) -> ordsets:ordset(edge()).

  -doc """
  Fold Fun over the vertices of graph G, in some unspecified order.
  Types: `G :: graph(), Fun :: fun((vertex(), label(), any()) -> any()), Acc :: any()`.
  """.
  -spec fold_vertices(G, Fun, Acc) -> any().

  -doc """
  Tries to find a cycle in G which includes vertex V.
  """.
  -spec get_cycle(graph(), vertex()) -> [vertex(), ...] | false.

  -doc """
  Tries to find a simple path from vertex V1 to vertex V2 of graph G.
  """.
  -spec get_path(graph(), vertex(), vertex()) -> [vertex(), ...] | false.

  -doc """
  Like get_cycle/2, but a cycle of length one is preferred.
  """.
  -spec get_short_cycle(graph(), vertex()) -> [vertex(), ...] | false.

  -doc """
  Like get_path/3, but using a breadth-first search to find a short path.
  """.
  -spec get_short_path(graph(), vertex(), vertex()) -> [vertex(), ...] | false.

  -doc """
  Returns true if and only if G contains edge E.
  """.
  -spec has_edge(G :: graph(), E :: edge()) -> boolean().

  -doc """
  Returns true if and only if G contains some edge from V1 to V2.
  """.
  -spec has_edge(G :: graph(), V1 :: vertex(), V2 :: vertex()) -> boolean().

  -doc """
  Returns true if and only if there is a path in G from vertex V1 to vertex V2.
  """.
  -spec has_path(G :: graph(), V1 :: vertex(), V2 :: vertex()) -> boolean().

  -doc """
  Returns true if and only if G contains vertex V.
  """.
  -spec has_vertex(G :: graph(), V :: vertex()) -> boolean().

  -doc """
  Returns the in-degree of vertex V of graph G.
  """.
  -spec in_degree(G :: graph(), V :: vertex()) -> non_neg_integer().

  -doc """
  Returns a list of all edges incident on V of graph G, in some unspecified order.
  """.
  -spec in_edges(G :: graph(), V :: vertex()) -> [edge()].

  -doc """
  Returns a list of all in-neighbors of V of graph G, in some unspecified order.
  """.
  -spec in_neighbours(G :: graph(), V :: vertex()) -> [vertex()].

  -doc """
  Returns a list of {Tag, Value} pairs describing graph G.
  """.
  -spec info(graph()) -> [{cyclicity, graph_cyclicity()}].

  -doc """
  Returns true if and only if graph G is acyclic.
  """.
  -spec is_acyclic(graph()) -> boolean().

  -doc """
  Returns true if and only if graph G is an arborescence (a directed tree with a unique root).
  """.
  -spec is_arborescence(graph()) -> boolean().

  -doc """
  Returns true if and only if graph G is a tree, considering all edges undirected.
  """.
  -spec is_tree(graph()) -> boolean().

  -doc """
  Returns a list of all vertices of G that are included in some loop.
  """.
  -spec loop_vertices(graph()) -> [vertex()].

  -doc """
  Equivalent to new([]).
  """.
  -spec new() -> graph().

  -doc """
  Creates a new graph.
  """.
  -spec new([graph_type()]) -> graph().

  -doc """
  Returns the number of edges of graph G.
  """.
  -spec no_edges(G :: graph()) -> non_neg_integer().

  -doc """
  Returns the number of vertices of graph G.
  """.
  -spec no_vertices(G :: graph()) -> non_neg_integer().

  -doc """
  Returns the out-degree of vertex V of graph G.
  """.
  -spec out_degree(G :: graph(), V :: vertex()) -> non_neg_integer().

  -doc """
  Returns a list of all edges emanating from V of graph G, in some unspecified order.
  """.
  -spec out_edges(G :: graph(), V :: vertex()) -> [edge()].

  -doc """
  Returns a list of all out-neighbors of V of graph G, in some unspecified order.
  """.
  -spec out_neighbours(G :: graph(), V :: vertex()) -> [vertex()].

  -doc """
  Equivalent to postorder(G, roots(G)).
  """.
  -spec postorder(graph()) -> [vertex()].

  -doc """
  Returns the vertices of graph G reachable from Vs, listed in post-order.
  """.
  -spec postorder(graph(), [vertex()]) -> [vertex()].

  -doc """
  Equivalent to preorder(G, roots(G)).
  """.
  -spec preorder(graph()) -> [vertex()].

  -doc """
  Returns all vertices of graph G reachable from Vs, listed in pre-order.
  """.
  -spec preorder(graph(), [vertex()]) -> [vertex()].

  -doc """
  Returns an unsorted list of graph vertices such that for each vertex in the list, there is a path in G from some vertex of Vs to the vertex.
  """.
  -spec reachable(graph(), [vertex()]) -> [vertex()].

  -doc """
  Returns an unsorted list of graph vertices such that for each vertex in the list, there is a path in G of length one or more from some vertex of Vs to the vertex.
  """.
  -spec reachable_via_neighbours(graph(), [vertex()]) -> [vertex()].

  -doc """
  Returns an unsorted list of graph vertices such that for each vertex in the list, there is a path from the vertex to some vertex of Vs.
  """.
  -spec reaching(graph(), [vertex()]) -> [vertex()].

  -doc """
  Returns an unsorted list of graph vertices such that for each vertex in the list, there is a path of length one or more from the vertex to some vertex of Vs.
  """.
  -spec reaching_via_neighbours(graph(), [vertex()]) -> [vertex()].

  -doc """
  Equivalent to reverse_postorder(G, roots(G)).
  """.
  -spec reverse_postorder(graph()) -> [vertex()].

  -doc """
  Returns the vertices of graph G reachable from Vs, listed in reverse post-order.
  """.
  -spec reverse_postorder(graph(), [vertex()]) -> [vertex()].

  -doc """
  Returns a minimal list of vertices of G from which all vertices of G can be reached.
  """.
  -spec roots(graph()) -> [vertex()].

  -doc """
  Returns a list of all vertices of graph G with out-degree zero.
  """.
  -spec sink_vertices(G :: graph()) -> [vertex()].

  -doc """
  Returns a list of all vertices of graph G with in-degree zero.
  """.
  -spec source_vertices(G :: graph()) -> [vertex()].

  -doc """
  Returns a list of strongly connected components.
  """.
  -spec strong_components(graph()) -> [[vertex()]].

  -doc """
  Equivalent to subgraph(G, Vs, []).
  """.
  -spec subgraph(graph(), [vertex()]) -> graph().

  -doc """
  Creates a maximal subgraph of G restricted to the vertices listed in Vs.
  Types: `Options :: [{type, SubgraphType} | {keep_labels, boolean()}], SubgraphType :: inherit | [graph_type()]`.
  """.
  -spec subgraph(graph(), [vertex()], Options) -> graph().

  -doc """
  Returns a topological ordering of the vertices of graph G if such an ordering exists, otherwise false.
  """.
  -spec topsort(graph()) -> [vertex()].

  -doc """
  Returns the label of the vertex V of graph G.
  """.
  -spec vertex(G :: graph(), V :: vertex()) -> label().

  -doc """
  Returns the label of the vertex V of graph G, or returns Default if V does not exist in G.
  """.
  -spec vertex(G :: graph(), V :: vertex(), Default :: label()) -> label().

  -doc """
  Returns a list of all vertices of graph G, in some unspecified order.
  """.
  -spec vertices(G :: graph()) -> [vertex()].

  -doc """
  Returns a list of all pairs {V, L} of vertices of graph G and their respective labels, in some unspecified order.
  """.
  -spec vertices_with_labels(G :: graph()) -> [{vertex(), label()}].
