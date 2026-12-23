{-| > **Note:** Elm has **managed effects**, meaning that things like HTTP > requests or writing to disk are all treated as *data* in Elm. When this > data is given to the Elm runtime system, it can do some “query optimization” > before actually performing the effect. Perhaps unexpectedly, this managed > effects idea is the heart of why Elm is so nice for testing, reuse, > reproducibility, etc. > > Elm has two kinds of managed effects: commands and subscriptions. -}
module Platform.Cmd exposing (..)

  {-| Tell the runtime that there are no commands. -}
  none : Cmd msg

  {-| When you need the runtime system to perform a couple commands, you
can batch them together. Each is handed to the runtime at the same time,
and since each can perform arbitrary operations in the world, there are
no ordering guarantees about the results.

**Note:** `Cmd.none` and `Cmd.batch [ Cmd.none, Cmd.none ]` and `Cmd.batch []`
all do the same thing. -}
  batch : List (Cmd msg) -> Cmd msg

  {-| Transform the messages produced by a command.
Very similar to [`Html.map`](/packages/elm/html/latest/Html#map).

This is very rarely useful in well-structured Elm code, so definitely read the
section on [structure][] in the guide before reaching for this!

[structure]: https://guide.elm-lang.org/webapps/structure.html -}
  map : (a -> msg) -> Cmd a -> Cmd msg
