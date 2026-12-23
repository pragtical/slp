import groovy.jmx.builder.JmxEventEmitter;

/** Use `groovy.jmx.builder.JmxEventEmitter` to access these members. */
class JmxEventEmitter {

  /** Event type getter */
  String getEvent();

  /** Event message getter */
  String getMessage();

  /** Called to broadcast message on MBeanServer event bus. Internally, it calls NotificationBroadCasterSupport.sendNotification() method to dispatch the event. */
  long send(Object data);

  /** Event type setter */
  void setEvent(String event);

  /** Event message setter. */
  void setMessage(String message);

}
