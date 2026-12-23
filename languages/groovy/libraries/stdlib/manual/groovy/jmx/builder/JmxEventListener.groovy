import groovy.jmx.builder.JmxEventListener;

/** Use `groovy.jmx.builder.JmxEventListener` to access these members. */
class JmxEventListener {

  /** Factory method that returns an instance of the listener. */
  static JmxEventListener getListener();

  /** This is the implemented method for NotificationListener. It is called by an event emitter to dispatch JMX events to listeners. Here it handles internal JmxBuilder events. */
  void handleNotification(Notification notification, Object handback);

}
