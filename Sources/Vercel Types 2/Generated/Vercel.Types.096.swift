import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next6: Hashable, Sendable, JSON.Coded {
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?

        public init(commandForIgnoringBuildStep: String? = nil) {
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
        }
    }
}
