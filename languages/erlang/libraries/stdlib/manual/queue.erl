-doc """
Erlang/OTP stdlib module. Call its exports as `queue:Function(Args)`.
""".
-module(queue).

  -doc """
  Returns true if Pred(Item) returns true for all items Item in Q, otherwise false.
  Types: `Pred :: fun((Item) -> boolean())`.
  """.
  -spec all(Pred, Q :: queue(Item)) -> boolean().

  -doc """
  Returns true if Pred(Item) returns true for at least one item Item in Q, otherwise false.
  Types: `Pred :: fun((Item) -> boolean())`.
  """.
  -spec any(Pred, Q :: queue(Item)) -> boolean().

  -doc """
  Inserts Item at the head of queue Q1 and returns the new queue Q2.
  """.
  -spec cons(Item, Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns the tail item of queue Q.
  """.
  -spec daeh(Q :: queue(Item)) -> Item.

  -doc """
  Returns a copy of Q1 where the first item matching Item is deleted, if there is such an item.
  Types: `Item :: T, Q1 :: queue(T), Q2 :: queue(T), T :: term()`.
  """.
  -spec delete(Item, Q1) -> Q2.

  -doc """
  Returns a copy of Q1 where the last item matching Item is deleted, if there is such an item.
  Types: `Item :: T, Q1 :: queue(T), Q2 :: queue(T), T :: term()`.
  """.
  -spec delete_r(Item, Q1) -> Q2.

  -doc """
  Returns a copy of Q1 where the first item for which Pred returns true is deleted, if there is such an item.
  Types: `Pred :: fun((Item) -> boolean()), Q1 :: queue(Item), Q2 :: queue(Item), Item :: term()`.
  """.
  -spec delete_with(Pred, Q1) -> Q2.

  -doc """
  Returns a copy of Q1 where the last item for which Pred returns true is deleted, if there is such an item.
  Types: `Pred :: fun((Item) -> boolean()), Q1 :: queue(Item), Q2 :: queue(Item), Item :: term()`.
  """.
  -spec delete_with_r(Pred, Q1) -> Q2.

  -doc """
  Returns a queue Q2 that is the result of removing the front item from Q1.
  """.
  -spec drop(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns a queue Q2 that is the result of removing the rear item from Q1.
  """.
  -spec drop_r(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns a queue Q2 that is the result of calling Fun(Item) on all items in Q1.
  Types: `Fun :: fun((Item) -> boolean() | [Item])`.
  """.
  -spec filter(Fun, Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns a queue Q2 that is the result of calling Fun(Item) on all items in Q1.
  Types: `Fun :: fun((Item) -> boolean() | {true, Value}), Q1 :: queue(Item), Q2 :: queue(Item | Value), Item :: term(), Value :: term()`.
  """.
  -spec filtermap(Fun, Q1) -> Q2.

  -doc """
  Calls Fun(Item, AccIn) on successive items Item of Queue, starting with AccIn == Acc0.
  Types: `Fun :: fun((Item, AccIn) -> AccOut), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term()`.
  """.
  -spec fold(Fun, Acc0, Q :: queue(Item)) -> Acc1.

  -doc """
  Returns a queue containing the items in L in the same order; the head item of the list becomes the front item of the queue.
  """.
  -spec from_list(L :: [Item]) -> queue(Item).

  -doc """
  Returns Item at the front of queue Q.
  """.
  -spec get(Q :: queue(Item)) -> Item.

  -doc """
  Returns Item at the rear of queue Q.
  """.
  -spec get_r(Q :: queue(Item)) -> Item.

  -doc """
  Returns Item from the head of queue Q.
  """.
  -spec head(Q :: queue(Item)) -> Item.

  -doc """
  Inserts Item at the rear of queue Q1 and returns the resulting queue Q2.
  """.
  -spec in(Item, Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Inserts Item at the front of queue Q1 and returns the resulting queue Q2.
  """.
  -spec in_r(Item, Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns a queue Q2 that is the result of removing the tail item from Q1.
  """.
  -spec init(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns true if Q is empty; otherwise, returns false.
  """.
  -spec is_empty(Q :: queue()) -> boolean().

  -doc """
  Returns true if Term is queue; otherwise, returns false.
  """.
  -spec is_queue(Term :: term()) -> boolean().

  -doc """
  Returns a queue Q3 that is the result of joining Q1 and Q2 with Q1 in front of Q2.
  """.
  -spec join(Q1 :: queue(Item), Q2 :: queue(Item)) -> Q3 :: queue(Item).

  -doc """
  Returns a queue Q2 that is the result of removing the tail item from Q1.
  """.
  -spec lait(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns the tail item of queue Q.
  """.
  -spec last(Q :: queue(Item)) -> Item.

  -doc """
  Calculates and returns the length of queue Q.
  """.
  -spec len(Q :: queue()) -> non_neg_integer().

  -doc """
  Returns a queue Q2 that is the result of removing the tail item from Q1.
  """.
  -spec liat(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns true if Item matches some element in Q; otherwise, returns false.
  """.
  -spec member(Item, Q :: queue(Item)) -> boolean().

  -doc """
  Returns an empty queue.
  """.
  -spec new() -> queue(none()).

  -doc """
  Removes the item at the front of queue Q1.
  """.
  -spec out(Q1 :: queue(Item)) -> {{value, Item}, Q2 :: queue(Item)} | {empty, Q1 :: queue(Item)}.

  -doc """
  Removes the item at the rear of queue Q1.
  """.
  -spec out_r(Q1 :: queue(Item)) -> {{value, Item}, Q2 :: queue(Item)} | {empty, Q1 :: queue(Item)}.

  -doc """
  Returns tuple {value, Item}, where Item is the front item of Q, or empty if Q is empty.
  """.
  -spec peek(Q :: queue(Item)) -> empty | {value, Item}.

  -doc """
  Returns tuple {value, Item}, where Item is the rear item of Q, or empty if Q is empty.
  """.
  -spec peek_r(Q :: queue(Item)) -> empty | {value, Item}.

  -doc """
  Returns a queue Q2 containing the items of Q1 in the reverse order.
  """.
  -spec reverse(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Inserts Item as the tail item of queue Q1 and returns the new queue Q2.
  """.
  -spec snoc(Q1 :: queue(Item), Item) -> Q2 :: queue(Item).

  -doc """
  Splits Q1 into two queues.
  """.
  -spec split(N :: non_neg_integer(), Q1 :: queue(Item)) -> {Q2 :: queue(Item), Q3 :: queue(Item)}.

  -doc """
  Returns a queue Q2 that is the result of removing the head item from Q1.
  """.
  -spec tail(Q1 :: queue(Item)) -> Q2 :: queue(Item).

  -doc """
  Returns a list of the items in the queue in the same order; the front item of the queue becomes the head of the list.
  """.
  -spec to_list(Q :: queue(Item)) -> [Item].
