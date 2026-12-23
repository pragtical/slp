import groovy.swing.model.FormModel;

/** Use `groovy.swing.model.FormModel` to access these members. */
class FormModel {

  /** Registers a model under the given field name. */
  void addModel(String name, Object model);

  /** Looks up the model associated with the supplied field name. */
  Object getModel(String name);

}
