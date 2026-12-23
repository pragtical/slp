// Package tool defines stateful operation types for cue commands.
//
// This package is only visible in cue files with a _tool.cue or
// _tool_test.cue ending. It cannot be imported as a regular package;
// its declarations form the schema of the top-level "command" map of
// tool files.
// Import with `import "tool"`.
package tool

// A Command specifies a user-defined command.
Command: {

}

// Tasks defines a hierarchy of tasks. A command completes if all
// tasks have run to completion.
Tasks: Task | {

// Name defines a valid task or command name.
Name: =~#"^\PL([-](\PL|\PN))*$"#

// A Task defines a step in the execution of a command.
Task: {

}
