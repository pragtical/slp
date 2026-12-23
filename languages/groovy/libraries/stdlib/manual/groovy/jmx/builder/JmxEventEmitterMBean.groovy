import groovy.jmx.builder.JmxEventEmitterMBean;

/** Use `groovy.jmx.builder.JmxEventEmitterMBean` to access these members. */
class JmxEventEmitterMBean {

  /** Getter - returns event thrown by emitter. */
  String getEvent();

  /** Method called to dispatch event on event bus. */
  long send(Object data);

  /** Setter - sets event thrown by Emitter. */
  void setEvent(String event);

}
