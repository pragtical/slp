# Pattern match on `App{view: S -> Pair(S, Image), tick: List<Event> -> S -> IO(Maybe<S>)}`.
type App<-S: Type> is Type:

# Returns `IO(Unit)`. Call as `App.next(S, window, rest, next)`.
def App.next( -S: Type, window: Window, rest: Window -> S -> IO(Unit), next: Maybe<S> ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `App.turn(S, shown, tick, state, rest)`.
def App.turn( -S: Type, shown: Window & Image & List<Event>, tick: List<Event> -> S -> IO(Maybe<S>), state: S, rest: Window -> S -> IO(Unit) ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `App.draw(S, window, drawn, tick, rest)`.
def App.draw( -S: Type, window: Window, drawn: S & Image, tick: List<Event> -> S -> IO(Maybe<S>), rest: Window -> S -> IO(Unit) ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `App.step(S, app, window, state, rest)`.
def App.step( -S: Type, app: App<S>, window: Window, state: S, rest: Window -> S -> IO(Unit) ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `App.loop(S, app, fuel, window, state)`.
def App.loop(~S: Type, ~app: App<S>, fuel: Nat, window: Window, state: S) -> IO(Unit):

# Returns `IO(Unit)`. Call as `App.run(S, app, title, width, height, state)`.
def App.run( ~S: Type, ~app: App<S>, title: String, width: U32, height: U32, state: S ) -> IO(Unit):

# Returns `IO(Maybe<S>)`. Call as `App.more(S, rest, next)`.
def App.more(-S: Type, rest: S -> IO(Maybe<S>), next: Maybe<S>) -> IO(Maybe<S>):

# Returns `IO(Maybe<S>)`. Call as `App.fold(S, app, events, state, rest)`.
def App.fold( -S: Type, app: App<S>, events: List<Event>, state: S, rest: S -> IO(Maybe<S>) ) -> IO(Maybe<S>):

# Returns `IO(Maybe<S>)`. Call as `App.play(S, app, frames, state)`.
def App.play(~S: Type, ~app: App<S>, frames: List<List<Event>>, state: S) -> IO(Maybe<S>):
