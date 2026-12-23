// `build` provides a small build system leveraging V(SH) for the buildscript.
module build

  // artifact creates an artifact task for the given context.
  pub fn (s BuildContext) artifact(config ArtifactParams)

  // exec executes the task with the given name in the context.
  pub fn (s BuildContext) exec(name string)

  // get_task gets the task with the given name.
  pub fn (s BuildContext) get_task(name string) ?&Task

  // run executes all tasks provided through os.args.
  pub fn (s BuildContext) run()

  // task creates a task for the given context.
  pub fn (s BuildContext) task(config TaskParams)

  // exec runs the given task and its dependencies.
  pub fn (s Task) exec(mut context BuildContext)

  // context creates an empty BuildContext.
  pub fn context(params BuildContextParams) BuildContext
  // Options for artifact in `build`. Pass to `build.BuildContext.artifact()`.
  pub struct ArtifactParams {
  pub:
    // Set depends when constructing `ArtifactParams`. Used by `artifact()`.
    depends []string
    // Set help when constructing `ArtifactParams`. Used by `artifact()`.
    help string
    // Set name when constructing `ArtifactParams`. This field is required when constructing the value. Used by `artifact()`.
    name string

    // repeatable controls whether or not this task can run multiple times per build cycle
    repeatable bool
    // Set run when constructing `ArtifactParams`. This field is required when constructing the value. Used by `artifact()`.
    run fn (Task) !
    // Set should run when constructing `ArtifactParams`. Defaults to `|self| !os.exists(self.name)`. Used by `artifact()`.
    should_run fn (Task) !bool
  }
  // Represents build context in `build`. Pass to `build.Task.exec()`.
  pub struct BuildContext {
  pub:

    // default is the default task to run when no others are provided.
    default ?string
  }
  // Options for build context in `build`. Pass to `build.context()`.
  pub struct BuildContextParams {
  pub:
    // Set default when constructing `BuildContextParams`. Used by `context()`.
    default ?string
  }
  // Represents task in `build`. Returned by `build.BuildContext.get_task()`.
  pub struct Task {
  pub:
    // Depends of `Task`. Used by `exec()`.
    depends []string
    // Help of `Task`. Returned by `build.BuildContext.get_task()`.
    help string
    // Name identifying the `Task` entry in `build`. Used by `exec()`.
    name string
  }
  // Options for task in `build`. Pass to `build.BuildContext.task()`.
  pub struct TaskParams {
  pub:
    // Set depends when constructing `TaskParams`. Used by `task()`.
    depends []string
    // Set help when constructing `TaskParams`. Used by `task()`.
    help string
    // Set name when constructing `TaskParams`. This field is required when constructing the value. Used by `task()`.
    name string

    // repeatable controls whether or not this task can run multiple times per build cycle
    repeatable bool
    // Set run when constructing `TaskParams`. This field is required when constructing the value. Used by `task()`.
    run fn (Task) !
    // Set should run when constructing `TaskParams`. Defaults to `|self| true`. Used by `task()`.
    should_run fn (Task) !bool
  }
