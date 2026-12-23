{-| # Programs @docs Program, worker -}
module Platform exposing (..)

  {-| Create a [headless][] program with no user interface.

This is great if you want to use Elm as the &ldquo;brain&rdquo; for something
else. For example, you could send messages out ports to modify the DOM, but do
all the complex logic in Elm.

[headless]: https://en.wikipedia.org/wiki/Headless_software

Initializing a headless program from JavaScript looks like this:

```javascript
var app = Elm.MyThing.init();
```

If you _do_ want to control the user interface in Elm, the [`Browser`][browser]
module has a few ways to create that kind of `Program` instead!

[headless]: https://en.wikipedia.org/wiki/Headless_software
[browser]: /packages/elm/browser/latest/Browser -}
  worker : { init : flags -> ( model, Cmd msg )

  {-| Send the router a message for the main loop of your app. This message will
be handled by the overall `update` function, just like events from `Html`. -}
  sendToApp : Router msg a -> msg -> Task x ()

  {-| Send the router a message for your effect manager. This message will
be routed to the `onSelfMsg` function, where you can update the state of your
effect manager as necessary.

As an example, the effect manager for web sockets -}
  sendToSelf : Router a msg -> msg -> Task x ()
