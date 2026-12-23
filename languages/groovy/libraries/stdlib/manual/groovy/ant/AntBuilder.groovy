import groovy.ant.AntBuilder;

/** Use `groovy.ant.AntBuilder` to access these members. */
class AntBuilder {

  /** Returns the underlying Ant project instance. */
  Project getAntProject();

  /** Gets the xml context of Ant used while creating tasks */
  AntXMLContext getAntXmlContext();

  /** # Gets the Ant project in which the tasks are executed */
  Project getProject();

  /** Whether stdin, stdout, stderr streams are saved. */
  boolean isSaveStreams();

  /** Determines, when the ANT Task that is represented by the "node" should perform. Node must be an ANT Task or no "perform" is called. If node is an ANT Task, it performs right after complete construction. If node is nested in a TaskContainer, calling "perform" is delegated to that TaskContainer. */
  @edu.umd.cs.findbugs.annotations.SuppressFBWarnings(value = "DLS_DEAD_LOCAL_STORE", justification = "False positive: bytecode needlessly but harmlessly assigns local to JVM register")protected void nodeCompleted(Object parent, Object node);

  /** Indicates that we save stdin, stdout, stderr and replace them while AntBuilder is executing tasks with streams that funnel the normal streams into Ant's logs. */
  void setSaveStreams(boolean saveStreams);

}
