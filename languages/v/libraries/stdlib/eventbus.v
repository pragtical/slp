// A module to provide eventing capabilities using pub/sub.
module eventbus

  // clear_all clears all subscribers.
  pub fn (s EventBus) clear_all()

  // has_subscriber check if a subscriber to an event exists.
  pub fn (s EventBus) has_subscriber(name T) bool

  // publish publishes an event with provided Params & name.
  pub fn (s EventBus) publish(name T, sender voidptr, args voidptr)

  // is_subscribed check if we are subscribed to an event `name`.
  pub fn (s Subscriber) is_subscribed(name T) bool

  // is_subscribed_method checks whether a receiver was already subscribed for any events.
  pub fn (s Subscriber) is_subscribed_method(name T, receiver voidptr) bool

  // subscribe subscribe to an event `name`.
  pub fn (s Subscriber) subscribe(name T, handler EventHandlerFn)

  // subscribe_method subscribe to an event `name` and also set the `receiver` as a parameter.
  pub fn (s Subscriber) subscribe_method(name T, handler EventHandlerFn, receiver voidptr)

  // subscribe_once subscribe only once to an event `name`.
  pub fn (s Subscriber) subscribe_once(name T, handler EventHandlerFn)

  // unsubscribe unsubscribe from an event `name`.
  pub fn (s Subscriber) unsubscribe(name T, handler EventHandlerFn)

  // unsubscribe_method unsubscribe a receiver for only one method.
  pub fn (s Subscriber) unsubscribe_method(name T, receiver voidptr)

  // unsubscribe_receiver unsubscribes a receiver from all events.
  pub fn (s Subscriber) unsubscribe_receiver(receiver voidptr)

  // EventBus.new[T] create a new eventbus with event type T.
  pub fn EventBus.new() &EventBus[T]

  // new[T] create a new eventbus with event type T.
  pub fn new() &EventBus[T]
  // Represents event bus in `eventbus`. Returned by `eventbus.new()`.
  pub struct EventBus {
  pub:
    // Publisher referenced by `EventBus`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `publish()` and `clear_all()`.
    publisher &Publisher[T]
    // Registry referenced by `EventBus`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `has_subscriber()`.
    registry &Registry[T]
    // Subscriber referenced by `EventBus`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    subscriber &Subscriber[T]
  }
  // Represents event handler in `eventbus`. Refer to the type as `EventHandler` in declarations that use this module.
  pub struct EventHandler {
  }
  // Represents publisher in `eventbus`. Refer to the type as `Publisher` in declarations that use this module.
  pub struct Publisher {
  }
  // Represents registry in `eventbus`. Refer to the type as `Registry` in declarations that use this module.
  pub struct Registry {
  }
  // Represents subscriber in `eventbus`. Available operations include `is_subscribed`, `is_subscribed_method` and `subscribe`.
  pub struct Subscriber {
  }
  // Represents event handler function in `eventbus`. Pass to `eventbus.Subscriber.subscribe()` and `eventbus.Subscriber.subscribe_method()`.
  pub type EventHandlerFn
