-doc """
Erlang/OTP stdlib module. Call its exports as `digraph_utils:Function(Args)`.
""".
-module(digraph_utils).

  -doc """
  Returns {yes, Root} if Root is the root of the arborescence Digraph, otherwise no.
  Types: `Digraph :: digraph:graph(), Root :: digraph:vertex()`.
  """.
  -spec arborescence_root(Digraph) -> no | {yes, Root}.

  -doc """
  Returns a list of connected components. Each component is represented by its vertices. The order of the vertices and the order of the components are arbitrary. Each vertex of digraph Digraph occurs in exactly one component.
  Types: `Digraph :: digraph:graph(), Component :: [digraph:vertex()]`.
  """.
  -spec components(Digraph) -> [Component].

  -doc """
  Creates a digraph where the vertices are the strongly connected components of Digraph as returned by strong_components/1. If X and Y are two different strongly connected components, and vertices x and y exist in X and Y, respectively, such that there is an edge emanating from x and incident on y, then an edge emanating from X and incident on Y is created.
  Types: `Digraph :: digraph:graph(), CondensedDigraph :: digraph:graph()`.
  """.
  -spec condensation(Digraph) -> CondensedDigraph.

  -doc """
  Returns a list of strongly connected components. Each strongly component is represented by its vertices. The order of the vertices and the order of the components are arbitrary. Only vertices that are included in some cycle in Digraph are returned, otherwise the returned list is equal to that returned by strong_components/1.
  Types: `Digraph :: digraph:graph(), StrongComponent :: [digraph:vertex()]`.
  """.
  -spec cyclic_strong_components(Digraph) -> [StrongComponent].

  -doc """
  Returns true if and only if digraph Digraph is acyclic.
  Types: `Digraph :: digraph:graph()`.
  """.
  -spec is_acyclic(Digraph) -> boolean().

  -doc """
  Returns true if and only if digraph Digraph is an arborescence.
  Types: `Digraph :: digraph:graph()`.
  """.
  -spec is_arborescence(Digraph) -> boolean().

  -doc """
  Returns true if and only if digraph Digraph is a tree.
  Types: `Digraph :: digraph:graph()`.
  """.
  -spec is_tree(Digraph) -> boolean().

  -doc """
  Returns a list of all vertices of Digraph that are included in some loop.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()]`.
  """.
  -spec loop_vertices(Digraph) -> Vertices.

  -doc """
  Returns all vertices of digraph Digraph. The order is given by a depth-first traversal of the digraph, collecting visited vertices in postorder. More precisely, the vertices visited while searching from an arbitrarily chosen vertex are collected in postorder, and all those collected vertices are placed before the subsequently visited vertices.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()]`.
  """.
  -spec postorder(Digraph) -> Vertices.

  -doc """
  Returns all vertices of digraph Digraph. The order is given by a depth-first traversal of the digraph, collecting visited vertices in preorder.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()]`.
  """.
  -spec preorder(Digraph) -> Vertices.

  -doc """
  Returns an unsorted list of digraph vertices such that for each vertex in the list, there is a path in Digraph from some vertex of Vertices to the vertex. In particular, as paths can have length zero, the vertices of Vertices are included in the returned list.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()], Reachable :: [digraph:vertex()]`.
  """.
  -spec reachable(Vertices, Digraph) -> Reachable.

  -doc """
  Returns an unsorted list of digraph vertices such that for each vertex in the list, there is a path in Digraph of length one or more from some vertex of Vertices to the vertex. As a consequence, only those vertices of Vertices that are included in some cycle are returned.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()], Reachable :: [digraph:vertex()]`.
  """.
  -spec reachable_neighbours(Vertices, Digraph) -> Reachable.

  -doc """
  Returns an unsorted list of digraph vertices such that for each vertex in the list, there is a path from the vertex to some vertex of Vertices. In particular, as paths can have length zero, the vertices of Vertices are included in the returned list.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()], Reaching :: [digraph:vertex()]`.
  """.
  -spec reaching(Vertices, Digraph) -> Reaching.

  -doc """
  Returns an unsorted list of digraph vertices such that for each vertex in the list, there is a path of length one or more from the vertex to some vertex of Vertices. Therefore only those vertices of Vertices that are included in some cycle are returned.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()], Reaching :: [digraph:vertex()]`.
  """.
  -spec reaching_neighbours(Vertices, Digraph) -> Reaching.

  -doc """
  Returns a list of strongly connected components. Each strongly component is represented by its vertices. The order of the vertices and the order of the components are arbitrary. Each vertex of digraph Digraph occurs in exactly one strong component.
  Types: `Digraph :: digraph:graph(), StrongComponent :: [digraph:vertex()]`.
  """.
  -spec strong_components(Digraph) -> [StrongComponent].

  -doc """
  Equivalent to subgraph/3.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()], SubGraph :: digraph:graph()`.
  """.
  -spec subgraph(Digraph, Vertices) -> SubGraph.

  -doc """
  Creates a maximal subgraph of Digraph having as vertices those vertices of Digraph that are mentioned in Vertices.
  Types: `Digraph :: digraph:graph(), SubGraph :: digraph:graph(), Vertices :: [digraph:vertex()], Options :: [{type, SubgraphType} | {keep_labels, boolean()}], SubgraphType :: inherit | [digraph:d_type()]`.
  """.
  -spec subgraph(Digraph, Vertices, Options) -> SubGraph.

  -doc """
  Returns a topological ordering of the vertices of digraph Digraph if such an ordering exists, otherwise false. For each vertex in the returned list, no out-neighbors occur earlier in the list.
  Types: `Digraph :: digraph:graph(), Vertices :: [digraph:vertex()]`.
  """.
  -spec topsort(Digraph) -> Vertices | false.
