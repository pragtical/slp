-doc """
Erlang/OTP stdlib module. Call its exports as `lists:Function(Args)`.
""".
-module(lists).

  -doc """
  Returns true if Pred(Elem) returns true for all elements Elem in List; otherwise, returns false.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List :: [T], T :: term()`.
  """.
  -spec all(Pred, List) -> boolean().

  -doc """
  Returns true if Pred(Elem) returns true for at least one element Elem in List; otherwise, returns false.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List :: [T], T :: term()`.
  """.
  -spec any(Pred, List) -> boolean().

  -doc """
  Returns a list in which all sublists of ListOfLists have been concatenated.
  Types: `ListOfLists :: [List], List :: [T], List1 :: [T], T :: term()`.
  """.
  -spec append(ListOfLists) -> List1.

  -doc """
  Returns a new list, List3, consisting of the elements of List1, followed by the elements of List2.
  Types: `List1 :: [T], List2 :: [T], List3 :: [T], T :: term()`.
  """.
  -spec append(List1, List2) -> List3.

  -doc """
  Concatenates the text representation of the elements of Things.
  Types: `Things :: [Thing], Thing :: atom() | integer() | float() | string()`.
  """.
  -spec concat(Things) -> string().

  -doc """
  Returns a copy of List1 where the first element matching Elem is removed, if there is such an element.
  Types: `Elem :: T, List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec delete(Elem, List1) -> List2.

  -doc """
  Drops the last element of a List.
  Types: `List :: [T, ...], InitList :: [T], T :: term()`.
  """.
  -spec droplast(List) -> InitList.

  -doc """
  Drops elements Elem from List1 while Pred(Elem) returns true, and then returns the remaining list.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec dropwhile(Pred, List1) -> List2.

  -doc """
  Returns a list containing N copies of term Elem.
  Types: `N :: non_neg_integer(), Elem :: T, List :: [T], T :: term()`.
  """.
  -spec duplicate(N, Elem) -> List.

  -doc """
  Equivalent to enumerate(1, 1, List1).
  Types: `List1 :: [T], List2 :: [{Index, T}], Index :: integer(), T :: term()`.
  """.
  -spec enumerate(List1) -> List2.

  -doc """
  Equivalent to enumerate(Index, 1, List1).
  Types: `List1 :: [T], List2 :: [{Index, T}], Index :: integer(), T :: term()`.
  """.
  -spec enumerate(Index, List1) -> List2.

  -doc """
  Returns List1 with each element H replaced by a tuple of form {I, H}, where I is the position of H in List1.
  Types: `List1 :: [T], List2 :: [{Index, T}], Index :: integer(), Step :: integer(), T :: term()`.
  """.
  -spec enumerate(Index, Step, List1) -> List2.

  -doc """
  Returns a list of elements Elem in List1 for which Pred(Elem) returns true.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec filter(Pred, List1) -> List2.

  -doc """
  Calls Fun(Elem) on successive elements Elem of List1 to update or remove elements from List1.
  Types: `Fun :: fun((Elem) -> boolean() | {true, Value}), List1 :: [Elem], List2 :: [Elem | Value], Elem :: term(), Value :: term()`.
  """.
  -spec filtermap(Fun, List1) -> List2.

  -doc """
  Equivalent to length(flatten(DeepList)), but more efficient.
  Types: `DeepList :: [term() | DeepList]`.
  """.
  -spec flatlength(DeepList) -> non_neg_integer().

  -doc """
  Takes a function from As to lists of Bs, and a list of As (List1), producing a list of Bs by applying the function to each element in List1 and appending the resulting lists.
  Types: `Fun :: fun((A) -> [B]), List1 :: [A], List2 :: [B], A :: term(), B :: term()`.
  """.
  -spec flatmap(Fun, List1) -> List2.

  -doc """
  Returns a flattened version of DeepList.
  Types: `DeepList :: [term() | DeepList], List :: [term()]`.
  """.
  -spec flatten(DeepList) -> List.

  -doc """
  Returns a flattened version of DeepList with tail Tail appended.
  Types: `DeepList :: [term() | DeepList], Tail :: [term()], List :: [term()]`.
  """.
  -spec flatten(DeepList, Tail) -> List.

  -doc """
  Calls Fun(Elem, AccIn) on successive elements A of List, starting with AccIn bound to Acc0.
  Types: `Fun :: fun((Elem :: T, AccIn) -> AccOut), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), List :: [T], T :: term()`.
  """.
  -spec foldl(Fun, Acc0, List) -> Acc1.

  -doc """
  Like foldl/3, but the list is traversed from right to left.
  Types: `Fun :: fun((Elem :: T, AccIn) -> AccOut), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), List :: [T], T :: term()`.
  """.
  -spec foldr(Fun, Acc0, List) -> Acc1.

  -doc """
  Calls Fun(Elem) for each element Elem in List, ignoring the return value.
  Types: `Fun :: fun((Elem :: T) -> term()), List :: [T], T :: term()`.
  """.
  -spec foreach(Fun, List) -> ok.

  -doc """
  Inserts Sep between each element in List1.
  Types: `Sep :: T, List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec join(Sep, List1) -> List2.

  -doc """
  Returns a copy of TupleList1, where the first occurrence of a tuple whose Nth element compares equal to Key is removed, if there is such a tuple.
  Types: `Key :: term(), N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keydelete(Key, N, TupleList1) -> TupleList2.

  -doc """
  Searches the list of tuples TupleList for a tuple whose Nth element compares equal to Key.
  Types: `Key :: term(), N :: pos_integer(), TupleList :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keyfind(Key, N, TupleList) -> Tuple | false.

  -doc """
  Returns a list of tuples where, for each tuple in TupleList1, the Nth element Term1 of the tuple has been replaced with the result of calling Fun(Term1).
  Types: `Fun :: fun((Term1 :: term()) -> Term2 :: term()), N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keymap(Fun, N, TupleList1) -> TupleList2.

  -doc """
  Returns true if TupleList contains a tuple whose Nth element compares equal to Key; otherwise, returns false.
  Types: `Key :: term(), N :: pos_integer(), TupleList :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keymember(Key, N, TupleList) -> boolean().

  -doc """
  Returns the sorted list formed by merging TupleList1 and TupleList2.
  Types: `N :: pos_integer(), TupleList1 :: [T1], TupleList2 :: [T2], TupleList3 :: [T1 | T2], T1 :: Tuple, T2 :: Tuple, Tuple :: tuple()`.
  """.
  -spec keymerge(N, TupleList1, TupleList2) -> TupleList3.

  -doc """
  Returns a copy of TupleList1 where the first occurrence of a tuple T whose Nth element compares equal to Key is replaced with NewTuple, if there is such a tuple T.
  Types: `Key :: term(), N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple], NewTuple :: Tuple, Tuple :: tuple()`.
  """.
  -spec keyreplace(Key, N, TupleList1, NewTuple) -> TupleList2.

  -doc """
  Searches the list of tuples TupleList for a tuple whose Nth element compares equal to Key.
  Types: `Key :: term(), N :: pos_integer(), TupleList :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keysearch(Key, N, TupleList) -> {value, Tuple} | false.

  -doc """
  Returns a list of the elements in TupleList1, sorted by the Nth element of each tuple.
  Types: `N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple], Tuple :: tuple()`.
  """.
  -spec keysort(N, TupleList1) -> TupleList2.

  -doc """
  Returns a copy of TupleList1 with the first tuple whose Nth element compares equal to Key replaced by NewTuple, or with [NewTuple] appended if no such tuple exists.
  Types: `Key :: term(), N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple, ...], NewTuple :: Tuple, Tuple :: tuple()`.
  """.
  -spec keystore(Key, N, TupleList1, NewTuple) -> TupleList2.

  -doc """
  Searches the list of tuples TupleList1 for a tuple whose Nth element compares equal to Key, returning {value, Tuple, TupleList2} if found, where TupleList2 is a copy of TupleList1 with the first occurrence of Tuple removed.
  Types: `Key :: term(), N :: pos_integer(), TupleList1 :: [tuple()], TupleList2 :: [tuple()], Tuple :: tuple()`.
  """.
  -spec keytake(Key, N, TupleList1) -> {value, Tuple, TupleList2} | false.

  -doc """
  Returns the last element in List.
  Types: `List :: [T, ...], Last :: T, T :: term()`.
  """.
  -spec last(List) -> Last.

  -doc """
  Takes a function from As to Bs and a list of As, producing a list of Bs by applying the function to each element in the list.
  Types: `Fun :: fun((A) -> B), List1 :: [A], List2 :: [B], A :: term(), B :: term()`.
  """.
  -spec map(Fun, List1) -> List2.

  -doc """
  Combines the operations of map/2 and foldl/3 into one pass.
  Types: `Fun :: fun((A, AccIn) -> {B, AccOut}), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), List1 :: [A], List2 :: [B], A :: term(), B :: term()`.
  """.
  -spec mapfoldl(Fun, Acc0, List1) -> {List2, Acc1}.

  -doc """
  Combines the operations of map/2 and foldr/3 into one pass.
  Types: `Fun :: fun((A, AccIn) -> {B, AccOut}), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), List1 :: [A], List2 :: [B], A :: term(), B :: term()`.
  """.
  -spec mapfoldr(Fun, Acc0, List1) -> {List2, Acc1}.

  -doc """
  Returns the first element of List that compares greater than or equal to all other elements of List.
  Types: `List :: [T, ...], Max :: T, T :: term()`.
  """.
  -spec max(List) -> Max.

  -doc """
  Returns true if Elem matches some element of List; otherwise, returns false.
  Types: `Elem :: T, List :: [T], T :: term()`.
  """.
  -spec member(Elem, List) -> boolean().

  -doc """
  Returns the sorted list formed by merging all sublists of ListOfLists.
  Types: `ListOfLists :: [List], List :: [T], List1 :: [T], T :: term()`.
  """.
  -spec merge(ListOfLists) -> List1.

  -doc """
  Returns the sorted list formed by merging List1 and List2.
  Types: `List1 :: [X], List2 :: [Y], List3 :: [X | Y], X :: term(), Y :: term()`.
  """.
  -spec merge(List1, List2) -> List3.

  -doc """
  Returns a sorted list formed by merging List1 and List2 based on Fun.
  Types: `Fun :: fun((A, B) -> boolean()), List1 :: [A], List2 :: [B], List3 :: [A | B], A :: term(), B :: term()`.
  """.
  -spec merge(Fun, List1, List2) -> List3.

  -doc """
  Returns the sorted list formed by merging List1, List2, and List3.
  Types: `List1 :: [X], List2 :: [Y], List3 :: [Z], List4 :: [X | Y | Z], X :: term(), Y :: term(), Z :: term()`.
  """.
  -spec merge3(List1, List2, List3) -> List4.

  -doc """
  Returns the first element of List that compares less than or equal to all other elements of List.
  Types: `List :: [T, ...], Min :: T, T :: term()`.
  """.
  -spec min(List) -> Min.

  -doc """
  Returns the Nth element of List.
  Types: `N :: pos_integer(), List :: [T, ...], Elem :: T, T :: term()`.
  """.
  -spec nth(N, List) -> Elem.

  -doc """
  Returns the Nth tail of List, meaning the sublist of List starting at N+1 and continuing to the end of the list.
  Types: `N :: non_neg_integer(), List :: [T], Tail :: [T], T :: term()`.
  """.
  -spec nthtail(N, List) -> Tail.

  -doc """
  Partitions List into two lists: the first containing elements for which Pred(Elem) returns true, and the second containing elements for which Pred(Elem) returns false.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List :: [T], Satisfying :: [T], NotSatisfying :: [T], T :: term()`.
  """.
  -spec partition(Pred, List) -> {Satisfying, NotSatisfying}.

  -doc """
  Returns true if List1 is a prefix of List2; otherwise, returns false.
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec prefix(List1, List2) -> boolean().

  -doc """
  Returns a list containing the elements in List1 in reverse order.
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec reverse(List1) -> List2.

  -doc """
  Returns a list containing the elements of List1 in reverse order, with tail Tail appended.
  Types: `List1 :: [T], Tail :: term(), List2 :: [T], T :: term()`.
  """.
  -spec reverse(List1, Tail) -> List2.

  -doc """
  If there is a Value in List such that Pred(Value) returns true, returns {value, Value} for the first such Value; otherwise, returns false.
  Types: `Pred :: fun((T) -> boolean()), List :: [T], Value :: T`.
  """.
  -spec search(Pred, List) -> {value, Value} | false.

  -doc """
  Equivalent to seq(From, To, 1).
  Types: `From :: integer(), To :: integer(), Seq :: [integer()]`.
  """.
  -spec seq(From, To) -> Seq.

  -doc """
  Returns a sequence of integers that starts with From and contains the successive results of adding Incr to the previous element, until To is reached or passed (in the latter case, To is not an element of the sequence).
  Types: `From :: integer(), To :: integer(), Incr :: integer(), Seq :: [integer()]`.
  """.
  -spec seq(From, To, Incr) -> Seq.

  -doc """
  Returns a list containing the sorted elements of List1.
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec sort(List1) -> List2.

  -doc """
  Returns a list of the elements in List1, sorted according to the ordering function Fun, where Fun(A, B) returns true if A compares less than or equal to B in the ordering; otherwise, it returns false.
  Types: `Fun :: fun((A :: T, B :: T) -> boolean()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec sort(Fun, List1) -> List2.

  -doc """
  Splits List1 into List2, containing the first N elements, and List3, containing the rest.
  Types: `N :: non_neg_integer(), List1 :: [T], List2 :: [T], List3 :: [T], T :: term()`.
  """.
  -spec split(N, List1) -> {List2, List3}.

  -doc """
  Partitions List into two lists according to Pred.
  Types: `Pred :: fun((T) -> boolean()), List :: [T], List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec splitwith(Pred, List) -> {List1, List2}.

  -doc """
  Returns the sublist of List1 starting at position 1 and with no more than Len elements.
  Types: `List1 :: [T], List2 :: [T], Len :: non_neg_integer(), T :: term()`.
  """.
  -spec sublist(List1, Len) -> List2.

  -doc """
  Returns the sublist of List1 starting at Start and with no more than Len elements.
  Types: `List1 :: [T], List2 :: [T], Start :: pos_integer(), Len :: non_neg_integer(), T :: term()`.
  """.
  -spec sublist(List1, Start, Len) -> List2.

  -doc """
  Returns a new list, List3, which is a copy of List1 with the following modification: for each element in List2, its first occurrence in List1 is removed.
  Types: `List1 :: [T], List2 :: [T], List3 :: [T], T :: term()`.
  """.
  -spec subtract(List1, List2) -> List3.

  -doc """
  Returns true if List1 is a suffix of List2; otherwise, returns false.
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec suffix(List1, List2) -> boolean().

  -doc """
  Returns the sum of the elements in List.
  Types: `List :: [number()]`.
  """.
  -spec sum(List) -> number().

  -doc """
  Takes elements Elem from List1 while Pred(Elem) returns true, returning the longest prefix in which all elements satisfy the predicate.
  Types: `Pred :: fun((Elem :: T) -> boolean()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec takewhile(Pred, List1) -> List2.

  -doc """
  Returns the sorted list formed by merging TupleList1 and TupleList2 based on the Nth element of each tuple.
  Types: `N :: pos_integer(), TupleList1 :: [T1], TupleList2 :: [T2], TupleList3 :: [T1 | T2], T1 :: Tuple, T2 :: Tuple, Tuple :: tuple()`.
  """.
  -spec ukeymerge(N, TupleList1, TupleList2) -> TupleList3.

  -doc """
  Returns a sorted list of the elements in TupleList1, keeping only the first occurrence of tuples whose Nth elements compare equal.
  Types: `N :: pos_integer(), TupleList1 :: [Tuple], TupleList2 :: [Tuple], Tuple :: tuple()`.
  """.
  -spec ukeysort(N, TupleList1) -> TupleList2.

  -doc """
  Returns a sorted list formed by merging all sublists in ListOfLists, while removing duplicates.
  Types: `ListOfLists :: [List], List :: [T], List1 :: [T], T :: term()`.
  """.
  -spec umerge(ListOfLists) -> List1.

  -doc """
  Returns the sorted list formed by merging List1 and List2, while removing duplicates.
  Types: `List1 :: [X], List2 :: [Y], List3 :: [X | Y], X :: term(), Y :: term()`.
  """.
  -spec umerge(List1, List2) -> List3.

  -doc """
  Returns a sorted list by merging List1 and List2 using ordering function Fun, assuming both lists are pre-sorted according to Fun and contain no duplicates.
  Types: `Fun :: fun((A, B) -> boolean()), List1 :: [A], List2 :: [B], List3 :: [A | B], A :: term(), B :: term()`.
  """.
  -spec umerge(Fun, List1, List2) -> List3.

  -doc """
  Returns the sorted list formed by merging List1, List2, and List3, while removing duplicates.
  Types: `List1 :: [X], List2 :: [Y], List3 :: [Z], List4 :: [X | Y | Z], X :: term(), Y :: term(), Z :: term()`.
  """.
  -spec umerge3(List1, List2, List3) -> List4.

  -doc """
  Returns a list containing the elements of List1 with duplicated elements removed (preserving the order of the elements).
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec uniq(List1) -> List2.

  -doc """
  Returns a list containing the elements of List1 without the elements for which Fun returned duplicate values (preserving the order of the elements).
  Types: `Fun :: fun((T) -> any()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec uniq(Fun, List1) -> List2.

  -doc """
  "Unzips" a list of two-tuples into two lists, where the first list contains the first element of each tuple, and the second list contains the second element of each tuple.
  Types: `List1 :: [{A, B}], List2 :: [A], List3 :: [B], A :: term(), B :: term()`.
  """.
  -spec unzip(List1) -> {List2, List3}.

  -doc """
  "Unzips" a list of three-tuples into three lists, where the first list contains the first element of each tuple, the second list contains the second element of each tuple, and the third list contains the third element of each tuple.
  Types: `List1 :: [{A, B, C}], List2 :: [A], List3 :: [B], List4 :: [C], A :: term(), B :: term(), C :: term()`.
  """.
  -spec unzip3(List1) -> {List2, List3, List4}.

  -doc """
  Returns a sorted list of the elements of List1, keeping only the first occurrence of elements that compare equal.
  Types: `List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec usort(List1) -> List2.

  -doc """
  Returns a list containing the sorted elements of List1 where all except the first element of the elements comparing equal according to the ordering function Fun have been removed.
  Types: `Fun :: fun((T, T) -> boolean()), List1 :: [T], List2 :: [T], T :: term()`.
  """.
  -spec usort(Fun, List1) -> List2.

  -doc """
  Equivalent to zip(List1, List2, fail).
  Types: `List1 :: [A], List2 :: [B], List3 :: [{A, B}], A :: term(), B :: term()`.
  """.
  -spec zip(List1, List2) -> List3.

  -doc """
  "Zips" two lists into one list of two-tuples, where the first element of each tuple is taken from the first list and the second element is taken from the corresponding element in the second list.
  Types: `List1 :: [A], List2 :: [B], List3 :: [{A | DefaultA, B | DefaultB}], A :: term(), B :: term(), How :: fail | trim | {pad, {DefaultA, DefaultB}}, DefaultA :: term(), DefaultB :: term()`.
  """.
  -spec zip(List1, List2, How) -> List3.

  -doc """
  Equivalent to zip3(List1, List2, List3, fail).
  Types: `List1 :: [A], List2 :: [B], List3 :: [C], List4 :: [{A, B, C}], A :: term(), B :: term(), C :: term()`.
  """.
  -spec zip3(List1, List2, List3) -> List4.

  -doc """
  "Zips" three lists into one list of three-tuples, where the first element of each tuple is taken from the first list, the second element is taken from the corresponding element in the second list, and the third element is taken from the corresponding element in the third list.
  Types: `List1 :: [A], List2 :: [B], List3 :: [C], List4 :: [{A | DefaultA, B | DefaultB, C | DefaultC}], A :: term(), B :: term(), C :: term(), How :: fail | trim | {pad, {DefaultA, DefaultB, DefaultC}}, DefaultA :: term(), DefaultB :: term(), DefaultC :: term()`.
  """.
  -spec zip3(List1, List2, List3, How) -> List4.

  -doc """
  Equivalent to zipwith(Combine, List1, List2, fail).
  Types: `Combine :: fun((X, Y) -> T), List1 :: [X], List2 :: [Y], List3 :: [T], X :: term(), Y :: term(), T :: term()`.
  """.
  -spec zipwith(Combine, List1, List2) -> List3.

  -doc """
  Combines the elements of two lists into a single list using the Combine fun.
  Types: `Combine :: fun((X | DefaultX, Y | DefaultY) -> T), List1 :: [X], List2 :: [Y], List3 :: [T], X :: term(), Y :: term(), How :: fail | trim | {pad, {DefaultX, DefaultY}}, DefaultX :: term(), DefaultY :: term(), T :: term()`.
  """.
  -spec zipwith(Combine, List1, List2, How) -> List3.

  -doc """
  Equivalent to zipwith3(Combine, List1, List2, List3, fail).
  Types: `Combine :: fun((X, Y, Z) -> T), List1 :: [X], List2 :: [Y], List3 :: [Z], List4 :: [T], X :: term(), Y :: term(), Z :: term(), T :: term()`.
  """.
  -spec zipwith3(Combine, List1, List2, List3) -> List4.

  -doc """
  Combines the elements of three lists into a single list using the Combine fun.
  Types: `Combine :: fun((X | DefaultX, Y | DefaultY, Z | DefaultZ) -> T), List1 :: [X], List2 :: [Y], List3 :: [Z], List4 :: [T], X :: term(), Y :: term(), Z :: term(), How :: fail | trim | {pad, {DefaultX, DefaultY, DefaultZ}}, DefaultX :: term(), DefaultY :: term(), DefaultZ :: term(), T :: term()`.
  """.
  -spec zipwith3(Combine, List1, List2, List3, How) -> List4.
