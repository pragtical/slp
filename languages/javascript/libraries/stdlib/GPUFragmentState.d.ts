/**
 * Extends `GPUProgrammableStage` with GPU fragment state behavior. Members include `targets`.
 */
declare class GPUFragmentState extends GPUProgrammableStage {

  /**
   * Targets reported in `GPUFragmentState`. Read it as `(GPUColorTargetState | null)[]`.
   */
  targets: (GPUColorTargetState | null)[];
}
