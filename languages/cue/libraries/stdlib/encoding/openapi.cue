// Package openapi provides OpenAPI encoding and decoding functionality.
//
// This is an EXPERIMENTAL API.
// Import with `import "encoding/openapi"`.
package openapi

// Marshal returns the OpenAPI encoding of schema for the given OpenAPI version.
// The optional config value can be used to make further adjustments.
//
// Experimental: this API may change.
//
// schema can have the following fields:
//
// #Config: {
// // version holds the OpenAPI version to use when marshaling.
// // Currently only "3.0.0" is supported.
// version!: "3.0.0" // currently "3.0.0" only
//
// // selfContained has no effect; all non-expanded external
// // references are always included.
// selfContained?: bool
//
// // expandReferences replaces references with actual objects when generating
// // OpenAPI Schema. It is an error for an CUE value to refer to itself
// // if this option is used.
// expandReferences?: bool
//
// // info specifies the info section of the OpenAPI document. To be a valid
// // OpenAPI document, it must include at least the title and version fields.
// info?: {
// title: string
// description: string
// version: string
// }
// }
MarshalSchema: func(config: _, schema: _ @schema()) -> string

// #Config represents options for generating OpenAPI.
#Config: {

  // Use `#Config.info` with the constraint `#Info`.
  info?: #Info

  // selfContained has no effect; all non-expanded external references are
  // always included in the generated document.
  selfContained: bool | *false

  // expandReferences replaces references with actual objects when generating
  // OpenAPI Schema. It is an error for an CUE value to refer to itself
  // if this option is used.
  expandReferences: bool | *false

}

// #Info represents metadata about the API.
#Info: {

  // Use `#Info.summary` with the constraint `string`.
  summary?:        string

  // Use `#Info.description` with the constraint `string`.
  description?:    string

  // Use `#Info.termsOfService` with the constraint `string`.
  termsOfService?: string

  // Use `#Info.contact` with the constraint `#Contact`.
  contact?:        #Contact

  // Use `#Info.license` with the constraint `#License`.
  license?:        #License

}

// #Contact represents contact information for the exposed API.
#Contact: {

  // Use `#Contact.name` with the constraint `string`.
  name?:  string

  // Use `#Contact.url` with the constraint `string`.
  url?:   string

  // Use `#Contact.email` with the constraint `string`.
  email?: string

}

// #License represents license information for the exposed API.
#License: {

  // Use `#License.url` with the constraint `string`.
  url?:  string

}
