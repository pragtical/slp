/**
 * The **`MessageChannel`** interface of the Channel Messaging API allows us to create a new message channel and send data through it via its two MessagePort properties.
 */
declare class MessageChannel {

  /**
   * The **`port1`** read-only property of the MessageChannel interface returns the first port of the message channel — the port attached to the context that originated the channel.
   */
  port1: MessagePort;

  /**
   * The **`port2`** read-only property of the MessageChannel interface returns the second port of the message channel — the port attached to the context at the other end of the channel, which the message is initially sent to.
   */
  port2: MessagePort;

  /**
   * Prototype shared by instances of `MessageChannel`. Use it to inspect the instance API.
   */
  static prototype: MessageChannel;

  /**
   * Construct an instance with `new MessageChannel()`.
   *
   * The **`MessageChannel`** interface of the Channel Messaging API allows us to create a new message channel and send data through it via its two MessagePort properties.
   */
  constructor();
}
