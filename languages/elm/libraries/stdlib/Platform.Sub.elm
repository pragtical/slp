{-| > **Note:** Elm has **managed effects**, meaning that things like HTTP > requests or writing to disk are all treated as *data* in Elm. When this > data is given to the Elm runtime system, it can do some “query optimization” > before actually performing the effect. Perhaps unexpectedly, this managed > effects idea is the heart of why Elm is so nice for testing, reuse, > reproducibility, etc. > > Elm has two kinds of managed effects: commands and subscriptions. -}
module Platform.Sub exposing (..)

  {-| Tell the runtime that there are no subscriptions. -}
  none : Sub msg

  {-| When you need to subscribe to multiple things, you can create a `batch` of
subscriptions.

**Note:** `Sub.none` and `Sub.batch [ Sub.none, Sub.none ]` and
`Sub.batch []` all do the same thing. -}
  batch : List (Sub msg) -> Sub msg

  {-| Transform the messages produced by a subscription.
Very similar to [`Html.map`](/packages/elm/html/latest/Html#map).

This is very rarely useful in well-structured Elm code, so definitely read the
section on [structure][] in the guide before reaching for this!

[structure]: https://guide.elm-lang.org/webapps/structure.html -}
  map : (a -> msg) -> Sub a -> Sub msg
