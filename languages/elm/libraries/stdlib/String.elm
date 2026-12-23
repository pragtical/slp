{-| A built-in representation for efficient string manipulation. String literals are enclosed in `"double quotes"`. Strings are *not* lists of characters. -}
module String exposing (..)

  {-| Determine if a string is empty.

    isEmpty "" == True
    isEmpty "the world" == False -}
  isEmpty : String -> Bool

  {-| Get the length of a string.

    length "innumerable" == 11
    length "" == 0 -}
  length : String -> Int

  {-| Reverse a string.

    reverse "stressed" == "desserts" -}
  reverse : String -> String

  {-| Repeat a string *n* times.

    repeat 3 "ha" == "hahaha" -}
  repeat : Int -> String -> String

  {-| Replace all occurrences of some substring.

    replace "." "-" "Json.Decode.succeed" == "Json-Decode-succeed"
    replace "," "/" "a,b,c,d,e"           == "a/b/c/d/e"

**Note:** If you need more advanced replacements, check out the
[`elm/parser`][parser] or [`elm/regex`][regex] package.

[parser]: /packages/elm/parser/latest
[regex]: /packages/elm/regex/latest -}
  replace : String -> String -> String -> String

  {-| Append two strings. You can also use [the `(++)` operator](Basics#++)
to do this.

    append "butter" "fly" == "butterfly" -}
  append : String -> String -> String

  {-| Concatenate many strings into one.

    concat ["never","the","less"] == "nevertheless" -}
  concat : List String -> String

  {-| Split a string using a given separator.

    split "," "cat,dog,cow"        == ["cat","dog","cow"]
    split "/" "home/evan/Desktop/" == ["home","evan","Desktop", ""] -}
  split : String -> String -> List String

  {-| Put many strings together with a given separator.

    join "a" ["H","w","ii","n"]        == "Hawaiian"
    join " " ["cat","dog","cow"]       == "cat dog cow"
    join "/" ["home","evan","Desktop"] == "home/evan/Desktop" -}
  join : String -> List String -> String

  {-| Break a string into words, splitting on chunks of whitespace.

    words "How are \t you? \n Good?" == ["How","are","you?","Good?"] -}
  words : String -> List String

  {-| Break a string into lines, splitting on newlines.

    lines "How are you?\nGood?" == ["How are you?", "Good?"] -}
  lines : String -> List String

  {-| Take a substring given a start and end index. Negative indexes
are taken starting from the *end* of the list.

    slice  7  9 "snakes on a plane!" == "on"
    slice  0  6 "snakes on a plane!" == "snakes"
    slice  0 -7 "snakes on a plane!" == "snakes on a"
    slice -6 -1 "snakes on a plane!" == "plane" -}
  slice : Int -> Int -> String -> String

  {-| Take *n* characters from the left side of a string.

    left 2 "Mulder" == "Mu" -}
  left : Int -> String -> String

  {-| Take *n* characters from the right side of a string.

    right 2 "Scully" == "ly" -}
  right : Int -> String -> String

  {-| Drop *n* characters from the left side of a string.

    dropLeft 2 "The Lone Gunmen" == "e Lone Gunmen" -}
  dropLeft : Int -> String -> String

  {-| Drop *n* characters from the right side of a string.

    dropRight 2 "Cigarette Smoking Man" == "Cigarette Smoking M" -}
  dropRight : Int -> String -> String

  {-| See if the second string contains the first one.

    contains "the" "theory" == True
    contains "hat" "theory" == False
    contains "THE" "theory" == False -}
  contains : String -> String -> Bool

  {-| See if the second string starts with the first one.

    startsWith "the" "theory" == True
    startsWith "ory" "theory" == False -}
  startsWith : String -> String -> Bool

  {-| See if the second string ends with the first one.

    endsWith "the" "theory" == False
    endsWith "ory" "theory" == True -}
  endsWith : String -> String -> Bool

  {-| Get all of the indexes for a substring in another string.

    indexes "i" "Mississippi"   == [1,4,7,10]
    indexes "ss" "Mississippi"  == [2,5]
    indexes "needle" "haystack" == [] -}
  indexes : String -> String -> List Int

  {-| Alias for `indexes`. -}
  indices : String -> String -> List Int

  {-| Convert a string to all upper case. Useful for case-insensitive comparisons
and VIRTUAL YELLING.

    toUpper "skinner" == "SKINNER" -}
  toUpper : String -> String

  {-| Convert a string to all lower case. Useful for case-insensitive comparisons.

    toLower "X-FILES" == "x-files" -}
  toLower : String -> String

  {-| Pad a string on both sides until it has a given length.

    pad 5 ' ' "1"   == "  1  "
    pad 5 ' ' "11"  == "  11 "
    pad 5 ' ' "121" == " 121 " -}
  pad : Int -> Char -> String -> String

  {-| Pad a string on the left until it has a given length.

    padLeft 5 '.' "1"   == "....1"
    padLeft 5 '.' "11"  == "...11"
    padLeft 5 '.' "121" == "..121" -}
  padLeft : Int -> Char -> String -> String

  {-| Pad a string on the right until it has a given length.

    padRight 5 '.' "1"   == "1...."
    padRight 5 '.' "11"  == "11..."
    padRight 5 '.' "121" == "121.." -}
  padRight : Int -> Char -> String -> String

  {-| Get rid of whitespace on both sides of a string.

    trim "  hats  \n" == "hats" -}
  trim : String -> String

  {-| Get rid of whitespace on the left of a string.

    trimLeft "  hats  \n" == "hats  \n" -}
  trimLeft : String -> String

  {-| Get rid of whitespace on the right of a string.

    trimRight "  hats  \n" == "  hats" -}
  trimRight : String -> String

  {-| Try to convert a string into an int, failing on improperly formatted strings.

    String.toInt "123" == Just 123
    String.toInt "-42" == Just -42
    String.toInt "3.1" == Nothing
    String.toInt "31a" == Nothing

If you are extracting a number from some raw user input, you will typically
want to use [`Maybe.withDefault`](Maybe#withDefault) to handle bad data:

    Maybe.withDefault 0 (String.toInt "42") == 42
    Maybe.withDefault 0 (String.toInt "ab") == 0 -}
  toInt : String -> Maybe Int

  {-| Convert an `Int` to a `String`.

    String.fromInt 123 == "123"
    String.fromInt -42 == "-42"

Check out [`Debug.toString`](Debug#toString) to convert *any* value to a string
for debugging purposes. -}
  fromInt : Int -> String

  {-| Try to convert a string into a float, failing on improperly formatted strings.

    String.toFloat "123" == Just 123.0
    String.toFloat "-42" == Just -42.0
    String.toFloat "3.1" == Just 3.1
    String.toFloat "31a" == Nothing

If you are extracting a number from some raw user input, you will typically
want to use [`Maybe.withDefault`](Maybe#withDefault) to handle bad data:

    Maybe.withDefault 0 (String.toFloat "42.5") == 42.5
    Maybe.withDefault 0 (String.toFloat "cats") == 0 -}
  toFloat : String -> Maybe Float

  {-| Convert a `Float` to a `String`.

    String.fromFloat 123 == "123"
    String.fromFloat -42 == "-42"
    String.fromFloat 3.9 == "3.9"

Check out [`Debug.toString`](Debug#toString) to convert *any* value to a string
for debugging purposes. -}
  fromFloat : Float -> String

  {-| Convert a string to a list of characters.

    toList "abc" == ['a','b','c']
    toList "🙈🙉🙊" == ['🙈','🙉','🙊'] -}
  toList : String -> List Char

  {-| Convert a list of characters into a String. Can be useful if you
want to create a string primarily by consing, perhaps for decoding
something.

    fromList ['a','b','c'] == "abc"
    fromList ['🙈','🙉','🙊'] == "🙈🙉🙊" -}
  fromList : List Char -> String

  {-| Create a string from a given character.

    fromChar 'a' == "a" -}
  fromChar : Char -> String

  {-| Add a character to the beginning of a string.

    cons 'T' "he truth is out there" == "The truth is out there" -}
  cons : Char -> String -> String

  {-| Split a non-empty string into its head and tail. This lets you
pattern match on strings exactly as you would with lists.

    uncons "abc" == Just ('a',"bc")
    uncons ""    == Nothing -}
  uncons : String -> Maybe (Char, String)

  {-| Transform every character in a string

    map (\c -> if c == '/' then '.' else c) "a/b/c" == "a.b.c" -}
  map : (Char -> Char) -> String -> String

  {-| Keep only the characters that pass the test.

    filter isDigit "R2-D2" == "22" -}
  filter : (Char -> Bool) -> String -> String

  {-| Reduce a string from the left.

    foldl cons "" "time" == "emit" -}
  foldl : (Char -> b -> b) -> b -> String -> b

  {-| Reduce a string from the right.

    foldr cons "" "time" == "time" -}
  foldr : (Char -> b -> b) -> b -> String -> b

  {-| Determine whether *any* characters pass the test.

    any isDigit "90210" == True
    any isDigit "R2-D2" == True
    any isDigit "heart" == False -}
  any : (Char -> Bool) -> String -> Bool

  {-| Determine whether *all* characters pass the test.

    all isDigit "90210" == True
    all isDigit "R2-D2" == False
    all isDigit "heart" == False -}
  all : (Char -> Bool) -> String -> Bool
