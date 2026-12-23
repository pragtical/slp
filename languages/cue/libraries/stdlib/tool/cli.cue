// Package cli provides tasks dealing with a console.
//
// These are the supported tasks:
// Import with `import "tool/cli"`.
package cli

// Print sends text to the stdout of the current process.
Print: {

  // Use `Print._id` with the constraint `"tool/cli.Print"`.
  _id: "tool/cli.Print"

  // text is the text to be printed.
  text: string

}

// Ask prompts the current console with a message and waits for input.
//
// Example:
// task: ask: cli.Ask({
// prompt:   "Are you okay?"
// response: bool
// })
Ask: {

  // Use `Ask._id` with the constraint `"tool/cli.Ask"`.
  _id: "tool/cli.Ask"

  // prompt sends this message to the output.
  prompt: string

  // response holds the user's response. If it is a boolean expression it
  // will interpret the answer using textual yes/ no.
  response: string | bool

}
