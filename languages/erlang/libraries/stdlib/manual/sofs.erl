-doc """
Erlang/OTP stdlib module. Call its exports as `sofs:Function(Args)`.
""".
-module(sofs).

  -doc """
  Equivalent to a_function(Tuples, [{atom, atom}]).
  Types: `Function :: a_function(), Tuples :: [tuple()]`.
  """.
  -spec a_function(Tuples) -> Function.

  -doc """
  Creates a function.
  Types: `Function :: a_function(), Tuples :: [tuple()], Type :: type()`.
  """.
  -spec a_function(Tuples, Type) -> Function.

  -doc """
  Returns the binary relation containing the elements (E, Set) such that Set belongs to SetOfSets and E belongs to Set.
  Types: `BinRel :: binary_relation(), SetOfSets :: set_of_sets()`.
  """.
  -spec canonical_relation(SetOfSets) -> BinRel.

  -doc """
  Returns the composite of the functions Function1 and Function2.
  Types: `Function1 :: a_function(), Function2 :: a_function(), Function3 :: a_function()`.
  """.
  -spec composite(Function1, Function2) -> Function3.

  -doc """
  Creates the function that maps each element of set Set onto AnySet.
  Types: `AnySet :: anyset(), Function :: a_function(), Set :: a_set()`.
  """.
  -spec constant_function(Set, AnySet) -> Function.

  -doc """
  Returns the converse of the binary relation BinRel1.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation()`.
  """.
  -spec converse(BinRel1) -> BinRel2.

  -doc """
  Returns the difference of the sets Set1 and Set2.
  Types: `Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec difference(Set1, Set2) -> Set3.

  -doc """
  Equivalent to digraph_to_family(Graph, [{atom, [atom]}]).
  Types: `Graph :: digraph:graph(), Family :: family()`.
  """.
  -spec digraph_to_family(Graph) -> Family.

  -doc """
  Creates a family from the directed graph Graph.
  Types: `Graph :: digraph:graph(), Family :: family(), Type :: type()`.
  """.
  -spec digraph_to_family(Graph, Type) -> Family.

  -doc """
  Returns the domain of the binary relation BinRel.
  Types: `BinRel :: binary_relation(), Set :: a_set()`.
  """.
  -spec domain(BinRel) -> Set.

  -doc """
  Returns the difference between the binary relation BinRel1 and the restriction of BinRel1 to Set.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation(), Set :: a_set()`.
  """.
  -spec drestriction(BinRel1, Set) -> BinRel2.

  -doc """
  Returns a subset of Set1 containing those elements that do not give an element in Set2 as the result of applying SetFun.
  Types: `SetFun :: set_fun(), Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec drestriction(SetFun, Set1, Set2) -> Set3.

  -doc """
  Returns the untyped empty set.
  Types: `Set :: a_set()`.
  """.
  -spec empty_set() -> Set.

  -doc """
  Returns the extension of BinRel1 such that for each element E in Set that does not belong to the domain of BinRel1, BinRel2 contains the pair (E, AnySet).
  Types: `AnySet :: anyset(), BinRel1 :: binary_relation(), BinRel2 :: binary_relation(), Set :: a_set()`.
  """.
  -spec extension(BinRel1, Set, AnySet) -> BinRel2.

  -doc """
  Equivalent to family(Tuples, [{atom, [atom]}]).
  Types: `Family :: family(), Tuples :: [tuple()]`.
  """.
  -spec family(Tuples) -> Family.

  -doc """
  Creates a family of subsets.
  Types: `Family :: family(), Tuples :: [tuple()], Type :: type()`.
  """.
  -spec family(Tuples, Type) -> Family.

  -doc """
  If Family1 and Family2 are families, then Family3 is the family such that the index set is equal to the index set of Family1, and Family3[i] is the difference between Family1[i] and Family2[i] if Family2 maps i, otherwise Family1[i].
  Types: `Family1 :: family(), Family2 :: family(), Family3 :: family()`.
  """.
  -spec family_difference(Family1, Family2) -> Family3.

  -doc """
  If Family1 is a family and Family1[i] is a binary relation for every i in the index set of Family1, then Family2 is the family with the same index set as Family1 such that Family2[i] is the domain of Family1[i].
  Types: `Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_domain(Family1) -> Family2.

  -doc """
  If Family1 is a family and Family1[i] is a binary relation for every i in the index set of Family1, then Family2 is the family with the same index set as Family1 such that Family2[i] is the field of Family1[i].
  Types: `Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_field(Family1) -> Family2.

  -doc """
  If Family1 is a family and Family1[i] is a set of sets for every i in the index set of Family1, then Family2 is the family with the same index set as Family1 such that Family2[i] is the intersection of Family1[i].
  Types: `Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_intersection(Family1) -> Family2.

  -doc """
  If Family1 and Family2 are families, then Family3 is the family such that the index set is the intersection of Family1:s and Family2:s index sets, and Family3[i] is the intersection of Family1[i] and Family2[i].
  Types: `Family1 :: family(), Family2 :: family(), Family3 :: family()`.
  """.
  -spec family_intersection(Family1, Family2) -> Family3.

  -doc """
  If Family1 is a family, then Family2 is the family with the same index set as Family1 such that Family2[i] is the result of calling SetFun with Family1[i] as argument.
  Types: `SetFun :: set_fun(), Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_projection(SetFun, Family1) -> Family2.

  -doc """
  If Family1 is a family and Family1[i] is a binary relation for every i in the index set of Family1, then Family2 is the family with the same index set as Family1 such that Family2[i] is the range of Family1[i].
  Types: `Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_range(Family1) -> Family2.

  -doc """
  If Family1 is a family, then Family2 is the restriction of Family1 to those elements i of the index set for which Fun applied to Family1[i] returns true.
  Types: `Fun :: spec_fun(), Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_specification(Fun, Family1) -> Family2.

  -doc """
  Equivalent to family_to_digraph(Family, []).
  Types: `Graph :: digraph:graph(), Family :: family()`.
  """.
  -spec family_to_digraph(Family) -> Graph.

  -doc """
  Creates a directed graph from family Family.
  Types: `Graph :: digraph:graph(), Family :: family(), GraphType :: [digraph:d_type()]`.
  """.
  -spec family_to_digraph(Family, GraphType) -> Graph.

  -doc """
  If Family is a family, then BinRel is the binary relation containing all pairs (i, x) such that i belongs to the index set of Family and x belongs to Family[i].
  Types: `Family :: family(), BinRel :: binary_relation()`.
  """.
  -spec family_to_relation(Family) -> BinRel.

  -doc """
  If Family1 is a family and Family1[i] is a set of sets for each i in the index set of Family1, then Family2 is the family with the same index set as Family1 such that Family2[i] is the union of Family1[i].
  Types: `Family1 :: family(), Family2 :: family()`.
  """.
  -spec family_union(Family1) -> Family2.

  -doc """
  If Family1 and Family2 are families, then Family3 is the family such that the index set is the union of Family1:s and Family2:s index sets, and Family3[i] is the union of Family1[i] and Family2[i] if both map i, otherwise Family1[i] or Family2[i].
  Types: `Family1 :: family(), Family2 :: family(), Family3 :: family()`.
  """.
  -spec family_union(Family1, Family2) -> Family3.

  -doc """
  Returns the field of the binary relation BinRel.
  Types: `BinRel :: binary_relation(), Set :: a_set()`.
  """.
  -spec field(BinRel) -> Set.

  -doc """
  Creates a set from the external set ExternalSet and the type Type.
  Types: `ExternalSet :: external_set(), AnySet :: anyset(), Type :: type()`.
  """.
  -spec from_external(ExternalSet, Type) -> AnySet.

  -doc """
  Returns the unordered set containing the sets of list ListOfSets, or returns the ordered set containing the sets of the non-empty tuple TupleOfSets.
  Types: `Set :: a_set(), ListOfSets :: [anyset()]; (TupleOfSets) -> Ordset when Ordset :: ordset(), TupleOfSets :: tuple_of(anyset())`.
  """.
  -spec from_sets(ListOfSets) -> Set.

  -doc """
  Equivalent to from_term(Term, '_').
  Types: `AnySet :: anyset(), Term :: term()`.
  """.
  -spec from_term(Term) -> AnySet.

  -doc """
  Creates an element of Sets by traversing term Term, sorting lists, removing duplicates, and deriving or verifying a valid type for the so obtained external set.
  Types: `AnySet :: anyset(), Term :: term(), Type :: type()`.
  """.
  -spec from_term(Term, Type) -> AnySet.

  -doc """
  Returns the image of set Set1 under the binary relation BinRel.
  Types: `BinRel :: binary_relation(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec image(BinRel, Set1) -> Set2.

  -doc """
  Returns the intersection of the set of sets SetOfSets.
  Types: `Set :: a_set(), SetOfSets :: set_of_sets()`.
  """.
  -spec intersection(SetOfSets) -> Set.

  -doc """
  Returns the intersection of Set1 and Set2.
  Types: `Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec intersection(Set1, Set2) -> Set3.

  -doc """
  Returns the intersection of family Family.
  Types: `Family :: family(), Set :: a_set()`.
  """.
  -spec intersection_of_family(Family) -> Set.

  -doc """
  Returns the inverse of function Function1.
  Types: `Function1 :: a_function(), Function2 :: a_function()`.
  """.
  -spec inverse(Function1) -> Function2.

  -doc """
  Returns the inverse image of Set1 under the binary relation BinRel.
  Types: `BinRel :: binary_relation(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec inverse_image(BinRel, Set1) -> Set2.

  -doc """
  Returns true if the binary relation BinRel is a function or the untyped empty set; otherwise, returns false.
  Types: `Bool :: boolean(), BinRel :: binary_relation()`.
  """.
  -spec is_a_function(BinRel) -> Bool.

  -doc """
  Returns true if Set1 and Set2 are disjoint; otherwise, returns false.
  Types: `Bool :: boolean(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec is_disjoint(Set1, Set2) -> Bool.

  -doc """
  Returns true if AnySet is an empty unordered set; otherwise, returns false.
  Types: `AnySet :: anyset(), Bool :: boolean()`.
  """.
  -spec is_empty_set(AnySet) -> Bool.

  -doc """
  Returns true if AnySet1 and AnySet2 are equal, otherwise false.
  Types: `AnySet1 :: anyset(), AnySet2 :: anyset(), Bool :: boolean()`.
  """.
  -spec is_equal(AnySet1, AnySet2) -> Bool.

  -doc """
  Returns true if AnySet appears to be an unordered set, and false if AnySet is an ordered set or an atomic set or any other term.
  Types: `AnySet :: anyset(), Bool :: boolean()`.
  """.
  -spec is_set(AnySet) -> Bool.

  -doc """
  Returns true if Term appears to be an unordered set, an ordered set, or an atomic set; otherwise, returns false.
  Types: `Bool :: boolean(), Term :: term()`.
  """.
  -spec is_sofs_set(Term) -> Bool.

  -doc """
  Returns true if Set1 is a subset of Set2; otherwise, returns false.
  Types: `Bool :: boolean(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec is_subset(Set1, Set2) -> Bool.

  -doc """
  Returns true if term Term is a type.
  Types: `Bool :: boolean(), Term :: term()`.
  """.
  -spec is_type(Term) -> Bool.

  -doc """
  Returns the natural join of the relations Relation1 and Relation2 on coordinates I and J.
  Types: `Relation1 :: relation(), Relation2 :: relation(), Relation3 :: relation(), I :: pos_integer(), J :: pos_integer()`.
  """.
  -spec join(Relation1, I, Relation2, J) -> Relation3.

  -doc """
  If TupleOfBinRels is a non-empty tuple {R[1], ..., R[n]} of binary relations and BinRel1 is a binary relation, then BinRel2 is the multiple relative product of the ordered set (R[i], ..., R[n]) and BinRel1.
  Types: `TupleOfBinRels :: tuple_of(BinRel), BinRel :: binary_relation(), BinRel1 :: binary_relation(), BinRel2 :: binary_relation()`.
  """.
  -spec multiple_relative_product(TupleOfBinRels, BinRel1) -> BinRel2.

  -doc """
  Returns the number of elements of the ordered or unordered set ASet.
  Types: `ASet :: a_set() | ordset(), NoElements :: non_neg_integer()`.
  """.
  -spec no_elements(ASet) -> NoElements.

  -doc """
  Returns the partition of the union of the set of sets SetOfSets such that two elements are considered equal if they belong to the same elements of SetOfSets.
  Types: `SetOfSets :: set_of_sets(), Partition :: a_set()`.
  """.
  -spec partition(SetOfSets) -> Partition.

  -doc """
  Returns the partition of Set such that two elements are considered equal if the results of applying SetFun are equal.
  Types: `SetFun :: set_fun(), Partition :: a_set(), Set :: a_set()`.
  """.
  -spec partition(SetFun, Set) -> Partition.

  -doc """
  Returns a pair of sets that, regarded as constituting a set, forms a partition of Set1.
  Types: `SetFun :: set_fun(), Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set(), Set4 :: a_set()`.
  """.
  -spec partition(SetFun, Set1, Set2) -> {Set3, Set4}.

  -doc """
  Returns family Family where the indexed set is a partition of Set such that two elements are considered equal if the results of applying SetFun are the same value i.
  Types: `Family :: family(), SetFun :: set_fun(), Set :: a_set()`.
  """.
  -spec partition_family(SetFun, Set) -> Family.

  -doc """
  Returns the Cartesian product of the non-empty tuple of sets TupleOfSets.
  Types: `Relation :: relation(), TupleOfSets :: tuple_of(a_set())`.
  """.
  -spec product(TupleOfSets) -> Relation.

  -doc """
  Returns the Cartesian product of Set1 and Set2.
  Types: `BinRel :: binary_relation(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec product(Set1, Set2) -> BinRel.

  -doc """
  Returns the set created by substituting each element of Set1 by the result of applying SetFun to the element.
  Types: `SetFun :: set_fun(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec projection(SetFun, Set1) -> Set2.

  -doc """
  Returns the range of the binary relation BinRel.
  Types: `BinRel :: binary_relation(), Set :: a_set()`.
  """.
  -spec range(BinRel) -> Set.

  -doc """
  Equivalent to relation(Tuples, Type), where Type is the size of the first tuple of Tuples, if such a tuple exists.
  Types: `Relation :: relation(), Tuples :: [tuple()]`.
  """.
  -spec relation(Tuples) -> Relation.

  -doc """
  Creates a relation.
  Types: `N :: integer(), Type :: N | type(), Relation :: relation(), Tuples :: [tuple()]`.
  """.
  -spec relation(Tuples, Type) -> Relation.

  -doc """
  Returns family Family such that the index set is equal to the domain of the binary relation BinRel, and Family[i] is the image of the set of i under BinRel.
  Types: `Family :: family(), BinRel :: binary_relation()`.
  """.
  -spec relation_to_family(BinRel) -> Family.

  -doc """
  Returns relative product of the ordered set (R[i], ..., R[n]) and the relation of equality between the elements of the Cartesian product of the ranges of R[i], range R[1] × ... × range R[n].
  Types: `ListOfBinRels :: [BinRel, ...], BinRel :: binary_relation(), BinRel2 :: binary_relation()`.
  """.
  -spec relative_product(ListOfBinRels) -> BinRel2.

  -doc """
  Returns the relative product.
  Types: `ListOfBinRels :: [BinRel, ...], BinRel :: binary_relation(), BinRel1 :: binary_relation(), BinRel2 :: binary_relation(); (BinRel1, BinRel2) -> BinRel3 when BinRel1 :: binary_relation(), BinRel2 :: binary_relation(), BinRel3 :: binary_relation()`.
  """.
  -spec relative_product(ListOfBinRels, BinRel1) -> BinRel2.

  -doc """
  Returns the relative product of the converse of the binary relation BinRel1 and the binary relation BinRel2.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation(), BinRel3 :: binary_relation()`.
  """.
  -spec relative_product1(BinRel1, BinRel2) -> BinRel3.

  -doc """
  Returns the restriction of the binary relation BinRel1 to Set.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation(), Set :: a_set()`.
  """.
  -spec restriction(BinRel1, Set) -> BinRel2.

  -doc """
  Returns a subset of Set1 containing those elements that gives an element in Set2 as the result of applying SetFun.
  Types: `SetFun :: set_fun(), Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec restriction(SetFun, Set1, Set2) -> Set3.

  -doc """
  Equivalent to set(Terms, [atom]).
  Types: `Set :: a_set(), Terms :: [term()]`.
  """.
  -spec set(Terms) -> Set.

  -doc """
  Creates an unordered set.
  Types: `Set :: a_set(), Terms :: [term()], Type :: type()`.
  """.
  -spec set(Terms, Type) -> Set.

  -doc """
  Returns the set containing every element of Set1 for which Fun returns true.
  Types: `Fun :: spec_fun(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec specification(Fun, Set1) -> Set2.

  -doc """
  Returns the strict relation corresponding to the binary relation BinRel1.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation()`.
  """.
  -spec strict_relation(BinRel1) -> BinRel2.

  -doc """
  Returns a function with the domain Set1, where each element maps to the result of applying SetFun to it.
  Types: `SetFun :: set_fun(), Set1 :: a_set(), Set2 :: a_set()`.
  """.
  -spec substitution(SetFun, Set1) -> Set2.

  -doc """
  Returns the symmetric difference (or the Boolean sum) of Set1 and Set2.
  Types: `Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec symdiff(Set1, Set2) -> Set3.

  -doc """
  Returns the symmetric partition of Set1 and Set2.
  Types: `Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set(), Set4 :: a_set(), Set5 :: a_set()`.
  """.
  -spec symmetric_partition(Set1, Set2) -> {Set3, Set4, Set5}.

  -doc """
  Returns the external set of an atomic, ordered, or unordered set.
  Types: `ExternalSet :: external_set(), AnySet :: anyset()`.
  """.
  -spec to_external(AnySet) -> ExternalSet.

  -doc """
  Returns the elements of the ordered set ASet as a tuple of sets, and the elements of the unordered set ASet as a sorted list of sets without duplicates.
  Types: `ASet :: a_set() | ordset(), Sets :: tuple_of(AnySet) | [AnySet], AnySet :: anyset()`.
  """.
  -spec to_sets(ASet) -> Sets.

  -doc """
  Returns the type of an atomic, ordered, or unordered set.
  Types: `AnySet :: anyset(), Type :: type()`.
  """.
  -spec type(AnySet) -> Type.

  -doc """
  Returns the union of the set of sets SetOfSets.
  Types: `Set :: a_set(), SetOfSets :: set_of_sets()`.
  """.
  -spec union(SetOfSets) -> Set.

  -doc """
  Returns the union of Set1 and Set2.
  Types: `Set1 :: a_set(), Set2 :: a_set(), Set3 :: a_set()`.
  """.
  -spec union(Set1, Set2) -> Set3.

  -doc """
  Returns the union of family Family.
  Types: `Family :: family(), Set :: a_set()`.
  """.
  -spec union_of_family(Family) -> Set.

  -doc """
  Returns a subset S of the weak relation W corresponding to the binary relation BinRel1.
  Types: `BinRel1 :: binary_relation(), BinRel2 :: binary_relation()`.
  """.
  -spec weak_relation(BinRel1) -> BinRel2.
