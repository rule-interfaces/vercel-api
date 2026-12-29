import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next3: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [JSON]?
        @Named("gitSources")
        public var gitSources: [JSON]?

        public init(deploymentSources: [JSON]? = nil, gitSources: [JSON]? = nil) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}
