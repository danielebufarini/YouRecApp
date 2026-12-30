// From soniqo/speech-swift a57702e6f523fa36ac5532d2bdc5f35f701a052c (Apache-2.0).
// YouRec adaptation: flattened module imports; Qwen-only offline runtime.
// Loader, input contract and cancellation changes are documented in PROVENANCE.md.
import MLX
import MLXNN

extension Module {
    /// Replace all parameters with empty arrays to free GPU memory.
    /// After calling this, the module is unusable for inference.
    public func clearParameters() {
        apply(filter: Self.filterAll) { _ in MLXArray() }
        Memory.clearCache()
    }
}
