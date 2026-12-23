// This module implements a Finite State Machine (FSM). The FSM is composed of states and transitions between them. These need to be specified by the client.
module fsm

  // add_state adds a new state to the state machine.
  // It takes the `name` of the state, and three event handlers: `entry`, `run`, and `exit`.
  pub fn (s StateMachine) add_state(name string, entry EventHandlerFn, run EventHandlerFn, exit EventHandlerFn)

  // add_transition adds a new transition to the state machine.
  // It takes the `from` and `to` states, and a condition handler.
  pub fn (s StateMachine) add_transition(from string, to string, condition_handler ConditionFn)

  // get_state returns the current state of the state machine.
  pub fn (s StateMachine) get_state() string

  // run runs the state machine. It takes a `receiver` argument that is passed to the event handlers.
  pub fn (s StateMachine) run(receiver voidptr) !

  // set_state sets the current state of the state machine to the given state by `name`.
  pub fn (s StateMachine) set_state(name string) !

  // StateMachine static method returns a new StateMachine instance.
  pub fn new() StateMachine
  // Represents state machine in `datatypes.fsm`. Returned by `fsm.new()`.
  pub struct StateMachine {
  }
  // Represents condition function in `datatypes.fsm`. Pass to `fsm.StateMachine.add_transition()`.
  pub type ConditionFn
  // Represents event handler function in `datatypes.fsm`. Pass to `fsm.StateMachine.add_state()`.
  pub type EventHandlerFn
