import Html
{-| Create HTML nodes for the view function. Event handlers produce messages for the application. -}
module Html exposing (..)

{-| Construct a text node. Markup characters in the string stay literal. -}
  text : String -> Html msg

{-| Create a container with an attribute list and a list of children. -}
  div : List (Attribute msg) -> List (Html msg) -> Html msg
